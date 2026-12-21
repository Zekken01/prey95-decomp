#ifndef _engine_h
#define _engine_h

typedef unsigned char byte;

typedef struct
   {
   float x;
   float y;
   float z;
   } vector3;

typedef struct pcvert_s                   // postclip vertex / linked brep node
   {
   float             invz;
   int               x;
   int               y;
   struct pcvert_s  *next;
   struct pcvert_s  *prev;
   } pcvert_t;

typedef struct edge_s
   {
   int               x;
   int               y;
   int               dxdy;
   struct edge_s    *next;
   struct edge_s    *prev;
   } edge_t;

typedef struct
   {
   vector3           pos;
   vector3           xformed;
   pcvert_t         *pcvert;
   int               pad;              // guess
   } vertex_t;

typedef struct
   {
   float             value;
   vector3           v;
   } component_t;                      // guess

typedef struct
   {
   component_t      *comp[ 3 ];
   } vertref_t;                        // guess

typedef struct
   {
   byte              color;
   byte              unk01[ 3 ];       // guess
   int               numverts;
   vertex_t        **verts;
   vector3           normal;
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   int               unk18[ 17 ];
   byte             *texture_;         // 0x5C
   int               unk60[ 6 ];
#else
   int               unk18[ 24 ];      // guess
#endif
   byte             *shademap;         // 0x78
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   int              *shaderows_;       // 0x7C
   int               unk80[ 12 ];
#else
   int               unk7c[ 13 ];      // guess
#endif
   } polygon_t;

typedef struct node_s
   {
   short             numfrontpolys;
   short             numbackpolys;
   int               num;
   int               cell;
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   void             *unk0c;            // outcell / block
   int               unk10[ 2 ];
#else
   int               unk0c[ 3 ];
#endif
   vector3           normal;
   float             dist;
   float             side;
   int               unk2c;
   polygon_t       **frontpolys;
   polygon_t       **backpolys;
   int               unk38;
   struct node_s    *front;
   struct node_s    *back;
   } node_t;

typedef struct
   {
   int               unk00[ 2 ];
   int               numverts;
   int               numpolys;
   vertex_t         *verts;
   polygon_t        *polys;
   byte             *nodevis;
   byte             *incellvis;
   } cell_t;

typedef struct
   {
   int               numpolys;
   int               numverts;
   int               unk08[ 3 ];
   int               numcomps[ 3 ];
   component_t      *comps[ 3 ];
   node_t           *nodes;
   polygon_t        *polys;
   vertref_t        *vertrefs;
   vertex_t         *verts;
   cell_t           *cells;
   } level_t;

typedef struct
   {
   int               unk00[ 3 ];
   vector3           right;            // 0x0C guess
   vector3           up;               // 0x18 guess
   vector3           forward;          // 0x24 guess
   vector3           invmatrix[ 3 ];   // 0x30
   int               unk54[ 3 ];
   vector3           origin;           // 0x60
   float             unk6c[ 4 ];
   float             clipdist;         // 0x7C guess
   float             unk80;
   float             viewdist;         // 0x84 guess
   float             projscale;        // 0x88 guess
   } viewer_t;

typedef struct
   {
   short             width;
   short             height;
   short             offset;           // guess
   } miptex_t;

#define MAXPCVERTS 16000

typedef enum
   {
   dm_wireframe,                        // guess
   dm_solid,
   dm_texture
   } drawmode_t;

long FixedMul( long a, long b );
#pragma aux FixedMul =  \
   "imul ebx"           \
   "add  eax,8000h"     \
   "adc  edx,0"         \
   "shrd eax,edx,16"    \
   parm [eax] [ebx]     \
   value [eax]          \
   modify exact [eax edx];

long FixedDiv( long a, long b );
#pragma aux FixedDiv =  \
   "cdq"                \
   "shld edx,eax,16"    \
   "shl  eax,16"        \
   "idiv ebx"           \
   parm [eax] [ebx]     \
   value [eax]          \
   modify exact [eax edx];

void FloatToFixed( int *dest, float value );
#pragma aux FloatToFixed = \
   "fistp dword ptr [ebx]" \
   parm [ebx] [8087]       \
   modify exact [eax 8087];

// externals
void  SURFACE_Startup( void );
void  SURFACE_Shutdown( void );
byte  CMAP_BestColor( double r, double g, double b, byte *palette, int start, int end );
void  InitSpanBuffer( void );
void  FreeSpanBuffer( void );
void  ResetSpanBuffer( void );
void  AddSpan( int x1, int y1, int x2, int y2 );
void  VID_ClearViewBuffer( int color );
void  PRECISION_Low( void );
void  PRECISION_High( void );
void  VECTOR3_VectorAdd( vector3 *c, vector3 *a, vector3 *b );
void  VECTOR3_ScaleVector( vector3 *c, vector3 *a, float scale );
void  VECTOR3_NormalizeVector( vector3 *a );
void  VECTOR3_CrossProduct( vector3 *c, vector3 *a, vector3 *b );
void *WAD_CacheLumpName( char *name, void *zone, int tag );
void *SafeMalloc( int size );
void  Error( char *error, ... );
void  MOUSE_GetPosition( int *x, int *y );
int   MOUSE_GetButtons( void );
void  CLI_printf( char *fmt, ... );
void  Clip( polygon_t *poly );
void  MipmapSubdivide( polygon_t *poly, viewer_t *viewer );
void  TexturePrep( polygon_t *poly, viewer_t *viewer );
void  TextureSpan( int x1, int y1, int x2, int y2 );

extern byte      *Palette;
extern void      *mainzone;
extern int        float_precision;
extern float      _aspect_ratio;
extern float      _inv_aspect_ratio;
extern int        _currincell;
extern byte      *_currincellvis;
extern int        _numincellbytes;
extern byte      *_currnodevis;
extern int        _numnodebytes;
extern int        Numclippedverts;
extern vertex_t  *Postclipvert[];
extern int        _miplevel;
extern byte      *_shademap;
extern vector3    _IVEC;
extern vector3    _JVEC;
extern vector3    _KVEC;

void RenderSky( viewer_t *viewer );
void SkyTextureSpan( int x1, int y1, int x2, int y2 );
void CheckTransformAngles( viewer_t *viewer );
void TransformVertices( level_t *level, viewer_t *viewer );
void PolygonRayHit( node_t *node, vector3 *start, vector3 *dir );
polygon_t *NodeBlockingPoly( polygon_t **polys, int numpolys, vector3 *point, vector3 *normal );
void IncrementalLine( int x1, int y1, int x2, int y2, int color );
void InitEdgeLists( void );
void SolidFillSpan( int x1, int y1, int x2, int y2 );
void RenderIncell( cell_t *cell, viewer_t *viewer );
void RenderPolygon( polygon_t *poly, viewer_t *viewer );
void MakeLinkedBrep( vertex_t **verts, int numverts, viewer_t *viewer );
void RenderBSPTreeBackToFront( node_t *node, viewer_t *viewer );
float SideOfPlane( node_t *node, viewer_t *viewer, float *facing );
void RenderBSPTreeFrontToBack( node_t *node, viewer_t *viewer );
int  ViewerIncell( viewer_t *viewer, level_t *level );
void DecompressCell( level_t *level, int cell );
void RLE_Decompress( byte *src, byte *dest, int length, byte escape );
void DrawBox( short x, short y, short size, byte color );

#endif
