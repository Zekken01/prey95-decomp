//-------------------------------------------------------------------------
// lbmlib.c - Deluxe Paint LBM (ILBM/PBM) loading and saving
//-------------------------------------------------------------------------

#include <string.h>

typedef unsigned char  byte;
typedef unsigned char  UBYTE;
typedef short          WORD;
typedef unsigned short UWORD;
typedef long           LONG;
typedef short          int16;
typedef long           int32;
typedef int            boolean;

#define false 0
#define true  1

typedef enum
   {
   ms_none,
   ms_mask,
   ms_transcolor,
   ms_lasso
   } mask_t;

typedef enum
   {
   cm_none,
   cm_rle1
   } compress_t;

typedef struct
   {
   UWORD w, h;
   WORD  x, y;
   UBYTE nPlanes;
   UBYTE masking;
   UBYTE compression;
   UBYTE pad1;
   UWORD transparentColor;
   UBYTE xAspect, yAspect;
   WORD  pageWidth, pageHeight;
   } bmhd_t;

#define FORMID ( 'F' + ( 'O' << 8 ) + ( ( int )'R' << 16 ) + ( ( int )'M' << 24 ) )
#define ILBMID ( 'I' + ( 'L' << 8 ) + ( ( int )'B' << 16 ) + ( ( int )'M' << 24 ) )
#define PBMID  ( 'P' + ( 'B' << 8 ) + ( ( int )'M' << 16 ) + ( ( int )' ' << 24 ) )
#define BMHDID ( 'B' + ( 'M' << 8 ) + ( ( int )'H' << 16 ) + ( ( int )'D' << 24 ) )
#define BODYID ( 'B' + ( 'O' << 8 ) + ( ( int )'D' << 16 ) + ( ( int )'Y' << 24 ) )
#define CMAPID ( 'C' + ( 'M' << 8 ) + ( ( int )'A' << 16 ) + ( ( int )'P' << 24 ) )

#define BPLANESIZE 128

void  Error( char *error, ... );
int16 MotoShort( int16 l );
int32 MotoLong( int32 l );

static byte bitplanes[ 9 ][ BPLANESIZE ];   // max size 1024 by 9 bit planes

/*
================
=
= Align
=
================
*/

int Align
   (
   int l
   )

   {
   if ( l & 1 )
      {
      return( l + 1 );
      }

   return( l );
   }

/*
================
=
= LBMRLEDecompress
=
= Source must be evenly aligned!
=
================
*/

byte *LBMRLEDecompress
   (
   byte *source,
   byte *unpacked,
   int   bpwidth
   )

   {
   int  count;
   byte b;
   byte rept;

   count = 0;

   do
      {
      rept = *source++;

      if ( rept > 0x80 )
         {
         rept = ( rept ^ 0xff ) + 2;
         b = *source++;
         memset( unpacked, b, rept );
         unpacked += rept;
         }
      else if ( rept < 0x80 )
         {
         rept++;
         memcpy( unpacked, source, rept );
         unpacked += rept;
         source += rept;
         }
      else
         {
         rept = 0;               // rept of 0x80 is NOP
         }

      count += rept;

      }
   while ( count < bpwidth );

   if ( count > bpwidth )
      {
      Error( "LBMRLEDecompress: Decompression exceeded width!\n" );
      }

   return( source );
   }

/*
=================
=
= MungeBitPlanes
=
=================
*/

void MungeBitPlanes
   (
   int   width,
   byte *dest,
   int   nplanes
   )

   {
   int  x;
   int  p;
   int  bit;
   int  color;
   int  offset;

   offset = 0;
   bit = 8;
   for ( x = 0; x < width; x++ )
      {
      color = 0;
      for ( p = 0; p < nplanes; p++ )
         {
         color |= bitplanes[ p ][ offset ] << p;
         }
      *dest++ = color;
      bit--;
      if ( bit == 0 )
         {
         offset++;
         bit = 8;
         }
      }
   }

/*
=================
=
= LoadLBM
=
=================
*/

