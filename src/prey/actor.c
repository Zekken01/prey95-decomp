#include <stdlib.h>
#include <string.h>
#include <math.h>

typedef unsigned char byte;
typedef int boolean;
typedef long fixed;

#ifndef true
#define true  1
#define false 0
#endif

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
   byte       pad2[ 0xb0 - 0x5c ];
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
   int        pad3[ 2 ];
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

vector3           UnitGravityVector = { 0, -1, 0 };
static vector3    GravityVector = { 0, -120, 0 };

static blocker_t  EmptyBlocker[ MAXBLOCKERS ];
static node_t    *CollisionNode[ MAXCOLLISIONS ];
static float      _sphere_radius;
static actor_t   *ActorList;
node_t           *_BSPTroot;
static blocker_t *BlockerList;
static int        _surfaceid;
static node_t   **_collisiondptr;
static blocker_t *newblocker;

/*
=================
=
= SetSphereRadius
=
=================
*/

void SetSphereRadius
   (
   float radius
   )

   {
   _sphere_radius = radius;
   }

/*
=================
=
= RenderActors
=
=================
*/

void RenderActors
   (
   camera_t *cam
   )

   {
   actor_t *actor;

   for( actor = ActorList->next; actor != ActorList; actor = actor->next )
      {
      RenderActor( actor, cam );
      }
   }

/*
=================
=
= RenderActor
=
=================
*/

void RenderActor
   (
   actor_t *actor,
   camera_t *cam
   )

   {
   vector3    pos;
   vector3    xaxis;
   vector3    yaxis;
   vector3    zaxis;
   vector3    delta;
   vector3    diff;


   vertex_t  *vert;
   polygon_t *poly;
   int        i;

   VectorSubtract( cam->origin, actor->origin, delta );
   pos.x = DotProduct( delta, actor->xaxis );
   pos.y = DotProduct( delta, actor->yaxis );
   pos.z = DotProduct( delta, actor->zaxis );

   xaxis.x = DotProduct( cam->xaxis, actor->xaxis );
   xaxis.y = DotProduct( cam->xaxis, actor->yaxis );
   xaxis.z = DotProduct( cam->xaxis, actor->zaxis );

   yaxis.x = DotProduct( cam->yaxis, actor->xaxis );
   yaxis.y = DotProduct( cam->yaxis, actor->yaxis );
   yaxis.z = DotProduct( cam->yaxis, actor->zaxis );

   zaxis.x = DotProduct( cam->zaxis, actor->xaxis );
   zaxis.y = DotProduct( cam->zaxis, actor->yaxis );
   zaxis.z = DotProduct( cam->zaxis, actor->zaxis );

   VECTOR3_ScaleVector( &yaxis, &yaxis, _aspect_ratio );

   vert = actor->verts;
   for( i = 0; i < actor->numverts; i++, vert++ )
      {
      VectorSubtract( vert->world, pos, diff );

      vert->view.x = DotProduct( xaxis, diff );
      vert->view.y = DotProduct( yaxis, diff );
      vert->view.z = DotProduct( zaxis, diff );

      vert->clip = 0;
      vert->proj = NULL;
      }

   poly = actor->polys;
   for( i = 0; i < actor->numpolys; i++, poly++ )
      {
      if ( !BackFacing( &pos, poly ) )
         {
         Clip( poly );
         if ( Numclippedverts >= 3 )
            {
            poly->vnormal.x = poly->normal.x * actor->xaxis.x + poly->normal.y * actor->yaxis.x +
               poly->normal.z * actor->zaxis.x;
            poly->vnormal.y = poly->normal.x * actor->xaxis.y + poly->normal.y * actor->yaxis.y +
               poly->normal.z * actor->zaxis.y;
            poly->vnormal.z = poly->normal.x * actor->xaxis.z + poly->normal.y * actor->yaxis.z +
               poly->normal.z * actor->zaxis.z;

            MakeLinkedBrep( Postclipvert, Numclippedverts, cam );
            currcolor = poly->color;
            switch( currdrawmode )
               {
               case 0:
                  Wireframe( _currentlbrep, Red );
                  break;

               case 1:
               case 2:
                  ZBufferFill( _currentlbrep, poly, cam );
                  break;
               }
            }
         }
      }
   }

/*
=================
=
= BackFacing
=
=================
*/

boolean BackFacing
   (
   vector3 *pt,
   polygon_t *poly
   )

   {
   return( DotProduct( *pt, poly->normal ) + poly->d <= 0 );
   }

