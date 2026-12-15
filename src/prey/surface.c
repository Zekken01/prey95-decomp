#include <string.h>

typedef unsigned char byte;
typedef int boolean;

typedef struct
   {
   byte  width;
   byte  height;
   short offsets[ 1 ];
   } texture_t;    // guess

extern void   Error( char *error, ... );
extern void  *SafeMalloc( int size );
extern void   SafeFree( void *ptr );
extern int    CLI_printf( char *fmt, ... );
extern int    WAD_GetNumForName( char *name );
extern int    WAD_LumpLength( int lump );
extern void  *WAD_CacheLumpName( char *name, int zone, int tag );
extern void  *Z_Malloc( int size, int tag, int zone, void *user );
extern void   Z_FreeZone( int zone );

extern boolean blockshading;

#define MAXSHADEMAPS 15000
#define BLOCKSHIFT   4
#define BLOCKSIZE    ( 1 << BLOCKSHIFT )

byte          *prelitmap = NULL;
static boolean surfacesystemstarted = 0;
static int    *shademapsused = NULL;
static int     numshademaps = 0;
static int     shademapsize;
static int     surfacezone;
byte          *colormap;

/*
=================
=
= SURFACE_PreCalculateBlock
=
=================
*/

void SURFACE_PreCalculateBlock
   (
   byte *dest,
   byte a,
   byte b,
   byte c,
   byte d,
   byte width,
   byte height
   )

   {
   int left;
   int right;
   int xstep;
   int ystep;
   int step;
   int frac;
   int i;
   int j;
   byte *ptr;

   xstep = ( ( c - a ) << 16 ) / height;
   ystep = ( ( d - b ) << 16 ) / height;

   left = a << 16;
   left += xstep >> 1;
   right = b << 16;
   right += ystep >> 1;

   for( j = 0; j < height; j++ )
      {
      ptr = dest;
      step = ( right - left ) / width;
      frac = left + ( step >> 1 );
      for( i = 0; i < width; i++ )
         {
         *ptr++ = frac >> 16;
         frac += step;
         }
      left += xstep;
      right += ystep;
      dest += width;
      }
   }

/*
=================
=
= SURFACE_CalculateBlock
=
=================
*/

void SURFACE_CalculateBlock
   (
   texture_t *tex,
   byte *dest,
   int index,
   int width,
   int height,
   unsigned short shadeid,
   byte mip,
   int stride
   )

   {
   int  mask;
   byte *cmap;
   int  i;
   byte *src;
   byte *texdata;
   byte *d;
   int  idx;
   byte texel;
   int  j;

   src = prelitmap + ( shadeid << 8 );
   texdata = ( byte * )tex + ( *( int * )&tex->offsets[ mip ] >> 16 );
   mask = ( ( tex->height >> mip ) * ( tex->width >> mip ) ) - 1;

   for( j = 0; j < height; j++ )
      {
      idx = index;
      d = dest;
      for( i = 0; i < width; i++ )
         {
         texel = texdata[ idx & mask ];
         cmap = colormap + ( ( *src >> 3 ) << 8 );
         src++;
         *d++ = cmap[ texel ];
         idx++;
         }
      index += tex->width >> mip;
      dest += stride;
      }
   }

/*
=================
=
= SURFACE_CalculateShadeBlock
=
=================
*/

void SURFACE_CalculateShadeBlock
   (
   texture_t *tex,
   byte *dest,
   int index,
   byte shade,
   byte mip,
   int stride,
   int mask
   )

   {
   byte *texdata;
   byte *cmap;
   int  size;
   int  j;
   int  i;

   texdata = ( byte * )tex + ( *( int * )&tex->offsets[ mip ] >> 16 );
   cmap = colormap + ( shade << 8 );
   size = BLOCKSIZE >> mip;

   for( j = 0; j < size; j++ )
      {
      for( i = 0; i < size; i++ )
         {
         *dest++ = cmap[ texdata[ index++ & mask ] ];
         }
      index += ( tex->width >> mip ) - size;
      dest += stride - size;
      }
   }

/*
=================
=
= SURFACE_Create
=
=================
*/

void SURFACE_Create
   (
   byte *shades,
   byte **surface,
   texture_t *tex,
   float x1,
   float y1,
   float x2,
   float y2,
   int mip
   )

   {
   byte *dest;
   byte *d;
   byte *s;
   int  start;
   int  mask;
   int  w;
   int  h;
   int  mw;
   int  mh;
   int  u;
   int  x;
   int  y;
   int  size;

   if ( mip > BLOCKSHIFT )
      {
      Error( "SURFACE_Create: miplevel above BLOCKSHIFT value\n" );
      }
   mask = ( ( tex->width >> mip ) * ( tex->height >> mip ) ) - 1;
   start = ( ( ( int )y1 * tex->width ) >> ( mip * 2 ) ) +
      ( ( int )x1 >> mip );
   start &= mask;
   w = x2 - x1;
   h = y2 - y1;

   mw = w >> mip;
   mh = h >> mip;
   if ( mw < 1 )
      mw = 1;
   if ( mh < 1 )
      mh = 1;

   dest = Z_Malloc( mw * mh, 104, surfacezone, surface );
   *surface = dest;
   size = BLOCKSIZE >> mip;
   for( y = 0; y < h; y += BLOCKSIZE )
      {
      u = 0;
      s = shades;
      d = dest;
      for( x = 0; x < w; x += BLOCKSIZE )
         {
         SURFACE_CalculateShadeBlock( tex, d,
            start + ( u & ( ( tex->width >> mip ) - 1 ) ),
            *s, mip, mw, mask );
         u += size;
         d += size;
         s++;
         }
      start += ( tex->width >> mip ) << ( BLOCKSHIFT - mip );
      shades += w >> BLOCKSHIFT;
      dest += mw << ( BLOCKSHIFT - mip );
      }
   }

