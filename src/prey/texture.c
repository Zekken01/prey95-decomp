#include <math.h>

typedef unsigned char byte;

typedef struct
   {
   float x;
   float y;
   float z;
   } vector3;

typedef struct
   {
   short width;                           // guess
   short height;                          // guess
   short mipoffsets[ 4 ];                 // guess
   } texture_t;                           // guess

typedef struct
   {
   int        color;                      // guess
   int        numverts;                   // guess
   void     **verts;                      // guess
   char       pad0[ 0xC ];                // guess
   vector3    origin;                     // guess
   vector3    uvec;                       // guess
   vector3    vvec;                       // guess
   char       pad1[ 0x5C - 0x3C ];        // guess
   texture_t *texture;                    // guess
   char       pad2[ 0x78 - 0x60 ];        // guess
   byte      *shademap;                   // guess
   int       *vlookup;                    // guess
   int        lightwidth;                 // guess
   int        lightheight;                // guess
   } polygon_t;                           // guess

typedef struct
   {
   char       pad0[ 0xC ];                // guess
   float      matrix[ 3 ][ 3 ];           // guess
   char       pad1[ 0x60 - 0x30 ];        // guess
   vector3    origin;                     // guess
   char       pad2[ 0x84 - 0x6C ];        // guess
   float      dist;                       // guess
   } view_t;                              // guess

#pragma aux FloatToInt = \
   "fistp dword ptr [ebx]" \
   parm [ebx] [8087];

void FloatToInt( int *dest, double value );

void VECTOR3_CrossProduct( vector3 *c, vector3 *a, vector3 *b );
void RASTER_DrawBlockPrep( void );
void RASTER_DrawBlockLine( void );
#pragma aux RASTER_DrawBlockPrep modify [eax ebx ecx edx esi edi];
#pragma aux RASTER_DrawBlockLine modify [eax ebx ecx edx esi edi];

extern polygon_t *_currpoly;
extern byte    ( *colormap )[ 256 ];
extern byte    ( *prelitmap )[ 16 ][ 16 ];
extern int        ylookup[];
extern byte      *display_buffer;
extern short      zbuffer[];
extern int        _shading;
extern int        blockshading;
extern float      _texture_scale;

static float _xoff = 160 * 65536;
static float _yoff = 100 * 65536;

int    RASTER_srcaddlookup[ 4 ];          // guess
static float dudc;
static float dudy;
static float dudx;
static float dvdc;
static float dvdy;
static float dvdx;
static float dwdc;
static float vstep;
static float ustep;
static float wstep;
short *_zbuffptr;
byte  *RASTER_colormap;
int    RASTER_surfacewidth;
int    _vnodes;
int    RASTER_vshift;
int    RASTER_shadeshift;
int    RASTER_fracshift;
byte  *RASTER_shademap;
static int _maxv;
static int _maxu;
static float dwdy;
static float dwdx;
int    _unodes;
int    RASTER_uand;
int    RASTER_vand;
static int _rightshift;
static int _leftshift;
int    _fixed_w;
int    RASTER_count;
int    RASTER_ustep;
int    RASTER_vfrac;
int    RASTER_ufrac;
int    RASTER_vstep;
byte  *RASTER_srcptr;
byte  *RASTER_destptr;
int   *RASTER_vlookup;
int    _fixed_dwdc;
int    _miplevel;
int    _fixed_dwdx;
int    _fixed_dwdy;
byte  *_shademap;
static int unused1;                       // guess: unnamed 4-byte hole in the exe BSS
byte  *_texture;

