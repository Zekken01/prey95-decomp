#ifndef _loader_h
#define _loader_h

typedef struct
   {
   float x;
   float y;
   float z;
   } vector3;

typedef struct
   {
   float value;
   float rest[ 3 ];             // guess
   } component_t;

typedef struct
   {
   component_t *x;
   component_t *y;
   component_t *z;
   } vertexref_t;

typedef struct
   {
   vector3 p;
   vector3 tp;                  // guess
   float   sx;                  // guess
   float   sy;                  // guess
   } vertex_t;

typedef struct
   {
   unsigned char  id;
   char           pad1[ 3 ];
   int            numverts;
   vertex_t     **verts;
   vector3        normal;
   vector3        to;
   vector3        tu;
   vector3        tv;
   char           pad3c[ 0x0c ];
   vector3        center;
   float          radius;
   int            pad58;
   unsigned char *texture;
   char           pad60[ 0x18 ];
   unsigned char *shademap;
   int           *shaderows;
   int            shadewidth;
   int            shadeheight;
   vector3        mins;
   vector3        maxs;
   float          umin;
   float          umax;
   float          vmin;
   float          vmax;
   } polygon_t;

typedef struct
   {
   int    num;
   short *list;
   } portal_t;

typedef struct node_s
   {
   short           numsame;
   short           numopp;
   int             id;
   int             incell;
   portal_t       *outcell;
   int             xoffset;
   int             yoffset;
   float           a;
   float           b;
   float           c;
   float           d;
   int             pad28[ 2 ];
   polygon_t     **samepolys;
   polygon_t     **opppolys;
   int             positive;
   struct node_s  *front;
   struct node_s  *back;
   } node_t;

typedef struct
   {
   int            numnodevisbytes;
   int            numcellvisbytes;
   int            numpoints;
   int            numpolys;
   vertex_t      *points;
   polygon_t     *polys;
   unsigned char *nodevis;
   unsigned char *cellvis;
   } cell_t;

typedef struct
   {
   int           numpolys;
   int           numverts;
   int           numnodes;
   int           numcells;
   int           numportals;
   int           numxcomponents;
   int           numycomponents;
   int           numzcomponents;
   component_t  *xcomponents;
   component_t  *ycomponents;
   component_t  *zcomponents;
   node_t       *nodes;
   polygon_t    *polys;
   vertexref_t  *vertexrefs;
   vertex_t     *vertices;
   cell_t       *cells;
   portal_t     *portals;
   } world_t;

typedef struct
   {
   int      pad0[ 3 ];
   vector3  right;
   vector3  up;
   vector3  normal;
   vector3  xaxis;
   vector3  yaxis;
   vector3  zaxis;
   vector3  origin2;
   vector3  origin;
   vector3  pad6c;
   float    cosfov;
   float    sinfov;
   float    cosedge;
   float    fov;
   float    fixedfov;
   int      pad8c[ 3 ];
   } camera_t;

extern char    token[];
extern void   *mainzone;
extern FILE   *outp;
extern vector3 _IVEC;
extern vector3 _JVEC;
extern vector3 _KVEC;
extern vector3 _ZEROVEC;

void  TOKEN_GetSpecific( int handle, char *str );
void  TOKEN_Get( int handle, int crossline );
void  TOKEN_GetInteger( int handle, int *num, int crossline );
int   TOKEN_TokenAvailable( int handle, int crossline );
void  TOKEN_UnGet( int handle );
int   TOKEN_Load( char *filename );
void  TOKEN_Reset( int handle );
void  TOKEN_Free( int handle );
void *SafeMalloc( long size );
void  SafeFree( void *ptr );
int   SafeFileExists( const char *filename );
int   SafeOpenRead( const char *filename, int filetype );
void  SafeRead( int handle, void *buffer, long count );
void  SafeClose( int handle );
void *WAD_CacheLumpName( char *name, void *zone, int tag );
void  CLI_printf( char *fmt, ... );
void  VECTOR3_ScaleVector( vector3 *c, vector3 *a, float scale );
void  VECTOR3_VectorAdd( vector3 *c, vector3 *a, vector3 *b );
void  VECTOR3_NormalizeVector( vector3 *a );
void  VECTOR3_CrossProduct( vector3 *c, vector3 *a, vector3 *b );
vector3 VECTOR3_RotateVAV( vector3 *v, vector3 *axis, float cosa, float sina );
void  XYZatUV( polygon_t *p, float *x, float *y, float *z, float u, float v );
void  UVatXYZ( polygon_t *p, float *u, float *v, float x, float y, float z );
void  TransformVertices( world_t *world, camera_t *cam );
void  SetMipdists( camera_t *cam );
void  SURFACE_InitMapList( void );
void  SURFACE_MungeShadeMap( unsigned char *src, int width, int height, unsigned char *dest );
void  SURFACE_GenerateMaps( void );
void  SURFACE_FreeMapList( void );

void  InitVolumeData( char *name, world_t *world, int *handle );
void  FreeVolumeData( world_t *world );
void  InitPolygonShademaps( int handle, world_t *world );
void  FreePolygonShademaps( world_t *world );
void  GetNodeOffsets( node_t *node );
void  InitPolygon( polygon_t *poly );

#endif