/*
=================
=
= PlayerTryMove
=
=================
*/

void PlayerTryMove
   (
   node_t *root,
   camera_t *cam
   )

   {
   vector3 dest;
   vector3 pos;
   float   speed;

   if ( gravity )
      {
      VECTOR3_VectorAdd( &cam->velocity, &cam->velocity, &GravityVector );
      }

   _sphere_radius = 200.0f;
   pos.x = cam->origin.x; pos.y = cam->origin.y - 10000.0f; pos.z = cam->origin.z;
   speed = VECTOR3_VectorLength( &cam->velocity );
   if ( speed > 600.0f )
      {
      VECTOR3_ScaleVector( &cam->velocity, &cam->velocity, 600.0f / speed );
      }

   ResetCollisionList();
   VECTOR3_VectorAdd( &dest, &pos, &cam->velocity );
   CollectBlockingCandidates( root, &dest );
   ProcessBlockingCandidates( root, &pos, &cam->velocity );

   _sphere_radius = 1800.0f;
   pos.y += 10000.0f;

   ResetCollisionList();
   VECTOR3_VectorAdd( &dest, &pos, &cam->velocity );
   CollectBlockingCandidates( root, &dest );
   ProcessBlockingCandidates( root, &pos, &cam->velocity );

   UpdatePosition( &pos, &cam->velocity );

   cam->origin.x = pos.x;
   cam->origin.y = pos.y;
   cam->origin.z = pos.z;
   if ( !gravity )
      {
      cam->velocity.x = 0;
      cam->velocity.y = 0;
      cam->velocity.z = 0;
      }
   }

/*
=================
=
= Accelerate
=
=================
*/

void Accelerate
   (
   vector3 *velocity,
   vector3 *accel
   )

   {
   VECTOR3_VectorAdd( velocity, velocity, accel );
   }

/*
=================
=
= UpdatePosition
=
=================
*/

void UpdatePosition
   (
   vector3 *pos,
   vector3 *velocity
   )

   {
   pos->x += velocity->x;
   pos->y += velocity->y;
   pos->z += velocity->z;
   }

/*
=================
=
= RotateCameraAV
=
=================
*/

void RotateCameraAV
   (
   vector3 *axis,
   float angle,
   vector3 *a,
   vector3 *b
   )

   {
   float cosa;
   float sina;

   if ( angle )
      {
      cosa = cos( angle );
      sina = sin( angle );

      *a = VECTOR3_RotateVAV( a, axis, cosa, sina );
      *b = VECTOR3_RotateVAV( b, axis, cosa, sina );
      }
   }

/*
=================
=
= UpdateVelocity
=
=================
*/

void UpdateVelocity
   (
   vector3 *velocity,
   camera_t *cam,
   vector3 *accel
   )

   {
   velocity->x += accel->x * cam->xaxis.x + accel->y * cam->yaxis.x + accel->z * cam->zaxis.x;
   velocity->y += accel->x * cam->xaxis.y + accel->y * cam->yaxis.y + accel->z * cam->zaxis.y;
   velocity->z += accel->x * cam->xaxis.z + accel->y * cam->yaxis.z + accel->z * cam->zaxis.z;
   }

/*
=================
=
= UpdateCamera
=
=================
*/

void UpdateCamera
   (
   camera_t *cam,
   vector3 *angles,
   vector3 *accel
   )

   {
   vector3 t;
   float   s;
   vector3 x;
   float   cp;
   vector3 y;
   float   sp;
   vector3 z;
   double  r;
   float   c;

   x = cam->xaxis;

   y = cam->yaxis;
   z = cam->zaxis;

   UpdateVelocity( &cam->velocity, cam, accel );
   RotateCameraAV( &x, angles->x, &y, &z );
   RotateCameraAV( &y, angles->y, &x, &z );
   RotateCameraAV( &z, angles->z, &x, &y );

   VECTOR3_NormalizeVector( &x );
   VECTOR3_CrossProduct( &t, &x, &y );
   VECTOR3_NormalizeVector( &t );
   VECTOR3_CrossProduct( &y, &t, &x );
   VECTOR3_NormalizeVector( &y );
   VECTOR3_CrossProduct( &z, &x, &y );
   VECTOR3_NormalizeVector( &z );

   cam->xaxis = x;
   cam->yaxis = y;
   cam->zaxis = z;

   cam->yaw = atan2( -z.x, z.z );
   c = cos( cam->yaw );
   s = sin( cam->yaw );
   cam->pitch = atan2( -z.y, -s * z.x + c * z.z );
   cp = cos( cam->pitch );
   sp = sin( cam->pitch );
   r = -sp * s * x.x + cp * x.y + sp * c * x.z;
   cam->roll = atan2( r, c * x.x + s * x.z );

   cam->vzero.x = DotProduct( cam->xaxis, _ZEROVEC );
   cam->vzero.y = DotProduct( cam->yaxis, _ZEROVEC );
   cam->vzero.z = DotProduct( cam->zaxis, _ZEROVEC );

   cam->m[ 0 ][ 0 ] = x.x; cam->m[ 0 ][ 1 ] = y.x; cam->m[ 0 ][ 2 ] = z.x;
   cam->m[ 1 ][ 0 ] = x.y; cam->m[ 1 ][ 1 ] = y.y; cam->m[ 1 ][ 2 ] = z.y;
   cam->m[ 2 ][ 0 ] = x.z; cam->m[ 2 ][ 1 ] = y.z; cam->m[ 2 ][ 2 ] = z.z;
   }