/*
=================
=
= SURFACE_InitMapList
=
=================
*/

void SURFACE_InitMapList
   (
   void
   )

   {
   shademapsize = 0;
   numshademaps = 0;
   shademapsused = SafeMalloc( MAXSHADEMAPS * sizeof( int ) );
   }

/*
=================
=
= SURFACE_FreeMapList
=
=================
*/

void SURFACE_FreeMapList
   (
   void
   )

   {
   SafeFree( shademapsused );
   CLI_printf( "SURFACE: Cleaning Up\n" );
   }

/*
=================
=
= SURFACE_InMapList
=
=================
*/

int SURFACE_InMapList
   (
   int id
   )

   {
   int i;

   for( i = 0; i < numshademaps; i++ )
      {
      if ( shademapsused[ i ] == id )
         return( i );
      }
   return( -1 );
   }

/*
=================
=
= SURFACE_AddMapToList
=
=================
*/

byte SURFACE_AddMapToList
   (
   int id
   )

   {
   int index;

   index = SURFACE_InMapList( id );
   if ( index < 0 )
      {
      index = numshademaps;
      shademapsused[ numshademaps++ ] = id;
      if ( numshademaps == MAXSHADEMAPS )
         Error( "Too many unique shademaps\n" );
      }
   return( index );
   }

/*
=================
=
= SURFACE_MungeShadeMap
=
=================
*/

void SURFACE_MungeShadeMap
   (
   byte *src,
   int width,
   int height,
   byte *dest
   )

   {
   int  i;
   int  j;

   for( j = 0; j < height - 1; j++ )
      {
      for( i = 0; i < width - 1; i++ )
         {
         if ( blockshading )
            {
            *dest++ = ( ( unsigned )src[ j * width + i ] +
                      src[ j * width + i + 1 ] +
                      src[ ( j + 1 ) * width + i ] +
                      src[ ( j + 1 ) * width + i + 1 ] ) >> 5;
            }
         else
            {
            *dest++ = SURFACE_AddMapToList(
                      ( ( src[ j * width + i ] >> 4 ) << 12 ) +
                      ( ( src[ j * width + i + 1 ] >> 4 ) << 8 ) +
                      ( ( src[ ( j + 1 ) * width + i ] >> 4 ) << 4 ) +
                      ( src[ ( j + 1 ) * width + i + 1 ] >> 4 ) );
            }
         }

      }
   shademapsize += ( width - 1 ) * ( height - 1 );
   }

/*
=================
=
= SURFACE_GenerateMaps
=
=================
*/

void SURFACE_GenerateMaps
   (
   void
   )

   {
   int i;

   if ( prelitmap )
      SafeFree( prelitmap );

   CLI_printf( "SURFACE: Number Shade Map ID's = %ld\n", numshademaps );
   CLI_printf( "SURFACE: Total size of Pre-Interpolated table = %ld\n", numshademaps << 8 );
   CLI_printf( "SURFACE: Total size of all shade maps = %ld\n", shademapsize );
   CLI_printf( "SURFACE: Generating Shade Maps\n" );
   if ( !blockshading )
      {
      prelitmap = SafeMalloc( numshademaps << 8 );
      for( i = 0; i < numshademaps; i++ )
         {
         SURFACE_PreCalculateBlock( prelitmap + ( i << 8 ),
            16 * ( ( shademapsused[ i ] >> 12 ) & 0xf ),
            16 * ( ( shademapsused[ i ] >> 8 ) & 0xf ),
            16 * ( ( shademapsused[ i ] >> 4 ) & 0xf ),
            16 * ( shademapsused[ i ] & 0xf ),
            16, 16 );
         }
      }
   }

/*
=================
=
= SURFACE_Startup
=
=================
*/

void SURFACE_Startup
   (
   void
   )

   {
   int   length;
   byte *data;

   if ( surfacesystemstarted )
      return;

   surfacesystemstarted = 1;
   CLI_printf( "SURFACE: caching colormap\n" );
   length = WAD_LumpLength( WAD_GetNumForName( "COLORMAP" ) );
   data = WAD_CacheLumpName( "COLORMAP", surfacezone, 1 );
   colormap = SafeMalloc( length + 0x1fff );
   colormap = ( byte * )( ( ( unsigned )colormap + 0x1fff ) & 0xffffe000 );
   memcpy( colormap, data + 6, length );
   }

/*
=================
=
= SURFACE_Shutdown
=
=================
*/

void SURFACE_Shutdown
   (
   void
   )

   {
   if ( surfacesystemstarted )
      {
      surfacesystemstarted = 0;
      Z_FreeZone( surfacezone );
      colormap = NULL;
      }
   }
