#ifndef _texture_h
#define _texture_h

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

#endif
