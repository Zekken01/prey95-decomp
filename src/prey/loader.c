#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

/*
 * loader.c - reads the world: DEMO4.BSP (text, tokenlib) and DEMO4.BIN
 * (binary volume / shade map data).
 *
 * World data layout (all offsets are byte offsets, structs are 1-byte
 * packed by the compiler, so explicit padding is spelled out):
 *
 *   vector3        0x0C  { float x, y, z; }
 *
 *   component_t    0x10  one coordinate value shared by many vertices
 *     0x00 float value          read from "x/y/zcomponents"
 *     0x04 float rest[ 3 ]      guess: transformed values (engine.c)
 *
 *   vertexref_t    0x0C  "numverts" list in the .bsp: indices into the
 *     0x00 component_t *x       three component arrays
 *     0x04 component_t *y
 *     0x08 component_t *z
 *
 *   vertex_t       0x20
 *     0x00 vector3 p            world position (copied from components)
 *     0x0C vector3 tp           transformed position (TransformVertices)
 *     0x18 float   sx, sy       guess: screen coordinates
 *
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
 *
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
 *
 *   cell_t         0x20  convex cell from the .bin (InitCellPolyhedron)
 *     0x00 int     numnodevisbytes
 *     0x04 int     numcellvisbytes
 *     0x08 int     numpoints
 *     0x0C int     numpolys
 *     0x10 vertex_t *points     (only p used; read as doubles)
 *     0x14 polygon_t *polys     (only numverts/verts used)
 *     0x18 byte   *nodevis
 *     0x1C byte   *cellvis
 *
 *   portal_t       0x08  list from the .bin
 *     0x00 int     num
 *     0x04 short  *list
 *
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
 *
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

int   _numnodebytes;
unsigned char *_currnodevis;
int   _currincell;
float _aspect_ratio;
int   _numincellbytes;
static int thandle;
unsigned char *_currincellvis;
float shademem;
int   _fixed_inv_aspect_ratio;
float _texture_unit_length;
float _inv_aspect_ratio;
float _texture_scale;

void InitCamera( camera_t *cam )
   {
   vector3 corner;
   vector3 up;
   vector3 xvec;
   float   s;
   float   c;
   vector3 right;
   vector3 edge;
   vector3 normal;
   vector3 yvec;

   memset( cam, 0, sizeof( camera_t ) );

   TOKEN_GetSpecific( thandle, "CAMERA" );
   TOKEN_GetSpecific( thandle, "viewpoint" );

   TOKEN_Get( thandle, 0 );
   cam->origin.x = strtod( token, NULL );

   TOKEN_Get( thandle, 0 );
   cam->origin.y = strtod( token, NULL );

   TOKEN_Get( thandle, 0 );
   cam->origin.z = strtod( token, NULL );

   TOKEN_GetSpecific( thandle, "viewnormal" );

   TOKEN_Get( thandle, 0 );
   normal.x = strtod( token, NULL );

   TOKEN_Get( thandle, 0 );
   normal.y = strtod( token, NULL );

   TOKEN_Get( thandle, 0 );
   normal.z = strtod( token, NULL );

   VECTOR3_NormalizeVector( &normal );

   TOKEN_GetSpecific( thandle, "viewangle" );
   TOKEN_Get( thandle, 0 );

   xvec.x = 1; xvec.y = 0; xvec.z = 0;
   yvec.x = 0; yvec.y = 1; yvec.z = 0;

   if ( fabs( normal.x ) > fabs( normal.y ) )
      {
      if ( fabs( normal.z ) > fabs( normal.x ) )
         {
         up = VECTOR3_RotateVAV( &normal, &yvec, 0, -1 );
         }
      else
         {
         up = VECTOR3_RotateVAV( &normal, &yvec, 0, -1 );
         }
      }
   else
      {
      if ( fabs( normal.z ) > fabs( normal.y ) )
         {
         up = VECTOR3_RotateVAV( &normal, &xvec, 0, -1 );
         }
      else
         {
         up = VECTOR3_RotateVAV( &normal, &xvec, 0, -1 );
         }
      }

   VECTOR3_CrossProduct( &right, &normal, &up );
   VECTOR3_ScaleVector( &right, &right, -1 );

   cam->normal = normal;
   cam->up = up;
   cam->right = right;

   cam->fov = 159.8;
   cam->fixedfov = cam->fov * 65536.0f;

   VECTOR3_ScaleVector( &right, &right, 160 );
   VECTOR3_ScaleVector( &up, &up, 100 );
   VECTOR3_ScaleVector( &normal, &normal, cam->fov );

   corner.x = right.x + up.x + normal.x;
   corner.y = right.y + up.y + normal.y;
   corner.z = right.z + up.z + normal.z;
   VECTOR3_VectorAdd( &edge, &up, &normal );

   VECTOR3_NormalizeVector( &corner );
   VECTOR3_NormalizeVector( &edge );
   VECTOR3_NormalizeVector( &normal );

   c = corner.x * normal.x + corner.y * normal.y + corner.z * normal.z;
   s = sqrt( 1 - c * c );

   cam->cosfov = c;
   cam->sinfov = s;

   c = edge.x * normal.x + edge.y * normal.y + edge.z * normal.z;
   cam->cosedge = c;

   cam->origin2.x = cam->right.x * _ZEROVEC.x + cam->right.y * _ZEROVEC.y + cam->right.z * _ZEROVEC.z;
   cam->origin2.y = cam->up.x * _ZEROVEC.x + cam->up.y * _ZEROVEC.y + cam->up.z * _ZEROVEC.z;
   cam->origin2.z = cam->normal.x * _ZEROVEC.x + cam->normal.y * _ZEROVEC.y + cam->normal.z * _ZEROVEC.z;
   cam->xaxis.x = cam->right.x * _IVEC.x + cam->right.y * _IVEC.y + cam->right.z * _IVEC.z;
   cam->xaxis.y = cam->up.x * _IVEC.x + cam->up.y * _IVEC.y + cam->up.z * _IVEC.z;
   cam->xaxis.z = cam->normal.x * _IVEC.x + cam->normal.y * _IVEC.y + cam->normal.z * _IVEC.z;
   cam->yaxis.x = cam->right.x * _JVEC.x + cam->right.y * _JVEC.y + cam->right.z * _JVEC.z;
   cam->yaxis.y = cam->up.x * _JVEC.x + cam->up.y * _JVEC.y + cam->up.z * _JVEC.z;
   cam->yaxis.z = cam->normal.x * _JVEC.x + cam->normal.y * _JVEC.y + cam->normal.z * _JVEC.z;
   cam->zaxis.x = cam->right.x * _KVEC.x + cam->right.y * _KVEC.y + cam->right.z * _KVEC.z;
   cam->zaxis.y = cam->up.x * _KVEC.x + cam->up.y * _KVEC.y + cam->up.z * _KVEC.z;
   cam->zaxis.z = cam->normal.x * _KVEC.x + cam->normal.y * _KVEC.y + cam->normal.z * _KVEC.z;

   _aspect_ratio = 1.6;
   _inv_aspect_ratio = 0.625;
   _fixed_inv_aspect_ratio = 640;
   }

int ReadBSPPolygon( world_t *world )
   {
   static unsigned char polyid = 0;
   polygon_t     *poly;
   int            index;
   int            list[ 50 ];
   int           *p;
   int            n;
   int            i;

   TOKEN_GetInteger( thandle, &index, 0 );
   poly = &world->polys[ index ];
   p = list;
   poly->id = polyid++;

   TOKEN_GetSpecific( thandle, "verts" );
   n = 0;
   while ( TOKEN_TokenAvailable( thandle, 0 ) == 1 )
      {
      TOKEN_GetInteger( thandle, p, 0 );
      n++;
      p++;
      }
   poly->numverts = n;
   poly->verts = SafeMalloc( n * sizeof( vertex_t * ) );
   for ( i = 0; i < poly->numverts; i++ )
      {
      poly->verts[ i ] = world->vertices + list[ i ];
      }

   TOKEN_GetSpecific( thandle, "tname" );
   TOKEN_Get( thandle, 0 );
   if ( strcmp( token, "NULL" ) )
      {
      poly->texture = WAD_CacheLumpName( token, mainzone, 1 );
      }
   else
      {
      poly->texture = NULL;
      }

   TOKEN_GetSpecific( thandle, "tu" );
   TOKEN_Get( thandle, 0 );
   poly->tu.x = strtod( token, NULL );
   TOKEN_Get( thandle, 0 );
   poly->tu.y = strtod( token, NULL );
   TOKEN_Get( thandle, 0 );
   poly->tu.z = strtod( token, NULL );

   TOKEN_GetSpecific( thandle, "tv" );
   TOKEN_Get( thandle, 0 );
   poly->tv.x = strtod( token, NULL );
   TOKEN_Get( thandle, 0 );
   poly->tv.y = strtod( token, NULL );
   TOKEN_Get( thandle, 0 );
   poly->tv.z = strtod( token, NULL );

   TOKEN_GetSpecific( thandle, "to" );
   TOKEN_Get( thandle, 0 );
   poly->to.x = strtod( token, NULL );
   TOKEN_Get( thandle, 0 );
   poly->to.y = strtod( token, NULL );
   TOKEN_Get( thandle, 0 );
   poly->to.z = strtod( token, NULL );

   XYZatUV( poly, &poly->to.x, &poly->to.y, &poly->to.z, poly->umin, poly->vmin );

   InitPolygon( poly );

   return( index );
   }

void FreeBSPPolygon( polygon_t *poly ) { SafeFree( poly->verts ); }


void FreeVertexComponents( component_t *components ) { SafeFree( components ); }


void ReadBSPNode( world_t *world )
   {
   node_t *node;
   int     list[ 1000 ];
   int     frontid;
   int     id;
   int     backid;
   int     first;
   int     done;
   int     done2;
   int     outid;
   int     index;
   int     i;

   TOKEN_GetSpecific( thandle, "node" );
   TOKEN_GetInteger( thandle, &id, 0 );
   node = &world->nodes[ id ];
   memset( node, 0, sizeof( node_t ) );
   node->id = id;

   TOKEN_GetSpecific( thandle, "A" );
   TOKEN_Get( thandle, 0 );
   node->a = strtod( token, NULL );

   TOKEN_GetSpecific( thandle, "B" );
   TOKEN_Get( thandle, 0 );
   node->b = strtod( token, NULL );

   TOKEN_GetSpecific( thandle, "C" );
   TOKEN_Get( thandle, 0 );
   node->c = strtod( token, NULL );

   TOKEN_GetSpecific( thandle, "D" );
   TOKEN_Get( thandle, 0 );
   node->d = strtod( token, NULL );

   GetNodeOffsets( node );

   TOKEN_GetSpecific( thandle, "inid" );
   TOKEN_Get( thandle, 0 );
   node->incell = atoi( token );

   TOKEN_GetSpecific( thandle, "outid" );
   TOKEN_Get( thandle, 0 );
   outid = atoi( token );
   node->outcell = ( outid == -1 ) ? NULL : &world->portals[ outid ];

   TOKEN_Get( thandle, 1 );

   node->numsame = 0;
   node->numopp = 0;
   first = 1;

   memset( list, 0, sizeof( list ) );

   if ( !strcmp( token, "samenormal" ) )
      {
      done = 0;
      do
         {
         TOKEN_Get( thandle, 1 );
         if ( !strcmp( token, "polygon" ) )
            {
            index = ReadBSPPolygon( world );
            list[ node->numsame ] = index;
            node->numsame++;
            first = 0;
            }
         else
            {
            done = 1;
            }
         if ( !first )
            {
            node->samepolys = SafeMalloc( node->numsame * sizeof( polygon_t * ) );
            for ( i = 0; i < node->numsame; i++ )
               {
               node->samepolys[ i ] = &world->polys[ list[ i ] ];
               }
            }
         }
      while ( !done );
      }

   memset( list, 0, sizeof( list ) );

   if ( !strcmp( token, "oppnormal" ) )
      {
      done2 = 0;
      do
         {
         TOKEN_Get( thandle, 1 );
         if ( !strcmp( token, "polygon" ) )
            {
            list[ node->numopp ] = ReadBSPPolygon( world );
            node->numopp++;
            }
         else
            {
            done2 = 1;
            }
         node->opppolys = SafeMalloc( node->numopp * sizeof( polygon_t * ) );
         for ( i = 0; i < node->numopp; i++ )
            {
            node->opppolys[ i ] = &world->polys[ list[ i ] ];
            }
         }
      while ( !done2 );
      }

   if ( !strcmp( token, "front" ) )
      {
      TOKEN_GetInteger( thandle, &frontid, 0 );
      node->front = &world->nodes[ frontid ];
      TOKEN_Get( thandle, 1 );
      }

   if ( !strcmp( token, "back" ) )
      {
      TOKEN_GetInteger( thandle, &backid, 0 );
      node->back = &world->nodes[ backid ];
      TOKEN_Get( thandle, 1 );
      }

   TOKEN_UnGet( thandle );

   for ( i = 0; i < node->numsame; i++ )
      {
      vector3 *n;

      n = &node->samepolys[ i ]->normal;
      n->x = node->a;
      n->y = node->b;
      n->z = node->c;
      }

   for ( i = 0; i < node->numopp; i++ )
      {
      vector3 *n;

      n = &node->opppolys[ i ]->normal;
      n->x = -node->a;
      n->y = -node->b;
      n->z = -node->c;
      }
   }


void FreeBSPNode( node_t *node )
   {
   if ( node->numsame )
      {
      SafeFree( node->samepolys );
      }
   if ( node->numopp )
      {
      SafeFree( node->opppolys );
      }
   }


void LoadVertexComponents( component_t **components, int *num, char *name )
   {
   int          i;
   component_t *c;

   TOKEN_GetSpecific( thandle, name );
   TOKEN_GetInteger( thandle, num, 0 );
   *components = SafeMalloc( *num * sizeof( component_t ) );
   c = *components;
   for ( i = 0; i < *num; i++ )
      {
      TOKEN_Get( thandle, 1 );
      c->value = strtod( token, NULL );
      c++;
      }
   }

void LoadVertices( world_t *world )
   {
   vertexref_t *ref;
   vertex_t    *vert;
   int          num;
   int          i;

   TOKEN_GetSpecific( thandle, "numverts" );
   TOKEN_GetInteger( thandle, &world->numverts, 0 );
   num = world->numverts;
   world->vertices = SafeMalloc( num * sizeof( vertex_t ) );
   world->vertexrefs = SafeMalloc( num * sizeof( vertexref_t ) );
   ref = world->vertexrefs;
   vert = world->vertices;
   for ( i = 0; i < num; i++ )
      {
      TOKEN_Get( thandle, 1 );
      ref->x = &world->xcomponents[ atoi( token ) ];
      TOKEN_Get( thandle, 0 );
      ref->y = &world->ycomponents[ atoi( token ) ];
      TOKEN_Get( thandle, 0 );
      ref->z = &world->zcomponents[ atoi( token ) ];
      vert->p.x = ref->x->value;
      vert->p.y = ref->y->value;
      vert->p.z = ref->z->value;
      ref++;
      vert++;
      }
   }


void FreeVertices( world_t *world )
   {
   SafeFree( world->vertices );
   SafeFree( world->vertexrefs );
   }

int LoadMap( char *name, world_t *world, camera_t *cam )
   {
   char     filename[ 256 ];
   camera_t ident;
   int      handle;
   int      i;

   strcpy( filename, name );
   strcat( filename, ".bsp" );
   if ( !SafeFileExists( filename ) )
      {
      CLI_printf( "Could not find: %s\n", filename );
      return( 0 );
      }

   InitVolumeData( name, world, &handle );
   if ( !handle )
      {
      return( 0 );
      }

   CLI_printf( " world address %p\n", world );
   thandle = TOKEN_Load( filename );
   TOKEN_Reset( thandle );
   shademem = 0;

   InitCamera( cam );

   TOKEN_GetSpecific( thandle, "texturelength" );
   TOKEN_Get( thandle, 0 );
   _texture_unit_length = strtod( token, NULL );
   _texture_scale = 1.0 / ( _texture_unit_length * _texture_unit_length );

   LoadVertexComponents( &world->xcomponents, &world->numxcomponents, "xcomponents" );
   LoadVertexComponents( &world->ycomponents, &world->numycomponents, "ycomponents" );
   LoadVertexComponents( &world->zcomponents, &world->numzcomponents, "zcomponents" );
   LoadVertices( world );

   ident.right.x = 1; ident.right.y = 0; ident.right.z = 0;
   ident.up.x = 0; ident.up.y = 1; ident.up.z = 0;
   ident.normal.x = 0; ident.normal.y = 0; ident.normal.z = 1;
   ident.origin.x = ident.origin.y = ident.origin.z = 0;
   TransformVertices( world, &ident );

   TOKEN_GetSpecific( thandle, "numpolys" );
   TOKEN_GetInteger( thandle, &world->numpolys, 0 );
   world->polys = SafeMalloc( world->numpolys * sizeof( polygon_t ) );
   InitPolygonShademaps( handle, world );

   TOKEN_GetSpecific( thandle, "numnodes" );
   TOKEN_GetInteger( thandle, &world->numnodes, 0 );
   world->nodes = SafeMalloc( world->numnodes * sizeof( node_t ) );
   CLI_printf( "Reading BSP tree, %ld nodes\n", world->numnodes );
   for ( i = 0; i < world->numnodes; i++ )
      {
      ReadBSPNode( world );
      }

   SetMipdists( cam );

   fprintf( outp, "\n shademem %f", shademem );

   SafeClose( handle );
   TOKEN_Free( thandle );

   return( 1 );
   }


void InsureDataIntegrity( world_t *world )
   {
   float      u;
   node_t    *node;
   int        k;
   double     dist;
   polygon_t *poly;
   float      vv;
   int        i;
   FILE      *fp;
   int        j;
   vertex_t  *v;

   fp = fopen( "enguv.dat", "wt" );
   for ( i = 0; i < world->numnodes; i++ )
      {
      node = &world->nodes[ i ];
      for ( j = 0; j < node->numsame; j++ )
         {
         poly = node->samepolys[ j ];
         for ( k = 0; k < poly->numverts; k++ )
            {
            v = poly->verts[ k ];
            dist = node->a * v->p.x + node->b * v->p.y + node->c * v->p.z + node->d;
            if ( fabs( dist ) > 0.02 )
               {
               printf( "\ndist = %f!", dist );
               }
            }
         }
      }

   for ( i = 0; i < world->numpolys; i++ )
      {
      poly = &world->polys[ i ];
      fprintf( fp, "\n\npoly %ld\n", i );
      for ( j = 0; j < poly->numverts; j++ )
         {
         v = poly->verts[ j ];
         UVatXYZ( poly, &u, &vv, v->p.x, v->p.y, v->p.z );
         fprintf( fp, "\nu %f v %f", u, vv );
         }
      }
   fclose( fp );
   exit( 0 );
   }


void FreeWorld( world_t *world )
   {
   int i;

   FreeVolumeData( world );

   FreeVertexComponents( world->xcomponents );
   FreeVertexComponents( world->ycomponents );
   FreeVertexComponents( world->zcomponents );
   FreeVertices( world );

   for ( i = 0; i < world->numpolys; i++ )
      {
      FreeBSPPolygon( &world->polys[ i ] );
      }

   FreePolygonShademaps( world );
   SafeFree( world->polys );

   for ( i = 0; i < world->numnodes; i++ )
      {
      FreeBSPNode( &world->nodes[ i ] );
      }
   SafeFree( world->nodes );
   }


void InitCellPolyhedron( cell_t *cell, int *handle )
   {
   vertex_t **vp;
   int        i;
   polygon_t *poly;
   double     z;
   int        index;
   double     x;
   double     y;
   vertex_t  *pt;
   int        j;

   memset( cell, 0, sizeof( cell_t ) );

   SafeRead( *handle, &cell->numpoints, 4 );
   if ( cell->numpoints )
      {
      cell->points = SafeMalloc( cell->numpoints * sizeof( vertex_t ) );
      pt = cell->points;
      for ( i = 0; i < cell->numpoints; i++ )
         {
         SafeRead( *handle, &x, 8 );
         SafeRead( *handle, &y, 8 );
         SafeRead( *handle, &z, 8 );
         pt->p.x = x;
         pt->p.y = y;
         pt->p.z = z;
         pt++;
         }
      }

   SafeRead( *handle, &cell->numpolys, 4 );
   if ( cell->numpolys )
      {
      cell->polys = SafeMalloc( cell->numpolys * sizeof( polygon_t ) );
      memset( cell->polys, 0, cell->numpolys * sizeof( polygon_t ) );
      poly = cell->polys;
      for ( i = 0; i < cell->numpolys; i++ )
         {
         SafeRead( *handle, &poly->numverts, 4 );
         poly->verts = SafeMalloc( poly->numverts * sizeof( vertex_t * ) );
         vp = poly->verts;
         for ( j = 0; j < poly->numverts; j++ )
            {
            SafeRead( *handle, &index, 4 );
            *vp = &cell->points[ index ];
            vp++;
            }
         poly++;
         }
      }
   }


void FreeCellPolyhedron( cell_t *cell )
   {
   int        i;
   polygon_t *poly;

   if ( cell->numpoints )
      {
      SafeFree( cell->points );
      }

   poly = cell->polys;
   for ( i = 0; i < cell->numpolys; i++ )
      {
      FreeBSPPolygon( poly );
      poly++;
      }

   if ( cell->numpolys )
      {
      SafeFree( cell->polys );
      }
   }

void InitVolumeData( char *name, world_t *world, int *handle )
   {
   char      filename[ 256 ];
   cell_t   *cell;
   portal_t *portal;
   int       numcells;
   int       numportals;
   int       num;
   int       value;
   int       i;
   int       j;

   strcpy( filename, name );
   strcat( filename, ".bin" );
   if ( !SafeFileExists( filename ) )
      {
      CLI_printf( "Could not find: %s\n", filename );
      *handle = 0;
      return;
      }

   *handle = SafeOpenRead( filename, 0 );
   SafeRead( *handle, &world->numcells, 4 );
   SafeRead( *handle, &world->numportals, 4 );
   SafeRead( *handle, &world->numnodes, 4 );
   numcells = world->numcells;
   numportals = world->numportals;
   num = world->numnodes;

   _numincellbytes = ( numcells + 7 ) >> 3;
   _numnodebytes = ( num + 7 ) >> 3;
   _currincellvis = SafeMalloc( _numincellbytes );
   _currnodevis = SafeMalloc( _numnodebytes );

   world->cells = SafeMalloc( numcells * sizeof( cell_t ) );
   cell = world->cells;
   for ( i = 0; i < numcells; i++ )
      {
      InitCellPolyhedron( cell, handle );
      SafeRead( *handle, &cell->numcellvisbytes, 4 );
      cell->cellvis = SafeMalloc( cell->numcellvisbytes );
      SafeRead( *handle, cell->cellvis, cell->numcellvisbytes );
      SafeRead( *handle, &cell->numnodevisbytes, 4 );
      cell->nodevis = SafeMalloc( cell->numnodevisbytes );
      SafeRead( *handle, cell->nodevis, cell->numnodevisbytes );
      cell++;
      }

   world->portals = SafeMalloc( numportals * sizeof( portal_t ) );
   portal = world->portals;
   for ( i = 0; i < numportals; i++ )
      {
      SafeRead( *handle, &num, 4 );
      portal->num = num;
      if ( num )
         {
         portal->list = SafeMalloc( num * sizeof( short ) );
         }
      for ( j = 0; j < num; j++ )
         {
         SafeRead( *handle, &value, 4 );
         portal->list[ j ] = value;
         }
      portal++;
      }
   }

void FreeVolumeData( world_t *world )
   {
   cell_t   *cell;
   portal_t *portal;
   int       i;

   cell = world->cells;
   for ( i = 0; i < world->numcells; i++ )
      {
      FreeCellPolyhedron( cell );
      SafeFree( cell->cellvis );
      SafeFree( cell->nodevis );
      cell++;
      }

   portal = world->portals;
   for ( i = 0; i < world->numportals; i++ )
      {
      SafeFree( portal->list );
      portal++;
      }

   SafeFree( _currincellvis );
   SafeFree( _currnodevis );
   SafeFree( world->cells );
   SafeFree( world->portals );
   }


void InitPolygonShademaps( int handle, world_t *world )
   {
   polygon_t     *poly;
   unsigned char *temp;
   double         value;
   int            num;
   int            index;
   int            size;
   int            offset;
   int            i;
   int            j;

   SURFACE_InitMapList();

   SafeRead( handle, &num, 4 );
   for ( i = 0; i < num; i++ )
      {
      SafeRead( handle, &index, 4 );
      poly = &world->polys[ index ];
      SafeRead( handle, &value, 8 );
      poly->umin = value;
      SafeRead( handle, &value, 8 );
      poly->umax = value;
      SafeRead( handle, &value, 8 );
      poly->vmin = value;
      SafeRead( handle, &value, 8 );
      poly->vmax = value;
      SafeRead( handle, &poly->shadewidth, 4 );
      SafeRead( handle, &poly->shadeheight, 4 );
      size = poly->shadewidth * poly->shadeheight;
      poly->shademap = SafeMalloc( ( poly->shadewidth - 1 ) * ( poly->shadeheight - 1 ) );
      temp = SafeMalloc( size );
      SafeRead( handle, temp, size );
      SURFACE_MungeShadeMap( temp, poly->shadewidth, poly->shadeheight, poly->shademap );
      SafeFree( temp );
      memset( poly->pad60, 0, sizeof( poly->pad60 ) );
      poly->shaderows = SafeMalloc( poly->shadeheight * sizeof( int ) );
      offset = 0;
      for ( j = 0; j < poly->shadeheight; j++ )
         {
         poly->shaderows[ j ] = offset;
         offset += poly->shadewidth - 1;
         }
      }

   SURFACE_GenerateMaps();
   SURFACE_FreeMapList();
   }

void FreePolygonShademaps( world_t *world )
   {
   int i;

   for ( i = 0; i < world->numpolys; i++ )
      {
      SafeFree( world->polys[ i ].shademap );
      SafeFree( world->polys[ i ].shaderows );
      }
   }


void GetNodeOffsets( node_t *node )
   {
   float ax;
   float ay;
   float az;

   ax = fabs( node->a );
   ay = fabs( node->b );
   az = fabs( node->c );

   if ( ax > ay )
      {
      if ( ax > az )
         {
         node->xoffset = 4; node->yoffset = 8; node->positive = ( node->a > 0 );
         }
      else
         {
         node->xoffset = 0; node->yoffset = 4; node->positive = ( node->c > 0 );
         }
      }
   else
      {
      if ( ay > az )
         {
         node->xoffset = 8; node->yoffset = 0; node->positive = ( node->b > 0 );
         }
      else
         {
         node->xoffset = 0; node->yoffset = 4; node->positive = ( node->c > 0 );
         }
      }
   }

#define MIN( a, b ) ( ( a ) < ( b ) ? ( a ) : ( b ) )
#define MAX( a, b ) ( ( a ) > ( b ) ? ( a ) : ( b ) )

void InitPolygon( polygon_t *poly )
   {
   float      minz;
   float      maxx;
   float      sumz;
   vertex_t  *v;
   float      maxy;
   float      maxz;
   int        j;
   float      maxdist;
   float      sumy;
   float      miny;
   float      dist;
   float      dy;
   float      dz;
   float      dx;
   float      scale;
   float      sumx;
   int        i;
   float      minx;

   minx = miny = minz = 1e20;
   maxx = maxy = maxz = -1e20;
   sumx = sumy = sumz = 0;

   for ( i = 0; i < poly->numverts; i++ )
      {
      v = poly->verts[ i ];
      minx = MIN( minx, v->tp.x );
      miny = MIN( miny, v->tp.y );
      minz = MIN( minz, v->tp.z );
      maxx = MAX( maxx, v->tp.x );
      maxy = MAX( maxy, v->tp.y );
      maxz = MAX( maxz, v->tp.z );
      sumx += v->tp.x;
      sumy += v->tp.y;
      sumz += v->tp.z;
      }

   poly->mins.x = minx;
   poly->mins.y = miny;
   poly->mins.z = minz;
   poly->maxs.x = maxx;
   poly->maxs.y = maxy;
   poly->maxs.z = maxz;
   scale = 1.0 / poly->numverts;
   poly->center.x = sumx * scale;
   poly->center.y = sumy * scale;
   poly->center.z = sumz * scale;

   maxdist = 0;
   for ( j = 0; j < poly->numverts; j++ )
      {
      v = poly->verts[ j ];
      dx = v->tp.x - poly->center.x;
      dy = v->tp.y - poly->center.y;
      dz = v->tp.z - poly->center.z;
      dist = dx * dx + dy * dy + dz * dz;
      maxdist = MAX( maxdist, dist );
      }
   poly->radius = sqrt( maxdist );
   }