void TexturePrep( polygon_t *p, view_t *view )
   {
   vector3 u;
   float f;
   vector3 normal;
   float e;
   vector3 d;
   vector3 v;
   float b;
   float g;
   float h;
   float a;
   float c;
   vector3 o;

   if ( _miplevel < 0 )
      _miplevel = 0;
   _texture = ( byte * )p->texture + p->texture->mipoffsets[ _miplevel ];
   _leftshift = 6 - _miplevel;
   _rightshift = _miplevel + 16;
   _maxu = 63 >> _miplevel;
   _maxv = 63 >> _miplevel;

   RASTER_srcptr = _texture;
   RASTER_vlookup = p->vlookup;
   RASTER_colormap = ( byte * )colormap;
   RASTER_shademap = _shademap;
   RASTER_vshift = _leftshift;
   RASTER_shadeshift = 4 - _miplevel;
   RASTER_fracshift = _rightshift;
   RASTER_vand = _maxv;
   RASTER_uand = _maxv;
   RASTER_DrawBlockPrep();
   _vnodes = ( ( _currpoly->lightheight - 2 ) << 20 ) + 1;
   _unodes = ( ( _currpoly->lightwidth - 2 ) << 20 ) + 1;

   d.x = p->origin.x - view->origin.x;
   d.y = p->origin.y - view->origin.y;
   d.z = p->origin.z - view->origin.z;
   o.x = view->matrix[ 0 ][ 0 ] * d.x + view->matrix[ 0 ][ 1 ] * d.y + view->matrix[ 0 ][ 2 ] * d.z;
   o.y = view->matrix[ 1 ][ 0 ] * d.x + view->matrix[ 1 ][ 1 ] * d.y + view->matrix[ 1 ][ 2 ] * d.z;
   o.z = view->matrix[ 2 ][ 0 ] * d.x + view->matrix[ 2 ][ 1 ] * d.y + view->matrix[ 2 ][ 2 ] * d.z;
   u.x = view->matrix[ 0 ][ 0 ] * p->uvec.x + view->matrix[ 0 ][ 1 ] * p->uvec.y + view->matrix[ 0 ][ 2 ] * p->uvec.z;
   u.y = view->matrix[ 1 ][ 0 ] * p->uvec.x + view->matrix[ 1 ][ 1 ] * p->uvec.y + view->matrix[ 1 ][ 2 ] * p->uvec.z;
   u.z = view->matrix[ 2 ][ 0 ] * p->uvec.x + view->matrix[ 2 ][ 1 ] * p->uvec.y + view->matrix[ 2 ][ 2 ] * p->uvec.z;
   v.x = view->matrix[ 0 ][ 0 ] * p->vvec.x + view->matrix[ 0 ][ 1 ] * p->vvec.y + view->matrix[ 0 ][ 2 ] * p->vvec.z;
   v.y = view->matrix[ 1 ][ 0 ] * p->vvec.x + view->matrix[ 1 ][ 1 ] * p->vvec.y + view->matrix[ 1 ][ 2 ] * p->vvec.z;
   v.z = view->matrix[ 2 ][ 0 ] * p->vvec.x + view->matrix[ 2 ][ 1 ] * p->vvec.y + view->matrix[ 2 ][ 2 ] * p->vvec.z;

   VECTOR3_CrossProduct( &normal, &u, &v );

   c = normal.z * view->dist * 65536;

   a = o.z * v.y - o.y * v.z;
   b = o.x * v.z - o.z * v.x;
   e = ( o.y * v.x - o.x * v.y ) * view->dist * 65536;

   f = o.y * u.z - o.z * u.y;
   g = o.z * u.x - o.x * u.z;
   h = ( o.x * u.y - o.y * u.x ) * view->dist * 65536;

   dwdx = normal.x;
   dwdy = normal.y;

   _fixed_dwdx = dwdx * 16777216;

   dudx = a * 65536;
   dudy = b * 65536;
   dudc = e * 65536;

   dvdx = f * 65536;
   dvdy = g * 65536;
   dvdc = h * 65536;

   dwdc = c - ( dwdx * _xoff + dwdy * _yoff );
   dudc -= dudx * _xoff + dudy * _yoff;
   dvdc -= dvdx * _xoff + dvdy * _yoff;

   ustep = dudx * 524288;
   vstep = dvdx * 524288;
   wstep = dwdx * 524288;
   }

