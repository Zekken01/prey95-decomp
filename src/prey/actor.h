#ifndef _actor_h
#define _actor_h

typedef unsigned char byte;
typedef int boolean;
typedef long fixed;

#define true  1
#define false 0

typedef struct
   {
   float x;
   float y;
   float z;
   } vector3;

#define DotProduct( a, b ) ( ( a ).x * ( b ).x + ( a ).y * ( b ).y + ( a ).z * ( b ).z )
#define VectorSubtract( a, b, c ) { ( c ).x = ( a ).x - ( b ).x; ( c ).y = ( a ).y - ( b ).y; ( c ).z = ( a ).z - ( b ).z; }

typedef struct
   {
   int   pad;
   fixed x;
   fixed y;
   } projvert_t;   // guess

typedef struct           // 32 bytes
   {
   vector3     world;    // 00
   vector3     view;     // 0C
   projvert_t *proj;     // 18
   byte        clip;     // 1C
   byte        pad[ 3 ];

   } vertex_t;   // guess

typedef struct           // 176 bytes
   {
   byte       color;     // 00
   byte       pad0[ 3 ];
   int        numverts;  // 04
   vertex_t **verts;     // 08
   vector3    vnormal;   // 0C
   vector3    point;     // 18
   vector3    uvec;      // 24
   vector3    vvec;      // 30
   vector3    normal;    // 3C
   float      pad1[ 4 ]; // 48
   float      d;         // 58
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   byte      *texture_;  // 5C
   byte       pad60[ 0x18 ];
   byte      *shademap_; // 78
   int       *shaderows_; // 7C
   byte       pad80[ 0xb0 - 0x80 ];
#else
   byte       pad2[ 0xb0 - 0x5c ];
#endif
   } polygon_t;   // guess

typedef struct actor_s   // 88 bytes
   {
   vector3    origin;    // 00
   vector3    xaxis;     // 0C
   vector3    yaxis;     // 18
   vector3    zaxis;     // 24
   int        numpolys;  // 30
   int        numverts;  // 34
   vertex_t  *verts;     // 38
   polygon_t *polys;     // 3C
   float      radius;    // 40
   float      yaw;       // 44
   float      pitch;     // 48
   float      roll;      // 4C
   struct actor_s *next; // 50
   struct actor_s *prev; // 54
   } actor_t;   // guess

typedef struct
   {
   vector3    velocity;  // 00
   vector3    xaxis;     // 0C
   vector3    yaxis;     // 18
   vector3    zaxis;     // 24
   float      m[ 3 ][ 3 ]; // 30
   vector3    vzero;     // 54
   vector3    origin;    // 60
   float      pad[ 8 ];  // 6C
   float      yaw;       // 8C
   float      pitch;     // 90
   float      roll;      // 94
   } camera_t;   // guess

typedef struct
   {
   int    numwalls;
   short *walls;
   } block_t;   // guess

typedef struct node_s    // 68 bytes
   {
   short      numpolys;  // 00
   short      pad0;
   int        pad1[ 2 ];
   block_t   *block;     // 0C
   int        pad2[ 2 ];
   vector3    normal;    // 18
   float      d;         // 24
   float      walldist;  // 28
   float      dist;      // 2C
   polygon_t **polys;    // 30
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   polygon_t **backpolys_; // 34
   int        positive_;   // 38
#else
   int        pad3[ 2 ];
#endif
   struct node_s *front; // 3C
   struct node_s *back;  // 40
   } node_t;   // guess

typedef struct blocker_s
   {
   float      dist;
   node_t    *node;
   struct blocker_s *next;
   struct blocker_s *prev;
   } blocker_t;   // guess

#define MAXBLOCKERS   64
#define MAXCOLLISIONS 8

extern void   *SafeMalloc( int size );
extern void    VECTOR3_VectorAdd( vector3 *c, vector3 *a, vector3 *b );
extern void    VECTOR3_VectorSub( vector3 *c, vector3 *a, vector3 *b );
extern void    VECTOR3_ScaleVector( vector3 *c, vector3 *a, float scale );
extern float   VECTOR3_VectorLength( vector3 *a );
extern void    VECTOR3_NormalizeVector( vector3 *a );
extern void    VECTOR3_CrossProduct( vector3 *c, vector3 *a, vector3 *b );
extern vector3 VECTOR3_RotateVAV( vector3 *v, vector3 *axis, float cosa, float sina );
extern void    Clip( polygon_t *poly );
extern void    MakeLinkedBrep( vertex_t *verts, int numverts, camera_t *cam );
extern void    Wireframe( void *brep, byte color );
extern void    ZBufferFill( void *brep, polygon_t *poly, camera_t *cam );
extern void    DrawBox( short x, short y, int size, int color );

extern vector3   _ZEROVEC;
extern vector3   _IVEC;
extern vector3   _JVEC;
extern vector3   _KVEC;
extern boolean   gravity;
extern node_t   *_BSPTNode;
extern void     *_currentlbrep;
extern byte      currdrawmode;
extern byte      currcolor;
extern byte      Red;
extern float     _texture_unit_length;
extern float     _aspect_ratio;
extern vertex_t  Postclipvert[];
extern int       Numclippedverts;

void       RenderActor( actor_t *actor, camera_t *cam );
boolean    BackFacing( vector3 *pt, polygon_t *poly );
void       UpdatePosition( vector3 *pos, vector3 *velocity );
void       CollectBlockingCandidates( node_t *node, vector3 *pt );
void       ProcessBlockingCandidates( node_t *root, vector3 *pos, vector3 *velocity );
void       ResetCollisionList( void );
boolean    CollisionListEmpty( void );
blocker_t *NewBlocker( float dist, node_t *node );
void       InstantiateBlockActor( vector3 *origin, vector3 *xaxis, vector3 *yaxis, vector3 *zaxis );
void AddBlock( vertex_t **verts, polygon_t **polys, vector3 *origin, vector3 *size );
void DefinePolygon( polygon_t *p, vertex_t *verts, int a, int b, int c, int d );

#endif