/*
=================
=
= SphereInBlock
=
=================
*/

boolean SphereInBlock
   (
   node_t *node,
   vector3 *pt,
   float radius
   )

   {
   float   dist;

   dist = DotProduct( node->normal, *pt ) + node->d;

   if ( dist < -radius )
      {
      if ( node->back )
         return( SphereInBlock( node->back, pt, radius ) );
      else
         return( true );
      }
   else if ( dist > radius )
      {
      if ( node->front )
         return( SphereInBlock( node->front, pt, radius ) );
      else
         return( false );
      }
   else
      {
      if ( node->back )
         {
         if ( SphereInBlock( node->back, pt, radius ) == true )
            return( true );
         else if ( node->front )
            return( SphereInBlock( node->front, pt, radius ) );
         else
            return( false );
         }
      else
         return( true );
      }
   }

/*
=================
=
= WhichBlockSphereIsIn
=
=================
*/

block_t *WhichBlockSphereIsIn
   (
   node_t *node,
   vector3 *pt,
   float radius
   )

   {
   float    dist;
   block_t *block;

   dist = DotProduct( node->normal, *pt ) + node->d;

   if ( dist < -radius )
      {
      if ( node->back )
         return( WhichBlockSphereIsIn( node->back, pt, radius ) );
      else
         return( node->block );
      }
   else if ( dist > radius )
      {
      if ( node->front )
         return( WhichBlockSphereIsIn( node->front, pt, radius ) );
      else
         return( NULL );
      }
   else
      {
      if ( node->back )
         {
         block = WhichBlockSphereIsIn( node->back, pt, radius );
         if ( block )
            return( block );
         else if ( node->front )
            return( WhichBlockSphereIsIn( node->front, pt, radius ) );
         else
            return( NULL );
         }
      else
         return( node->block );
      }
   }

/*
=================
=
= AddBlockingCandidate
=
=================
*/

void AddBlockingCandidate
   (
   node_t *node
   )

   {
   *_collisiondptr = node;
   _collisiondptr++;
   }

/*
=================
=
= NewDist
=
=================
*/

float NewDist
   (
   node_t *node,
   vector3 *pt
   )

   {
   return( DotProduct( node->normal, *pt ) + node->d );
   }

/*
=================
=
= CollectBlockingCandidates
=
=================
*/

void CollectBlockingCandidates
   (
   node_t *node,
   vector3 *pt
   )

   {
   float dist;

   if ( node == NULL )
      return;

   dist = node->dist = NewDist( node, pt );

   if ( dist > _sphere_radius )
      {
      CollectBlockingCandidates( node->front, pt );
      }
   else if ( dist < -_sphere_radius )
      {
      if ( node->back != NULL )
         CollectBlockingCandidates( node->back, pt );
      else
         AddBlockingCandidate( node );
      }
   else
      {
      if ( node->back == NULL )
         AddBlockingCandidate( node );
      else
         CollectBlockingCandidates( node->back, pt );
      CollectBlockingCandidates( node->front, pt );
      }
   }

/*
=================
=
= ClosestWall
=
=================
*/

node_t *ClosestWall
   (
   block_t *block,
   float *mindist
   )

   {
   node_t *closest;
   node_t *node;
   float   d;
   int     i;

   *mindist = 1e20f;
   closest = NULL;
   for( i = 0; i < block->numwalls; i++ )
      {
      node = &_BSPTNode[ block->walls[ i ] ];
      d = node->walldist;
      if ( ( d > _sphere_radius - 50.0f ) && ( d < *mindist ) )
         {
         closest = node;
         *mindist = d;
         }
      }

   return( closest );
   }