void DrawBlockShadeSpan( int u, int v, int du, int dv, byte *dest, int count )
   {
   RASTER_destptr = dest - 1;
   RASTER_ufrac = u;
   RASTER_vfrac = v;
   RASTER_ustep = du;
   RASTER_vstep = dv;
   RASTER_count = count;
   if ( count > 0 )
      RASTER_DrawBlockLine();
   }

void DrawShadeSpan( int u, int v, int du, int dv, byte *dest, int count )
   {
   int  sv;
   int  i;
   int  x;
   int  iv;
   byte shade;
   int  su;
   int  lit;
   int  iu;

   i = 0;
   if ( i <= count )
      {
      do
         {
         x = u >> 16;
         iv = v >> 16;
         iu = x;
         if ( iv < 0 )
            iv = 0;
         if ( iu < 0 )
            iu = 0;
         su = iu >> 4;
         sv = iv >> 4;
         iu >>= _miplevel;
         iv >>= _miplevel;
         if ( su > _currpoly->lightwidth - 2 )
            su = _currpoly->lightwidth - 2;
         if ( sv > _currpoly->lightheight - 2 )
            sv = _currpoly->lightheight - 2;
         shade = *( _shademap + su + ( _currpoly->lightwidth - 1 ) * sv );
         lit = shade;
         lit = prelitmap[ lit ][ iv & 15 ][ iu & 15 ];
         *dest++ = colormap[ lit >> 3 ][ _texture[ ( ( iv & _maxv ) << _leftshift ) + ( iu & _maxu ) ] ];
         u += du;
         v += dv;
         i++;
         }
      while ( i <= count );
      }
   }

void DrawUnshadedSpan( int u, int v, int du, int dv, byte *dest, int count )
   {
   int i;

   for ( i = 0; i <= count; i++ )
      {
      *dest++ = _texture[ ( ( _maxv & ( v >> _rightshift ) ) << _leftshift ) + ( ( u >> _rightshift ) & _maxu ) ];
      u += du;
      v += dv;
      }
   }

void DrawAndZBufferSpan( int u, int v, int du, int dv, byte *dest, int count )
   {
   int i;

   for ( i = 0; i < count; i++ )
      {
      *dest++ = _texture[ ( ( ( v >> _rightshift ) & _maxv ) << _leftshift ) + ( ( u >> _rightshift ) & _maxu ) ];
      *_zbuffptr = _fixed_w;
      _zbuffptr++;
      _fixed_w += _fixed_dwdx;
      u += du;
      v += dv;
      }
   }

void DrawCachedSpan( int u, int v, int du, int dv, byte *dest, int count )
   {
   int i;

   for ( i = 0; i < count; i++ )
      {
      *dest++ = _texture[ ( ( _maxv & ( v >> _rightshift ) ) << _leftshift ) + ( ( u >> _rightshift ) & _maxu ) ];
      u += du;
      v += dv;
      }
   }


void ZBufferSpan( short *zbuf, int count, int w )
   {
   for ( ; count >= 0; count--, w += _fixed_dwdx )
      *zbuf++ = w >> 9;
   }

#pragma aux StartDivide = \
   "fld1" \
   "fdiv dword ptr [eax]" \
   parm [eax];

#pragma aux EndDivide = \
   "fstp dword ptr [eax]" \
   parm [eax];

// StartDivide leaves 1/w in st0 behind the compiler's back while the span
// is drawn; EndDivide pops it.  The exe has no store/reload of the quotient.
void StartDivide( float *w );
void EndDivide( float *dest );

