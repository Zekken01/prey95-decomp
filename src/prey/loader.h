#ifndef _loader_h
#define _loader_h

/*
 * loader.c - reads the world: DEMO4.BSP (text, tokenlib) and DEMO4.BIN
 * (binary volume / shade map data).
 * World data layout (all offsets are byte offsets, structs are 1-byte
 * packed by the compiler, so explicit padding is spelled out):
 *   vector3        0x0C  { float x, y, z; }
 *   component_t    0x10  one coordinate value shared by many vertices
 *     0x00 float value          read from "x/y/zcomponents"
 *     0x04 float rest[ 3 ]      guess: transformed values (engine.c)
 *   vertexref_t    0x0C  "numverts" list in the .bsp: indices into the
 *     0x00 component_t *x       three component arrays
 *     0x04 component_t *y
 *     0x08 component_t *z
 *   vertex_t       0x20
 *     0x00 vector3 p            world position (copied from components)
 *     0x0C vector3 tp           transformed position (TransformVertices)
 *     0x18 float   sx, sy       guess: screen coordinates
 *   polygon_t      0xB0
 *     0x00 byte    id           running counter (static in ReadBSPPolygon)
 *     0x04 int     numverts
 *     0x08 vertex_t **verts
 *     0x0C vector3 normal       = plane of the owning node (flipped for opp)
 *     0x18 vector3 to           texture origin  (token "to", then XYZatUV)
 *     0x24 vector3 tu           texture u axis  (token "tu")
 *     0x30 vector3 tv           texture v axis  (token "tv")
 *     0x3C byte    pad[ 0x0C ]
 *     0x48 vector3 center       InitPolygon: average of the vertices
 *     0x54 float   radius       InitPolygon: bounding sphere
 *     0x58 int     pad58
 *     0x5C byte   *texture      WAD lump from token "tname" (NULL if "NULL")
 *     0x60 byte    pad60[ 0x18 ]  cleared in InitPolygonShademaps
 *     0x78 byte   *shademap     (w-1)*(h-1) bytes, SURFACE_MungeShadeMap
 *     0x7C int    *shaderows    row start offsets into shademap
 *     0x80 int     shadewidth   from the .bin
 *     0x84 int     shadeheight
 *     0x88 vector3 mins         InitPolygon bounding box
 *     0x94 vector3 maxs
 *     0xA0 float   umin, umax, vmin, vmax   from the .bin (stored as doubles)
 *   node_t         0x44  BSP node
 *     0x00 short   numsame      polygons facing the plane normal
 *     0x02 short   numopp       polygons facing away
 *     0x04 int     id
 *     0x08 int     incell       token "inid"
 *     0x0C portal_t *outcell    token "outid" (-1 -> NULL)
 *     0x10 int     xoffset      GetNodeOffsets: byte offsets (0/4/8) of the
 *     0x14 int     yoffset        two axes the plane is projected on
 *     0x18 float   a, b, c, d   plane
 *     0x28 int     pad[ 2 ]
 *     0x30 polygon_t **samepolys
 *     0x34 polygon_t **opppolys
 *     0x38 int     positive     sign of the dominant normal component
 *     0x3C node_t *front
 *     0x40 node_t *back
 *   cell_t         0x20  convex cell from the .bin (InitCellPolyhedron)
 *     0x00 int     numnodevisbytes
 *     0x04 int     numcellvisbytes
 *     0x08 int     numpoints
 *     0x0C int     numpolys
 *     0x10 vertex_t *points     (only p used; read as doubles)
 *     0x14 polygon_t *polys     (only numverts/verts used)
 *     0x18 byte   *nodevis
 *     0x1C byte   *cellvis
 *   portal_t       0x08  list from the .bin
 *     0x00 int     num
 *     0x04 short  *list
 *   world_t        0x44
 *     0x00 int     numpolys
 *     0x04 int     numverts
 *     0x08 int     numnodes
 *     0x0C int     numcells
 *     0x10 int     numportals
 *     0x14 int     numxcomponents, numycomponents, numzcomponents
 *     0x20 component_t *xcomponents, *ycomponents, *zcomponents
 *     0x2C node_t     *nodes
 *     0x30 polygon_t  *polys
 *     0x34 vertexref_t *vertexrefs
 *     0x38 vertex_t   *vertices
 *     0x3C cell_t     *cells
 *     0x40 portal_t   *portals
 *   camera_t       0x98
 *     0x00 int     pad[ 3 ]
 *     0x0C vector3 right, up, normal
 *     0x30 vector3 xaxis, yaxis, zaxis, origin2   right/up/normal applied
 *                                                 to _IVEC/_JVEC/_KVEC/_ZEROVEC
 *     0x60 vector3 origin       token "viewpoint"
 *     0x6C vector3 pad6c
 *     0x78 float   cosfov, sinfov, cosedge
 *     0x84 float   fov          159.8
 *     0x88 float   fixedfov     fov * 65536
 *     0x8C int     pad8c[ 3 ]
 */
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
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   void   *proj_;               // projected vertex (actor.h, engine.h)
   int     pad1c;
#else
   float   sx;                  // guess
   float   sy;                  // guess
#endif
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