/*
=================
=
= InsertBlockWalls
=
=================
*/

void InsertBlockWalls
   (
   block_t *block
   )

   {
   blocker_t *blocker;
   blocker_t *b;
   node_t    *node;
   float      d;
   int        i;

   for( i = 0; i < block->numwalls; i++ )
      {
      node = &_BSPTNode[ block->walls[ i ] ];
      d = node->walldist;
      if ( d > _sphere_radius - 50.0f )
         {
         blocker = NewBlocker( d, node );
         for( b = BlockerList->next; b != BlockerList; b = b->next )
            {
            if ( blocker->dist <= b->dist )
               break;
            }
         blocker->next = b;
         blocker->prev = b->prev;
         b->prev->next = blocker;
         b->prev = blocker;
         }
      }
   }

/*
=================
=
= ProcessBlockingCandidates
=
=================
*/

void ProcessBlockingCandidates
   (
   node_t *root,
   vector3 *pos,
   vector3 *velocity
   )

   {
   vector3    normal;
   node_t    *node;
   vector3    newpos;
   node_t   **n;
   vector3    v;
   blocker_t *b;

   if ( CollisionListEmpty() )
      return;

   for( n = CollisionNode; n < _collisiondptr; n++ )
      {
      InsertBlockWalls( ( *n )->block );
      }

   v = *velocity;
   for( b = BlockerList->next; b != BlockerList; b = b->next )
      {
      node = b->node;
      normal.x = node->normal.x; normal.y = node->normal.y; normal.z = node->normal.z;
      AdjustVelocity( &normal, pos, &v );
      VECTOR3_VectorAdd( &newpos, pos, &v );
      if ( WhichBlockSphereIsIn( root, &newpos, _sphere_radius ) == NULL )
         {
         VECTOR3_ScaleVector( &v, &v, 0.7f );
         velocity->x = v.x;
         velocity->y = v.y;
         velocity->z = v.z;
         return;
         }
      v = *velocity;
      }

   velocity->x = 0;
   velocity->y = 0;
   velocity->z = 0;

   }

/*
=================
=
= AdjustVelocity
=
=================
*/

void AdjustVelocity
   (
   vector3 *normal,
   vector3 *pos,
   vector3 *velocity
   )

   {
   vector3 t;

   VECTOR3_ScaleVector( &t, normal, DotProduct( *normal, *velocity ) );
   VECTOR3_VectorSub( velocity, velocity, &t );
   }

/*
=================
=
= HighlightPoly
=
=================
*/

void HighlightPoly
   (
   polygon_t *poly
   )

   {
   int       i;
   vertex_t *v;

   for( i = 0; i < poly->numverts; i++ )
      {
      v = poly->verts[ i ];
      if ( v->proj != NULL )
         {
         DrawBox( v->proj->x >> 16, v->proj->y >> 16, 5, 25 );
         }
      }
   }

/*
=================
=
= HighlightNode
=
=================
*/

void HighlightNode
   (
   node_t *node
   )

   {
   int i;

   for( i = 0; i < node->numpolys; i++ )
      {
      HighlightPoly( node->polys[ i ] );
      }
   }

/*
=================
=
= HighlightBlock
=
=================
*/

void HighlightBlock
   (
   block_t *block
   )

   {
   int i;

   for( i = 0; i < block->numwalls; i++ )
      {
      if ( block->walls[ i ] != -1 )
         {
         HighlightNode( &_BSPTNode[ block->walls[ i ] ] );
         }
      }
   }

/*
=================
=
= InitBlockerList
=
=================
*/

void InitBlockerList
   (
   void
   )

   {
   BlockerList = ( blocker_t * )SafeMalloc( sizeof( blocker_t ) );
   BlockerList->next = BlockerList->prev = BlockerList;
   }

/*
=================
=
= InitActorList
=
=================
*/

void InitActorList
   (
   void
   )

   {
   vector3 org;

   ActorList = ( actor_t * )SafeMalloc( sizeof( actor_t ) );
   ActorList->next = ActorList->prev = ActorList;

   org.x = -16000; org.y = 1500; org.z = 0;
   InstantiateBlockActor( &org, &_IVEC, &_JVEC, &_KVEC );

   org.x = -71615; org.y = 9165; org.z = -15350;
   InstantiateBlockActor( &org, &_IVEC, &_JVEC, &_KVEC );

   org.x = -3441; org.y = 17341; org.z = -37957;
   InstantiateBlockActor( &org, &_IVEC, &_JVEC, &_KVEC );
   }