void TextureSpan( int x1, int y, int x2, int unused )        // guess: 4th arg of the span function type, unused
   {
   int   xe;
   byte *dest;
   int   x;
   int   u0;
   int   v0;
   int   u1;
   int   v1;
   float u;
   int   count;
   int   dv;
   int   du;
   float w;
   int   yy;
   int   offset;
   float winv;
   float v;

   x = x1 >> 16;
   yy = y >> 16;
   xe = x2 >> 16;

   x1 &= 0xffff0000;
   y &= 0xffff0000;

   u = dudx * x1 + dudy * y + dudc;
   v = dvdx * x1 + dvdy * y + dvdc;
   w = dwdx * x1 + dwdy * y + dwdc;
   FloatToInt( &_fixed_w, w );
   winv = 1.0f / w;

   FloatToInt( &u0, u * winv );
   FloatToInt( &v0, v * winv );
   if ( u0 < 0 )
      u0 = 0;
   if ( v0 < 0 )
      v0 = 0;
   if ( u0 > _unodes )
      u0 = _unodes;
   if ( v0 > _vnodes )
      v0 = _vnodes;

   w += wstep;
   winv = 1.0f / w;
   u += ustep;
   v += vstep;
   FloatToInt( &u1, u * winv );
   FloatToInt( &v1, v * winv );

   if ( u1 < 0 )
      u1 = 0;
   if ( v1 < 0 )
      v1 = 0;
   if ( u1 > _unodes )
      u1 = _unodes;
   if ( v1 > _vnodes )
      v1 = _vnodes;
   du = ( u1 - u0 ) >> 3;
   dv = ( v1 - v0 ) >> 3;

   offset = ylookup[ yy ] + x;
   dest = display_buffer + offset;
   _zbuffptr = &zbuffer[ offset ];

   count = xe - x;
   while ( count >= 8 )
      {
      w += wstep;
      StartDivide( &w );
      if ( _shading )
         {
         if ( blockshading )
            DrawBlockShadeSpan( u0, v0, du, dv, dest, 8 );
         else
            DrawShadeSpan( u0, v0, du, dv, dest, 8 );
         }
      else
         DrawUnshadedSpan( u0, v0, du, dv, dest, 8 );
      EndDivide( &winv );
      dest += 8;
      u += ustep;
      v += vstep;
      u0 = u1;
      v0 = v1;
      FloatToInt( &u1, u * winv );
      FloatToInt( &v1, v * winv );
      if ( u1 < 0 )
         u1 = 0;
      if ( v1 < 0 )
         v1 = 0;
      if ( u1 > _unodes )
         u1 = _unodes;
      if ( v1 > _vnodes )
         v1 = _vnodes;
      count -= 8;
      du = ( u1 - u0 ) >> 3;
      dv = ( v1 - v0 ) >> 3;
      }

   if ( _shading )
      {
      if ( blockshading )
         DrawBlockShadeSpan( u0, v0, du, dv, dest, count + 1 );
      else
         DrawShadeSpan( u0, v0, du, dv, dest, count + 1 );
      }
   else
      DrawUnshadedSpan( u0, v0, du, dv, dest, count + 1 );
   }


void UVatXYZ( polygon_t *p, float *u, float *v, float x, float y, float z )
   {
   vector3 *origin;
   vector3 *uvec;
   vector3 *vvec;
   vector3  d;

   origin = &p->origin;
   uvec = &p->uvec;
   vvec = &p->vvec;

   d.x = x - origin->x;
   d.y = y - origin->y;
   d.z = z - origin->z;
   *u = ( d.x * uvec->x + d.y * uvec->y + d.z * uvec->z ) * _texture_scale;
   *v = ( d.x * vvec->x + d.y * vvec->y + d.z * vvec->z ) * _texture_scale;
   }

void XYZatUV( polygon_t *p, float *x, float *y, float *z, float u, float v )
   {
   vector3 *origin;
   vector3 *uvec;
   vector3 *vvec;

   origin = &p->origin;
   uvec = &p->uvec;
   vvec = &p->vvec;

   *x = uvec->x * u + origin->x + vvec->x * v;
   *y = uvec->y * u + origin->y + vvec->y * v;
   *z = uvec->z * u + origin->z + vvec->z * v;
   }
