#ifndef _clip_h
#define _clip_h

#define MAXPOLYVERTS  64                  // guess
#define MAXSPLITVERTS 128                 // guess
#define MINZ          80                  // guess

typedef struct
   {
   float  wx;                             // guess
   float  wy;                             // guess
   float  wz;                             // guess
   float  x;
   float  y;
   float  z;
   void  *pvertex;                        // guess: projected vertex (engine.c)
   char   clipcode;
   char   pad[ 3 ];                      // guess
   } vertex_t;                            // guess

typedef struct
   {
   int        color;                      // guess
   int        numverts;
   vertex_t **verts;
   } polygon_t;                           // guess: full layout in texture.c

typedef struct
   {
   char       pad[ 0x84 ];                // guess: matrix at 0xC, origin at 0x60
   float      dist;                       // guess
   } view_t;                              // guess

typedef struct
   {
   double x1;
   double y1;
   double x2;
   double y2;
   } line_t;                              // guess

extern float _texture_unit_length;
extern int   _miplevel;

void MakeLinkedBrep( vertex_t **verts, int numverts, view_t *view );
void RenderPolygon( polygon_t *p, view_t *view );
void BresenhamLine( int x1, int y1, int x2, int y2, int color );

#endif