/*
=================
=
= NewBlocker
=
=================
*/

blocker_t *NewBlocker
   (
   float dist,
   node_t *node
   )

   {
   blocker_t *b;

   b = newblocker++;
   b->dist = dist;
   b->node = node;
   return( b );
   }

/*
=================
=
= CollisionListEmpty
=
=================
*/

boolean CollisionListEmpty
   (
   void
   )

   {
   return( _collisiondptr == CollisionNode );
   }

/*
=================
=
= ResetCollisionList
=
=================
*/

void ResetCollisionList
   (
   void
   )

   {
   _collisiondptr = CollisionNode;
   BlockerList->next = BlockerList->prev = BlockerList;
   newblocker = EmptyBlocker;
   }

/*
=================
=
= InstantiateBlockActor
=
=================
*/

void InstantiateBlockActor
   (
   vector3 *origin,
   vector3 *xaxis,
   vector3 *yaxis,
   vector3 *zaxis
   )

   {
   int        count;
   float      d;
   vector3    size;
   vertex_t  *v;
   vector3    z;
   int        i;
   actor_t   *actor;
   float      s;
   polygon_t *p;
   actor_t   *a;
   vector3    x;
   vector3    org;
   float      maxdist;
   float      sp;
   float      cp;
   double     t;
   float      c;

   a = actor = ( actor_t * )SafeMalloc( sizeof( actor_t ) );
   actor->next = ActorList;
   actor->prev = ActorList->prev;
   ActorList->prev->next = actor;
   ActorList->prev = actor;
   actor->origin = *origin;
   actor->xaxis = *xaxis;
   actor->yaxis = *yaxis;
   actor->zaxis = *zaxis;
   actor->numverts = 112;
   actor->numpolys = 84;
   count = actor->numverts * sizeof( vertex_t );
   actor->verts = ( vertex_t * )SafeMalloc( count );
   actor->polys = ( polygon_t * )SafeMalloc( actor->numpolys * sizeof( polygon_t ) );
   v = actor->verts;
   p = actor->polys;

   org.x = -500; org.y = -1000; org.z = 0;
   size.x = 1000; size.y = 2000; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = -300; org.y = 1200; org.z = 0;
   size.x = 600; size.y = 600; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = -1100; org.y = 100; org.z = 0;
   size.x = 400; size.y = 1000; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = 700; org.y = 100; org.z = 0;
   size.x = 400; size.y = 1000; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = -1100; org.y = -1000; org.z = 0;
   size.x = 400; size.y = 900; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = 700; org.y = -1000; org.z = 0;
   size.x = 400; size.y = 1000; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = -1100; org.y = -1400; org.z = 0;
   size.x = 400; size.y = 300; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = 700; org.y = -1400; org.z = 0;
   size.x = 400; size.y = 300; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = -600; org.y = -2500; org.z = 0;
   size.x = 500; size.y = 1400; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = 100; org.y = -2500; org.z = 0;
   size.x = 500; size.y = 1400; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = -600; org.y = -3800; org.z = 0;
   size.x = 500; size.y = 1200; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = 100; org.y = -3800; org.z = 0;
   size.x = 500; size.y = 1200; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = -800; org.y = -4200; org.z = 0;
   size.x = 700; size.y = 300; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   org.x = 100; org.y = -4200; org.z = 0;
   size.x = 700; size.y = 300; size.z = 700;
   AddBlock( &v, &p, &org, &size );

   p = actor->polys;
   for( i = 0; i < a->numpolys; i++, p++ )
      {
      p->vnormal.x = p->normal.x * a->xaxis.x + p->normal.y * a->yaxis.x + p->normal.z * a->zaxis.x;
      p->vnormal.y = p->normal.x * a->xaxis.y + p->normal.y * a->yaxis.y + p->normal.z * a->zaxis.y;
      p->vnormal.z = p->normal.x * a->xaxis.z + p->normal.y * a->yaxis.z + p->normal.z * a->zaxis.z;
      }

   v = a->verts;
   maxdist = 0;
   for( i = 0; i < a->numverts; i++, v++ )
      {
      d = v->view.x * v->view.x + v->view.y * v->view.y + v->view.z * v->view.z;
      maxdist = ( d > maxdist ) ? d : maxdist;
      }
   a->radius = sqrt( maxdist );

   x = a->xaxis;
   z = a->zaxis;
   a->yaw = atan2( -z.x, z.z );
   c = cos( a->yaw );
   s = sin( a->yaw );
   a->pitch = atan2( -z.y, -s * z.x + c * z.z );
   cp = cos( a->pitch );
   sp = sin( a->pitch );
   t = -sp * s * x.x + cp * x.y + sp * c * x.z;
   a->roll = atan2( t, c * x.x + s * x.z );
   }