int LoadLBM
   (
   byte *lbmbuffer,
   byte *picture,
   byte *palette,
   int  *width,
   int  *height
   )

   {
   byte   *LBMEND_P;
   int     formlength;
   int     y;
   int     chunktype;
   boolean masked = false;
   int     chunklength;
   byte   *body_p;
   byte   *LBM_P;
   int     rowsize;
   int     p;
   int     planes;
   int     formtype;
   byte   *pic_p;
   bmhd_t  bmhd;

   //
   // parse the LBM header
   //
   LBM_P = lbmbuffer;
   if ( *( int * )LBM_P != FORMID )
      {
      Error( "LoadLBM: No FORM ID at start of file!\n" );
      }

   LBM_P += 4;
   formlength = MotoLong( *( int * )LBM_P );
   LBM_P += 4;
   LBMEND_P = LBM_P + Align( formlength );

   formtype = *( int * )LBM_P;

   if ( ( formtype != ILBMID ) && ( formtype != PBMID ) )
      {
      Error( "Unrecognized form type: %c%c%c%c\n", formtype & 0xff,
         ( formtype >> 8 ) & 0xff, ( formtype >> 16 ) & 0xff, ( formtype >> 24 ) & 0xff );
      }

   LBM_P += 4;

   //
   // parse chunks
   //
   while ( LBM_P < LBMEND_P )
      {
      chunktype = *( int * )LBM_P;
      LBM_P += 4;
      chunklength = MotoLong( *( int * )LBM_P );
      LBM_P += 4;

      switch ( chunktype )
         {
         case BMHDID:
            memcpy( &bmhd, LBM_P, sizeof( bmhd ) );
            bmhd.w = MotoShort( bmhd.w );
            bmhd.h = MotoShort( bmhd.h );
            bmhd.x = MotoShort( bmhd.x );
            bmhd.y = MotoShort( bmhd.y );
            bmhd.pageWidth = MotoShort( bmhd.pageWidth );
            bmhd.pageHeight = MotoShort( bmhd.pageHeight );

            *width = bmhd.w;
            *height = bmhd.h;

            if ( ( bmhd.w > 320 ) || ( bmhd.h > 200 ) )
               {
               return( 1 );
               }
            break;

         case CMAPID:
            memset( palette, 0, 768 );
            memcpy( palette, LBM_P, chunklength );
            break;

         case BODYID:
            body_p = LBM_P;
            pic_p = picture;

            if ( formtype == PBMID )
               {
               //
               // unpack PBM
               //
               for ( y = 0; y < bmhd.h; y++, pic_p += bmhd.w )
                  {
                  if ( bmhd.compression == cm_rle1 )
                     {
                     body_p = LBMRLEDecompress( body_p, pic_p, bmhd.w );
                     }
                  else if ( bmhd.compression == cm_none )
                     {
                     memcpy( pic_p, body_p, bmhd.w );
                     body_p += Align( bmhd.w );
                     }
                  }
               }
            else
               {
               //
               // unpack ILBM
               //
               planes = bmhd.nPlanes;
               if ( bmhd.masking == ms_mask )
                  {
                  planes++;
                  masked = true;
                  }

               rowsize = ( ( bmhd.w + 15 ) / 16 ) * 2;

               for ( y = 0; y < bmhd.h; y++, pic_p += bmhd.w )
                  {
                  for ( p = 0; p < planes; p++ )
                     {
                     if ( bmhd.compression == cm_rle1 )
                        {
                        body_p = LBMRLEDecompress( body_p, bitplanes[ p ], rowsize );
                        }
                     else if ( bmhd.compression == cm_none )
                        {
                        memcpy( bitplanes[ p ], body_p, rowsize );
                        body_p += rowsize;
                        }
                     }

                  MungeBitPlanes( bmhd.w, pic_p, bmhd.nPlanes );
                  }
               }
            break;
         }

      LBM_P += Align( chunklength );
      }

   if ( masked )
      {
      return( 2 );
      }

   return( 0 );
   }

/*
==============
=
= SaveLBM
=
==============
*/

int SaveLBM
   (
   byte *data,
   byte *lbm,
   byte *palette,
   int   width,
   int   height
   )

   {
   int    *cmaplength;
   byte   *lbmptr;
   int    *chunk;
   int     length;
   int    *bodylength;
   int     odd;
   int    *formlength;
   bmhd_t  basebmhd;
   int    *bmhdlength;

   lbmptr = lbm;

   //
   // start FORM
   //
   *lbmptr++ = 'F';
   *lbmptr++ = 'O';
   *lbmptr++ = 'R';
   *lbmptr++ = 'M';

   formlength = ( int * )lbmptr;
   lbmptr += 4;                       // leave space for length

   *lbmptr++ = 'P';
   *lbmptr++ = 'B';
   *lbmptr++ = 'M';
   *lbmptr++ = ' ';

   //
   // write BMHD
   //
   *lbmptr++ = 'B';
   *lbmptr++ = 'M';
   *lbmptr++ = 'H';
   *lbmptr++ = 'D';

   chunk = ( int * )lbmptr;
   lbmptr += 4;                       // leave space for length

   memset( &basebmhd, 0, sizeof( basebmhd ) );
   bmhdlength = chunk;
   basebmhd.w = MotoShort( ( short )width );
   basebmhd.h = MotoShort( ( short )height );
   basebmhd.nPlanes = MotoShort( 8 );
   basebmhd.xAspect = MotoShort( 5 );
   basebmhd.yAspect = MotoShort( 6 );
   basebmhd.pageWidth = MotoShort( ( short )width );
   basebmhd.pageHeight = MotoShort( ( short )height );

   memcpy( lbmptr, &basebmhd, sizeof( basebmhd ) );
   lbmptr += sizeof( basebmhd );

   length = lbmptr - ( byte * )bmhdlength - 4;
   *bmhdlength = MotoLong( length );
   odd = length & 1;
   if ( odd )
      {
      *lbmptr++ = 0;                  // pad chunk to even offset
      }

   //
   // write CMAP
   //
   *lbmptr++ = 'C';
   *lbmptr++ = 'M';
   *lbmptr++ = 'A';
   *lbmptr++ = 'P';

   cmaplength = ( int * )lbmptr;
   lbmptr += 4;                       // leave space for length

   memcpy( lbmptr, palette, 768 );
   lbmptr += 768;

   length = lbmptr - ( byte * )cmaplength - 4;
   *cmaplength = MotoLong( length );
   if ( length & 1 )
      {
      *lbmptr++ = 0;                  // pad chunk to even offset
      }

   //
   // write BODY
   //
   *lbmptr++ = 'B';
   *lbmptr++ = 'O';
   *lbmptr++ = 'D';
   *lbmptr++ = 'Y';

   bodylength = ( int * )lbmptr;
   lbmptr += 4;                       // leave space for length

   memcpy( lbmptr, data, width * height );
   lbmptr += width * height;

   length = lbmptr - ( byte * )bodylength - 4;
   *bodylength = MotoLong( length );
   if ( length & 1 )
      {
      *lbmptr++ = 0;                  // pad chunk to even offset
      }

   //
   // done
   //
   length = lbmptr - ( byte * )formlength - 4;
   *formlength = MotoLong( length );
   if ( length & 1 )
      {
      *lbmptr++ = 0;                  // pad chunk to even offset
      }

   return( lbmptr - lbm );
   }