/*
=================
=
= AddBlock
=
=================
*/

void AddBlock
   (
   vertex_t **verts,
   polygon_t **polys,
   vector3 *origin,
   vector3 *size
   )

   {
   vertex_t  *v;
   polygon_t *p;

   v = *verts;
   p = *polys;

   v->world.x = origin->x;
   v->world.y = origin->y;
   v->world.z = origin->z;
   v++;

   v->world.x = origin->x + size->x;
   v->world.y = origin->y;
   v->world.z = origin->z;
   v++;

   v->world.x = origin->x;
   v->world.y = origin->y + size->y;
   v->world.z = origin->z;
   v++;

   v->world.x = origin->x;
   v->world.y = origin->y;
   v->world.z = origin->z + size->z;
   v++;

   v->world.x = origin->x + size->x;
   v->world.y = origin->y + size->y;
   v->world.z = origin->z;
   v++;

   v->world.x = origin->x;
   v->world.y = origin->y + size->y;
   v->world.z = origin->z + size->z;
   v++;

   v->world.x = origin->x + size->x;
   v->world.y = origin->y;
   v->world.z = origin->z + size->z;
   v++;

   v->world.x = origin->x + size->x;
   v->world.y = origin->y + size->y;
   v->world.z = origin->z + size->z;

   DefinePolygon( p, *verts, 0, 1, 6, 3 );
   p++;
   DefinePolygon( p, *verts, 2, 5, 7, 4 );
   p++;
   DefinePolygon( p, *verts, 5, 2, 0, 3 );
   p++;
   DefinePolygon( p, *verts, 4, 7, 6, 1 );
   p++;
   DefinePolygon( p, *verts, 7, 5, 3, 6 );
   p++;
   DefinePolygon( p, *verts, 2, 4, 1, 0 );

   *verts += 8;
   *polys += 6;
   }

/*
=================
=
= DefinePolygon
=
=================
*/

void DefinePolygon
   (
   polygon_t *p,
   vertex_t *verts,
   int a,
   int b,
   int c,
   int d
   )

   {
   static int color = 0;
   vector3    v1;
   vector3    v2;

   memset( p, 0, sizeof( polygon_t ) );
   p->numverts = 4;
   p->color = color;
   color = ( color + 1 ) & 255;
   p->verts = ( vertex_t ** )SafeMalloc( p->numverts * sizeof( vertex_t * ) );
   p->verts[ 0 ] = &verts[ a ];
   p->verts[ 1 ] = &verts[ b ];
   p->verts[ 2 ] = &verts[ c ];
   p->verts[ 3 ] = &verts[ d ];

   v1.x = p->verts[ 1 ]->world.x - p->verts[ 0 ]->world.x;
   v1.y = p->verts[ 1 ]->world.y - p->verts[ 0 ]->world.y;
   v1.z = p->verts[ 1 ]->world.z - p->verts[ 0 ]->world.z;

   v2.x = p->verts[ 2 ]->world.x - p->verts[ 1 ]->world.x;
   v2.y = p->verts[ 2 ]->world.y - p->verts[ 1 ]->world.y;
   v2.z = p->verts[ 2 ]->world.z - p->verts[ 1 ]->world.z;

   p->point.x = p->verts[ 0 ]->world.x;
   p->point.y = p->verts[ 0 ]->world.y;
   p->point.z = p->verts[ 0 ]->world.z;

   VECTOR3_CrossProduct( &p->normal, &v1, &v2 );
   VECTOR3_NormalizeVector( &p->normal );
   p->d = -( p->normal.x * p->verts[ 0 ]->world.x ) - p->normal.y * p->verts[ 0 ]->world.y -

      p->normal.z * p->verts[ 0 ]->world.z;

   VECTOR3_ScaleVector( &p->uvec, &v1, _texture_unit_length / VECTOR3_VectorLength( &v1 ) );
   VECTOR3_CrossProduct( &p->vvec, &p->normal, &p->uvec );
   }
