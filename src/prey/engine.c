#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#include "engine.h"

// globals
int         _cellvis = 0;
int         _volume_render = 0;
int         _mipmap = 0;
int         _texrot = 0;
int         _textrans = 0;
int         _ftob = 0;
int         _shading = 0;
int         Xdim = 320;
int         Ydim = 200;
int         Xmax = 320;
int         Ymax = 200;
float       fcenterx = 160.0;
float       fcentery = 100.0;
vector3     ZERO_VECTOR = { 0, 0, 0 };
static edge_t EmptyEdge[ 32 ];
short       _left[ 200 ];
short       _right[ 200 ];
static int  Muls[ 2048 ];
int         ylookup[ 200 ];
pcvert_t    EmptyTreeVertex[ MAXPCVERTS ];
short       zbuffer[ 64000 ];
short       oldzbuffer[ 64000 ];
edge_t     *_leftedgelist;
static edge_t *_newedge;
edge_t     *_rightedgelist;
static byte *skytexture;
static vector3 rowinc;
static miptex_t *miptexture;
static vector3 colinc;
float       _mint;
int         _numedges;
void      (*_span_function)( int x1, int y1, int x2, int y2 );
polygon_t  *_blocker;
viewer_t   *_viewer;
static int  _mulindex;
int         Green;
int         _zbias;
int         White;
int         Red;
polygon_t  *_currpoly;
int         Blue;
pcvert_t   *_currentlbrep;
pcvert_t   *_newpcvertptr;
int         _mulcount;
FILE       *outp;
byte       *display_buffer;
short       _minscanline;
short       _maxscanline;
byte        currcolor;
drawmode_t  currdrawmode;

/*
===================
=
= ENGINE_Init
=
===================
*/


















































void ENGINE_Init( level_t *level )
   {
   int  i;




   byte color = 10;
   polygon_t *p;

   SURFACE_Startup();
   Red   = CMAP_BestColor( 1.0, 0.0, 0.0, Palette, 0, 255 );
   Green = CMAP_BestColor( 0.3, 0.8, 0.0, Palette, 0, 255 );
   Blue  = CMAP_BestColor( 0.0, 0.0, 1.0, Palette, 0, 255 );
   White = CMAP_BestColor( 1.0, 1.0, 1.0, Palette, 0, 255 );



   outp = fopen( "clip.dat", "wt" );


   InitScanConversion();

   for ( i = 0; i < level->numpolys; i++ )
      {
      p = &level->polys[ i ];


      p->color = color & 0x80;
      color++;
      }

   for ( i = 0; i < 200; i++ )
      {
      ylookup[ i ] = i * 320;
      }
   }

/*
===================
=
= ENGINE_Shutdown
=
===================
*/


void ENGINE_Shutdown( void )
   {
   int i;

   SURFACE_Shutdown();







   FreeSpanBuffer();

   fclose( outp );



   for ( i = 0; i < 2048; i++ )
      {





      }


   }

/*
===================
=
= InitScanConversion
=
===================
*/



void InitScanConversion( void )
   {
   memset( _left, 0, sizeof( _left ) );
   memset( _right, 0, sizeof( _right ) );
   InitSpanBuffer();
   InitEdgeLists();
   _currentlbrep = ( pcvert_t * )SafeMalloc( sizeof( pcvert_t ) ); _currentlbrep->next = _currentlbrep->prev = _currentlbrep;
   }

/*
===================
=
= ENGINE_DrawScene
=
===================
*/



void ENGINE_DrawScene( byte *buffer, level_t *level, viewer_t *viewer )
   {







   display_buffer = buffer;


   if ( currdrawmode != dm_texture )


      VID_ClearViewBuffer( 0 );










   if ( !float_precision )
      PRECISION_Low();

   VECTOR3_ScaleVector( &viewer->up, &viewer->up, _aspect_ratio );
   TransformVertices( level, viewer );
   VECTOR3_ScaleVector( &viewer->up, &viewer->up, _inv_aspect_ratio );

   _newpcvertptr = EmptyTreeVertex;
   _currincell = ViewerIncell( viewer, level );
   _zbias = ( _zbias + 1 ) & 3;
   if ( _currincell != -1 )
      {

      DecompressCell( level, _currincell );
      ResetSpanBuffer();

      if ( _ftob == 1 )
         {

         ResetSpanBuffer();
         RenderBSPTreeFrontToBack( level->nodes, viewer );
         }
      else
         {
         RenderBSPTreeBackToFront( level->nodes, viewer );
         }
      if ( _volume_render )

         RenderIncell( &level->cells[ _currincell ], viewer );


      if ( currdrawmode )
         RenderSky( viewer );
      }




   CheckTransformAngles( viewer );
   Muls[ _mulindex ] = _mulcount;
   _mulindex = ( _mulindex + 1 ) & 2047;
   _mulcount = 0;

   PRECISION_High();

   }

/*
===================
=
= RenderSky
=
===================
*/









void RenderSky( viewer_t *viewer )
   {
   int y;

   miptexture = WAD_CacheLumpName( "prey22", mainzone, 1 );
   rowinc.x = viewer->right.x * 64;
   rowinc.y = viewer->right.y * 64; rowinc.z = viewer->right.z * 64;
   colinc.x = viewer->up.x * 64; colinc.y = viewer->up.y * 64; colinc.z = viewer->up.z * 64;
   skytexture = ( byte * )miptexture + miptexture->offset;

   _span_function = SkyTextureSpan;
   _viewer = viewer;
   currcolor = Red;
   for ( y = 0; y < 199; y++ )
      AddSpan( 0, y << 16, 319 << 16, y << 16 );



   }

/*
===================
=
= BlockTextureSky
=
===================
*/

void BlockTextureSky( viewer_t *viewer )
   {
   register long     vr;
   int               v1;
   int               ul;
   int               dv;
   register int      u;
   register int      vl;
   int               v4;
   int               u4;
   int               col;
   long              v3;
   int               x;
   register int      dvr;
   vector3           bottomright;
   int               du;
   register int      dur;
   register int      dvl;
   vector3           topleft;
   vector3           left;
   vector3           screen;
   vector3           right;
   long              bx;
   int               end;
   int               u2;
   int               u3;
   float             scale;
   vector3           topright;
   int               v2;
   int               ur;
   int               v;
   int               by;
   int               u1;
   long              dul;
   byte             *dest;
   int               row;
   vector3           bottomleft;

   screen.x = -160;
   screen.y = -100;
   screen.z = viewer->viewdist;
   topleft.x = viewer->invmatrix[ 0 ].x * screen.x + viewer->invmatrix[ 0 ].y * screen.y + viewer->invmatrix[ 0 ].z * screen.z;
   topleft.y = viewer->invmatrix[ 1 ].x * screen.x + viewer->invmatrix[ 1 ].y * screen.y + viewer->invmatrix[ 1 ].z * screen.z;
   topleft.z = viewer->invmatrix[ 2 ].x * screen.x + viewer->invmatrix[ 2 ].y * screen.y + viewer->invmatrix[ 2 ].z * screen.z;
   VECTOR3_VectorAdd( &topright, &topleft, &rowinc );
   VECTOR3_VectorAdd( &bottomleft, &topleft, &colinc );
   VECTOR3_VectorAdd( &bottomright, &bottomleft, &rowinc );
   scale = 26214400.0 / sqrt( topleft.x * topleft.x + topleft.y * topleft.y + topleft.z * topleft.z );
   u1 = scale * topleft.x;
   v1 = scale * topleft.z;
   scale = 26214400.0 / sqrt( topright.x * topright.x + topright.y * topright.y + topright.z * topright.z );
   u2 = scale * topright.x;
   v2 = scale * topright.z;
   scale = 26214400.0 / sqrt( bottomleft.x * bottomleft.x + bottomleft.y * bottomleft.y + bottomleft.z * bottomleft.z );
   u3 = scale * bottomleft.x;
   v3 = scale * bottomleft.z;
   scale = 26214400.0 / sqrt( bottomright.x * bottomright.x + bottomright.y * bottomright.y + bottomright.z * bottomright.z );
   u4 = scale * bottomright.x;
   v4 = scale * bottomright.z;
   left = bottomleft;
   right = bottomright;
   printf( "\n u1 %ld v1 %ld u2 %ld v2 %ld", u1 >> 16, v1 >> 16, u2 >> 16, v2 >> 16 );
   printf( "\n u3 %ld v3 %ld u4 %ld v4 %ld", u3 >> 16, v3 >> 16, u4 >> 16, v4 >> 16 );
   by = 0;
   dul = ( u3 - u1 ) >> 6;
   dvl = ( v3 - v1 ) >> 6;
   bottomleft = left;
   dur = ( u4 - u2 ) >> 6;
   bottomright = right;
   dvr = ( v4 - v2 ) >> 6;
   // guess: single-pass block loops; col and the row limit only fold to constants after
   // the loop optimiser has run, so both stay in memory
   for ( ; by < 1; by++ )
      {
      bx = 0;
      do
         {
         vl = v1;
         col = bx << 6;
         end = col + 64;
         ul = u1;
         row = 0;
         ur = u2;
         vr = v2;
         bx++;
         for ( ; row != end; )
            {
            du = ( ur - ul ) >> 6;
            dv = ( vr - vl ) >> 6;
            u = ul;
            v = vl;
            dest = display_buffer + ylookup[ row ] + col;
            for ( x = 0; x < 64; x++ )
               {
               *dest = skytexture[ ( ( v >> 16 ) << 6 ) + ( ( u >> 16 ) & 63 ) & 4095 ];
               u += du;
               dest++;
               v += dv;
               }
            vl += dvl;
            ul += dul;
            vr += dvr;
            ++row;
            ur += dur;
            }
         VECTOR3_VectorAdd( &topright, &topright, &rowinc );
         VECTOR3_VectorAdd( &bottomright, &bottomright, &rowinc );
         }
      while ( bx < 1 );
      VECTOR3_VectorAdd( &left, &left, &colinc );
      VECTOR3_VectorAdd( &right, &right, &colinc );
      }
   }

/*
===================
=
= GetSkyUV
=
===================
*/









void GetSkyUV( float x, float y, float z, int *u, int *v )
   {
   float scale;

   scale = 26214400.0 / sqrt( x * x + y * y + z * z );
   *u = scale * x;
   *v = scale * z;
   }
/*
===================
= SkyTextureSpan
===================
*/
void SkyTextureSpan( int x1, int y1, int x2, int y2 )
   {
   vector3  ray;
   int      x;
   long     xend;
   vector3  screen;
   float    incx;
   float    incy;
   int      u;
   float    posz;
   float    nextz;
   float    posx, nexty;
   float    nextx;
   float    posy;
   byte     texel;
   int      xblock;
   float    incz;
   int      j;
   int      y;
   int      v2;
   int      i;
   int      v;
   int      u2;
   int      nextu;
   int      dv;
   int      du;
   int      nextv;
   int      ustep;
   byte    *dest;
   int      vstep;
   x = x1 >> 16;
   xend = x2 >> 16;
   y = y1 >> 16;
   xblock = x & ~63;
   screen.x = xblock - 160;
   screen.y = y - 100;
   screen.z = _viewer->viewdist;
   ray.x = _viewer->invmatrix[ 0 ].x * screen.x + _viewer->invmatrix[ 0 ].y * screen.y + _viewer->invmatrix[ 0 ].z * screen.z;
   ray.y = _viewer->invmatrix[ 1 ].x * screen.x + _viewer->invmatrix[ 1 ].y * screen.y + _viewer->invmatrix[ 1 ].z * screen.z;
   ray.z = _viewer->invmatrix[ 2 ].z * screen.z + ( _viewer->invmatrix[ 2 ].x * screen.x + _viewer->invmatrix[ 2 ].y * screen.y );
   nextx = ray.x;
   incx = rowinc.x;
   incy = rowinc.y;
   incz = rowinc.z;
   nexty = fabs( ray.y ) + 130.0;
   nextz = ray.z;
   GetSkyUV( nextx, nexty, nextz, &u, &v );
   nextz += incz;
   nexty += incy;
   nextx += incx;
   GetSkyUV( nextx, nexty, nextz, &u2, &v2 );
   du = ( u2 - u ) >> 6;
   dv = ( v2 - v ) >> 6;
   u += FixedMul( ( x - xblock ) << 16, du );
   v += FixedMul( ( x - xblock ) << 16, dv );
   dest = display_buffer + ylookup[ y ] + x;
   if ( xend < xblock + 64 )
      i = x;
   else
      {
      i = x;
      while ( i < xblock + 64 )
         {
         *dest++ = texel = skytexture[ ( ( v >> 16 ) << 6 ) + ( ( u >> 16 ) & 63 ) & 4095 ];   // guess: texel temp
         u += du;
         v += dv;
         i++;
         }
      u = u2;
      v = v2;
      goto test;   // guess: the loop test is reached by a jump, so the source had one there
      do
         {
         nextx = posx;
         nexty = posy;
         nextz = posz;
         GetSkyUV( posx, posy, posz, &nextu, &nextv );
         ustep = ( nextu - u ) >> 6;
         vstep = ( nextv - v ) >> 6;
         for ( j = 0; j < 64; j++, dest++ )
            {
            *dest = texel = skytexture[ ( ( v >> 16 ) << 6 ) + ( ( u >> 16 ) & 63 ) & 4095 ];
            u += ustep;
            v += vstep;
            }
         u = nextu;
         v = nextv;
         i += 64;
test:
         posx = nextx + incx;
         posy = nexty + incy;
         posz = nextz + incz;
         }
      while ( xend - i >= 64 );
      GetSkyUV( posx, posy, posz, &u2, &v2 );
      du = ( u2 - u ) >> 6;
      dv = ( v2 - v ) >> 6;
      }
   for ( ; i <= xend; i++ )
      {
      *dest++ = texel = skytexture[ ( ( v >> 16 ) << 6 ) + ( ( u >> 16 ) & 63 ) & 4095 ];
      u += du;
      v += dv;
      }
   }
/*
===================
= CheckTransformAngles
===================
*/
void CheckTransformAngles( viewer_t *viewer ) { vector3          *right; float             sr, sy; vector3          *forward; float             nsy; /* guess: copy of sy, only read negated */ float             pitch; float             roll; float             b; float             sp; float             cp; float             a; float             cr; vector3           t2; vector3           m2; float             yaw; vector3           m1; vector3           t0; vector3           m0; vector3           t1; float             cy;
   right = &viewer->right;
   forward = &viewer->forward;
   yaw = atan2( -forward->x, forward->z );
   cy = cos( yaw );
   sy = sin( yaw );
   pitch = atan2( -forward->y, cy * forward->z + -sy * forward->x );
   cp = cos( pitch );
   sp = sin( pitch );
   a = sy * -sp * right->x + cp * right->y + sp * cy * right->z;
   b = cy * right->x + sy * right->z;
   roll = atan2( a, b );

   cr = cos( -roll );
   sr = sin( -roll );

   cp = cos( -pitch );
   sp = sin( -pitch );

   cy = cos( -yaw );
   sy = sin( -yaw ); m0.x = sy * sp * sr + cy * cr; m0.y = cy * sr - sy * sp * cr; nsy = sy;


   m1.x = sr * -cp;


   m0.z = sy * cp; m2.x = cy * sp * sr + -nsy * cr; m1.y = cp * cr; m2.y = -sy * sr - cy * sp * cr;
   m1.z = sp; m2.z = cy * cp; t0.x = m0.x * _IVEC.x + m0.y * _IVEC.y + m0.z * _IVEC.z; t0.y = m1.x * _IVEC.x + m1.y * _IVEC.y + m1.z * _IVEC.z;
   t0.z = m2.x * _IVEC.x + m2.y * _IVEC.y + m2.z * _IVEC.z;

   t1.x = m0.x * _JVEC.x + m0.y * _JVEC.y + m0.z * _JVEC.z;
   t1.y = m1.x * _JVEC.x + m1.y * _JVEC.y + m1.z * _JVEC.z;
   t1.z = m2.x * _JVEC.x + m2.y * _JVEC.y + m2.z * _JVEC.z;

   t2.x = m0.x * _KVEC.x + m0.y * _KVEC.y + m0.z * _KVEC.z;
   t2.y = m1.x * _KVEC.x + m1.y * _KVEC.y + m1.z * _KVEC.z;
   t2.z = m2.x * _KVEC.x + m2.y * _KVEC.y + m2.z * _KVEC.z;

   if ( fabs( viewer->right.x - t0.x ) >= 0.001 || fabs( viewer->right.y - t0.y ) >= 0.001 || fabs( viewer->right.z - t0.z ) >= 0.001 || fabs( viewer->up.x - t1.x ) >= 0.001 || fabs( viewer->up.y - t1.y ) >= 0.001 || fabs( viewer->up.z - t1.z ) >= 0.001 || fabs( viewer->forward.x - t2.x ) >= 0.001 || fabs( viewer->forward.y - t2.y ) >= 0.001 || fabs( viewer->forward.z - t2.z ) >= 0.001 )
      {


      printf( "\n goddamnit!" );
      fflush( stdout );
      }
   }
/*
===================
= TransformComponentArray
===================
*/
void TransformComponentArray( component_t *comp, int num, float a, float b, float c, float origin ) { int   i; float d;


   for ( i = 0; i < num; i++ ) {

      d = comp->value - origin;
      comp->v.x = a * d;
      comp->v.y = b * d;
      comp->v.z = c * d;
      comp++; }
   }
/*
===================
= TransformVertices
===================
*/
void TransformVertices( level_t *level, viewer_t *viewer ) { float        xx, xy; float        yx; float        zx; float        yy; float        zy, zz, x; float        xz; component_t **comp2; /* guess: the vertref's component list, read through two names */ component_t **comp; float        y; float        z, yz; int          i; vertex_t    *vert; component_t *cz; component_t *cy; component_t *cx; vertref_t   *ref;







   xx = viewer->right.x;
   xy = viewer->right.y;
   xz = viewer->right.z;

   yx = viewer->up.x;
   yy = viewer->up.y;
   yz = viewer->up.z;

   zx = viewer->forward.x;
   zy = viewer->forward.y;
   zz = viewer->forward.z;

   TransformComponentArray( level->comps[ 0 ], level->numcomps[ 0 ], xx, yx, zx, viewer->origin.x );
   TransformComponentArray( level->comps[ 1 ], level->numcomps[ 1 ], xy, yy, zy, viewer->origin.y );
   TransformComponentArray( level->comps[ 2 ], level->numcomps[ 2 ], xz, yz, zz, viewer->origin.z );

   vert = level->verts;
   ref = level->vertrefs;
   for ( i = 0; i < level->numverts; ) { comp = comp2 = ref->comp;


      cy = comp2[ 1 ];
      cz = ref->comp[ 2 ]; cx = comp[ 0 ];

      x = cx->v.x + cy->v.x + cz->v.x;
      y = cx->v.y + cy->v.y + cz->v.y;
      z = cx->v.z + cy->v.z + cz->v.z;

      vert->pcvert = NULL;

      vert->xformed.x = x;



      ref++; i++; vert->xformed.y = y; vert->xformed.z = z; vert++; }
   }
/*
===================
= MouseFunction
===================
*/
void MouseFunction( viewer_t *viewer, node_t *root ) { vector3    start; vector3    screen; vector3    ray; int y; int buttons; int x; float fx; int i; vertex_t *vert; float fy;




   MOUSE_GetPosition( &x, &y );

   buttons = MOUSE_GetButtons();
   fx = x - 160;
   fy = y - 100;
   screen.x = fx; screen.y = fy; screen.z = viewer->viewdist;
   ray.x = viewer->invmatrix[ 0 ].x * screen.x + viewer->invmatrix[ 0 ].y * screen.y + viewer->invmatrix[ 0 ].z * screen.z; ray.y = viewer->invmatrix[ 1 ].x * screen.x + viewer->invmatrix[ 1 ].y * screen.y + viewer->invmatrix[ 1 ].z * screen.z; ray.z = viewer->invmatrix[ 2 ].x * screen.x + viewer->invmatrix[ 2 ].y * screen.y + viewer->invmatrix[ 2 ].z * screen.z;
   VECTOR3_NormalizeVector( &screen );
   start.x = viewer->origin.x; start.y = viewer->origin.y; start.z = viewer->origin.z;
   if ( buttons & 1 ) {

      CLI_printf( " rayx %f rayy %f rayz %f\n", ray.x, ray.y, ray.z );
      CLI_printf( "x %ld y %ld\n", x, y );
      }

   _blocker = NULL;
   _mint = 1e20;
   PolygonRayHit( root, &start, &ray );
   if ( _blocker )
      {
      for ( i = 0; i < _blocker->numverts; i++ )
         {
         vert = _blocker->verts[ i ];
         if ( vert->pcvert )
            DrawBox( vert->pcvert->x, vert->pcvert->y, 5, 25 );
         }
      }
   }
/*
===================
= PolygonRayHit
===================
*/
void PolygonRayHit( node_t *node, vector3 *start, vector3 *dir ) {
   vector3 hit;
   vector3 normal;
   float   num;
   float   denom; float   t;
   if ( node == NULL )
      return;


   normal.x = node->normal.x; normal.y = node->normal.y; normal.z = node->normal.z;
   num = normal.x * start->x + normal.y * start->y + normal.z * start->z + node->dist;
   denom = normal.x * dir->x + normal.y * dir->y + normal.z * dir->z;
   t = -num / denom;
   hit.x = t * dir->x + start->x;
   hit.y = t * dir->y + start->y;
   hit.z = t * dir->z + start->z;

   if ( num > 0 )
      {
      PolygonRayHit( node->front, start, dir );

      if ( ( t > 0 ) && ( t < _mint ) ) {
         polygon_t *p;
         p = NodeBlockingPoly( node->frontpolys, node->numfrontpolys, &hit, &normal ); if ( p )
            {
            _mint = t;
            _blocker = p;
            }
         }

      PolygonRayHit( node->back, start, dir );
      }
   else
      {
      PolygonRayHit( node->back, start, dir );

      if ( ( t > 0 ) && ( t < _mint ) ) {
         polygon_t *p;
         VECTOR3_ScaleVector( &normal, &normal, -1 );
         p = NodeBlockingPoly( node->backpolys, node->numbackpolys, &hit, &normal ); if ( p )
            {
            _mint = t;
            _blocker = p;
            }
         }

      PolygonRayHit( node->front, start, dir );
      }
   }
/*
===================
= NodeBlockingPoly
===================
*/
polygon_t *NodeBlockingPoly( polygon_t **polys, int numpolys, vector3 *point, vector3 *normal ) {
   vector3 edge;
   vertex_t *prev;
   int j;
   vector3 perp; int inside; vertex_t *v; int i; vector3 d; polygon_t *p;
   for ( i = 0; i < numpolys; i++ )
      {
      p = polys[ i ];

      inside = 1; prev = p->verts[ p->numverts - 1 ];
      for ( j = 0; j < p->numverts; j++ )
         {
         v = p->verts[ j ];
         edge.x = v->xformed.x - prev->xformed.x;
         edge.y = v->xformed.y - prev->xformed.y; edge.z = v->xformed.z - prev->xformed.z; VECTOR3_CrossProduct( &perp, normal, &edge );
         VECTOR3_NormalizeVector( &perp );
         d.x = point->x - prev->xformed.x; d.y = point->y - prev->xformed.y;
         d.z = point->z - prev->xformed.z; if ( d.x * perp.x + d.y * perp.y + d.z * perp.z < 0 )
            {
            inside = 0;
            break;
            }
         prev = v; }
      if ( inside )
         return( p );
      }

   return( NULL );
   }

/*
===================
=
= PerspectiveProject
=
===================
*/


void PerspectiveProject( vertex_t *v, viewer_t *viewer ) {
   float invz;
   pcvert_t *cur;
   pcvert_t *pc; pcvert_t *next;
   if ( v->pcvert == NULL )
      {

      pc = _newpcvertptr; v->pcvert = pc;
      invz = viewer->projscale / v->xformed.z; cur = v->pcvert;
      pc->invz = invz;


      _newpcvertptr = next = cur + 1;
      FloatToFixed( &v->pcvert->x, v->xformed.x * invz + 160 * 65536 ); FloatToFixed( &v->pcvert->y, v->xformed.y * invz * _inv_aspect_ratio + 100 * 65536 ); }
   }

/*
===================
=
= NewPostclipVertex
=
===================
*/




pcvert_t *NewPostclipVertex( void )
   {




   if ( _newpcvertptr > &EmptyTreeVertex[ MAXPCVERTS ] )

      Error( "\npcvertptr exceeded bounds!" );


   _newpcvertptr++;
   memset( _newpcvertptr, 0, sizeof( pcvert_t ) );
   return( _newpcvertptr );
   }

/*
===================
=
= Wireframe
=
===================
*/

void Wireframe( pcvert_t *brep, byte color )
   {
   pcvert_t *v, *prev;







   prev = brep->prev;
   for ( v = brep->next; v != brep; v = v->next )
      {
      IncrementalLine( prev->x, prev->y, v->x, v->y, color );
      prev = v; }
   }
/*
===================
= BuildEdge
===================
*/
void BuildEdge( int count, short *dest, int x, int dx )
   {


   for ( ; count > 0; count-- ) { *dest++ = x >> 16; x += dx; }
   }

/*
===================
=
= InitEdgeLists
=
===================
*/


















































void InitEdgeLists( void ) {
   _leftedgelist = ( edge_t * )SafeMalloc( sizeof( edge_t ) );
   _leftedgelist->next = _leftedgelist->prev = _leftedgelist;
   _rightedgelist = ( edge_t * )SafeMalloc( sizeof( edge_t ) ); _rightedgelist->next = _rightedgelist->prev = _rightedgelist;
   }
/*
===================
= BuildEdgeTable
===================
*/
void BuildEdgeTable( pcvert_t *brep ) {
   int y1; int dy; pcvert_t *v; int y2; int dx; edge_t *list; int slope; pcvert_t *prev;
   _numedges = 0;


   _maxscanline = -32768;
   _leftedgelist->next = _leftedgelist->prev = _leftedgelist; _newedge = EmptyEdge;
   _rightedgelist->next = _rightedgelist->prev = _rightedgelist;
   _leftedgelist->y = -1;
   _rightedgelist->y = -1;

   prev = brep->prev;
   for ( v = brep->next; v != brep; v = v->next )
      {
      dx = v->x - prev->x;
      dy = v->y - prev->y;
      y1 = prev->y >> 16;
      y2 = v->y >> 16;
      if ( y1 != y2 )
         {

         slope = FixedDiv( dx, dy );
         if ( v->y > prev->y )
            {
            _newedge->x = prev->x;
            _newedge->y = prev->y;
            _newedge->dxdy = slope;
            list = _leftedgelist->next;
            while ( ( list != _leftedgelist ) && ( _newedge->y > list->y ) ) list = list->next; _newedge->next = list; _newedge->prev = list->prev; list->prev->next = _newedge; list->prev = _newedge;
            _maxscanline = max( _maxscanline, y2 );
            }

         else
            {
            _newedge->x = v->x;
            _newedge->y = v->y;
            _newedge->dxdy = slope;
            list = _rightedgelist->next;
            while ( ( list != _rightedgelist ) && ( _newedge->y > list->y ) ) list = list->next; _newedge->next = list; _newedge->prev = list->prev; list->prev->next = _newedge; list->prev = _newedge;
            _maxscanline = max( _maxscanline, y1 );

            }
         _newedge++; _numedges++; }
      prev = v; }
   }
/*
===================
= SolidFill
===================
*/
void SolidFill( pcvert_t *brep ) {
   edge_t *left, *right;
   int     y;
   void  (*span)( int x1, int y1, int x2, int y2 );
   BuildEdgeTable( brep );
   if ( _numedges < 2 )
      return;

   span = _ftob ? AddSpan : SolidFillSpan;
   left = _leftedgelist->next;
   right = _rightedgelist->next;

   for ( y = left->y >> 16; y < _maxscanline; y++ )
      {
      span( left->x, left->y, right->x, right->y );
      if ( ( left->y >> 16 ) == ( left->next->y >> 16 ) - 1 )
         left = left->next;
      else
         {
         left->x += left->dxdy;
         left->y += 0x10000;
         }

      if ( ( right->y >> 16 ) == ( right->next->y >> 16 ) - 1 )
         right = right->next;
      else
         {
         right->x += right->dxdy;
         right->y += 0x10000;
         }
      }


   }

/*
===================
=
= SolidFillSpan
=
===================
*/





void SolidFillSpan( int x1, int y1, int x2, int y2 )
   {
   byte *dest;
   byte *end;
   dest = &display_buffer[ ylookup[ y1 >> 16 ] + ( x1 >> 16 ) ];

   end = dest + ( ( x2 >> 16 ) - ( x1 >> 16 ) ); while ( dest <= end )
      *dest++ = currcolor;
   }

/*
===================
=
= ZBufferFill
=
===================
*/
























void ZBufferFill( pcvert_t *brep, polygon_t *poly, viewer_t *viewer ) {
   short *left;
   int ofs;
   short x2;
   short *zp;
   short y;
   int z;
   byte *end;
   int dz;
   short *right;
   float dzdx;
   float k;
   byte *dest;
   vector3 n; float z0; float dzdy; vertex_t *v; short x1;
   n.x = viewer->right.x * poly->normal.x + viewer->right.y * poly->normal.y + viewer->right.z * poly->normal.z; n.y = viewer->up.x * poly->normal.x + viewer->up.y * poly->normal.y + viewer->up.z * poly->normal.z; n.z = viewer->forward.x * poly->normal.x + viewer->forward.y * poly->normal.y + viewer->forward.z * poly->normal.z;
   v = poly->verts[ 0 ];
   k = ( 1 << 24 ) / ( v->xformed.x * n.x + v->xformed.y * _inv_aspect_ratio * n.y + v->xformed.z * n.z );
   dzdx = n.x * k;

   dzdy = n.y * k; dz = dzdx;
   z0 = n.z * k * viewer->viewdist;

   BuildEdgeTable( brep );
   if ( _numedges < 2 )
      return;

   left = &_left[ _minscanline ];
   right = &_right[ _minscanline ];

   for ( y = _minscanline; y < _maxscanline; y++ )
      {
      x1 = *left;
      x2 = *right;
      ofs = ylookup[ y ] + x1;
      dest = display_buffer + ofs;
      zp = zbuffer + ofs;
      z = ( x1 - 160 ) * dzdx + ( y - 100 ) * dzdy + z0;
      end = dest + ( x2 - x1 );
      while ( dest <= end )
         {

         if ( ( z >> 9 ) > *zp )
            {
            *zp = z >> 9;
            *dest = currcolor;
            }
         z += dz; dest++; zp++; } left++;
      right++; }
   }

/*
===================
=
= TexturePolygon
=
===================
*/















void TexturePolygon( pcvert_t *brep, polygon_t *poly, viewer_t *viewer )
   {
   edge_t *left, *right;
   int     y;
   void  (*span)( int x1, int y1, int x2, int y2 );

   BuildEdgeTable( brep );
   if ( _numedges < 2 )
      return;

   TexturePrep( poly, viewer );
   span = _ftob ? AddSpan : TextureSpan;
   left = _leftedgelist->next;
   right = _rightedgelist->next;

   for ( y = left->y >> 16; y < _maxscanline; y++ )
      {
      span( left->x, left->y, right->x, right->y );
      if ( ( left->y >> 16 ) == ( left->next->y >> 16 ) - 1 )
         left = left->next;
      else
         {
         left->x += left->dxdy;
         left->y += 0x10000;
         }

      if ( ( right->y >> 16 ) == ( right->next->y >> 16 ) - 1 )
         right = right->next;
      else
         {
         right->x += right->dxdy;
         right->y += 0x10000;
         }
      }
   }

/*
===================
=
= RenderIncell
=
===================
*/





void RenderIncell( cell_t *cell, viewer_t *viewer )
   {
   vector3    d;
   int        i;
   vertex_t  *v;
   polygon_t *p;






   p = cell->polys;
   v = cell->verts;

   VECTOR3_ScaleVector( &viewer->up, &viewer->up, _aspect_ratio );
   for ( i = 0; i < cell->numverts; i++ )
      {
      d.x = v->pos.x - viewer->origin.x; d.y = v->pos.y - viewer->origin.y; d.z = v->pos.z - viewer->origin.z;
      v->pcvert = NULL;
      v->xformed.x = viewer->right.x * d.x + viewer->right.y * d.y + viewer->right.z * d.z;
      v->xformed.y = viewer->up.x * d.x + viewer->up.y * d.y + viewer->up.z * d.z;
      v->xformed.z = viewer->forward.x * d.x + viewer->forward.y * d.y + viewer->forward.z * d.z;
      v++; }
   VECTOR3_ScaleVector( &viewer->up, &viewer->up, _inv_aspect_ratio );

   for ( i = 0; i < cell->numpolys; i++ )
      {
      Clip( p );
      if ( Numclippedverts > 0 )
         {
         MakeLinkedBrep( Postclipvert, Numclippedverts, viewer );
         Wireframe( _currentlbrep, Blue );
         }
      p++; }
   }

/*
===================
=
= RenderCoplanarPolys
=
===================
*/



void RenderCoplanarPolys( polygon_t **polys, int numpolys, viewer_t *viewer )
   {
   int        i;
   polygon_t *p;

   if ( polys == NULL )
      return;

   for ( i = 0; i < numpolys; i++ )
      {
      p = polys[ i ];

      _currpoly = p; Clip( p );
      if ( Numclippedverts >= 3 )
         {

         if ( !_mipmap )
            {
            MakeLinkedBrep( Postclipvert, Numclippedverts, viewer );
            _miplevel = 0;
            RenderPolygon( p, viewer );
            }
         else
            {
            MipmapSubdivide( p, viewer );
            } }
      }
   }
/*
===================
= RenderPolygon
===================
*/
void RenderPolygon( polygon_t *poly, viewer_t *viewer ) {
   currcolor = poly->color;
   _shademap = poly->shademap;
   switch ( currdrawmode )
      {
      case dm_wireframe:
         Wireframe( _currentlbrep, Red );
         break;
      case dm_solid:

         _span_function = SolidFillSpan;
         SolidFill( _currentlbrep );

         break;
      case dm_texture:

         _span_function = TextureSpan;
         TexturePolygon( _currentlbrep, poly, viewer );
         break;
      }
   }

/*
===================
=
= MakeLinkedBrep
=
===================
*/



void MakeLinkedBrep( vertex_t **verts, int numverts, viewer_t *viewer )
   {
   int       i;
   vertex_t *v;
   pcvert_t *pc;



   _currentlbrep->prev = _currentlbrep->next = _currentlbrep;


   for ( i = 0; i < numverts; i++ )
      {
      v = *verts;
      PerspectiveProject( v, viewer );

      pc = v->pcvert;
      pc->next = _currentlbrep; pc->prev = _currentlbrep->prev;
      _currentlbrep->prev->next = pc; _currentlbrep->prev = pc; verts++; }
   }

/*
===================
=
= RenderBSPTreeBackToFront
=
===================
*/





void RenderBSPTreeBackToFront( node_t *node, viewer_t *viewer )
   {
   float side;
   float facing;





   if ( node == NULL )
      return;



   _mulcount += 3;


   side = SideOfPlane( node, viewer, &facing ); node->side = side;

   if ( side > 0 )
      {
      if ( facing < viewer->clipdist )
         {
         RenderBSPTreeBackToFront( node->back, viewer );
         if ( !_cellvis || ( _currnodevis[ node->num >> 3 ] & ( 1 << ( node->num & 7 ) ) ) )

            RenderCoplanarPolys( node->frontpolys, node->numfrontpolys, viewer );


         }

      RenderBSPTreeBackToFront( node->front, viewer );
      }
   else
      {
      if ( -viewer->clipdist < facing )

         RenderBSPTreeBackToFront( node->front, viewer );









      RenderBSPTreeBackToFront( node->back, viewer );
      }
   }

/*
===================
=
= SideOfPlane
=
===================
*/


float SideOfPlane( node_t *node, viewer_t *viewer, float *facing )
   {
   float side;

   side = node->normal.x * viewer->origin.x + node->normal.y * viewer->origin.y + node->normal.z * viewer->origin.z + node->dist;
   *facing = node->normal.x * viewer->forward.x + node->normal.y * viewer->forward.y + node->normal.z * viewer->forward.z;
   return( side );

   }
/*
===================
= RenderBSPTreeFrontToBack
===================
*/
void RenderBSPTreeFrontToBack( node_t *node, viewer_t *viewer )
   {
   float side;
   float facing;


   if ( node == NULL )
      return;


   _mulcount += 3;


   side = SideOfPlane( node, viewer, &facing ); node->side = side;



   if ( side > 0 )
      {
      RenderBSPTreeFrontToBack( node->front, viewer );

      if ( facing < viewer->clipdist )
         {
         if ( !_cellvis || ( _currnodevis[ node->num >> 3 ] & ( 1 << ( node->num & 7 ) ) ) )

            RenderCoplanarPolys( node->frontpolys, node->numfrontpolys, viewer );


         RenderBSPTreeFrontToBack( node->back, viewer );
         }
      }
   else
      {
      RenderBSPTreeFrontToBack( node->back, viewer );

      if ( -viewer->clipdist < facing )







         RenderBSPTreeFrontToBack( node->front, viewer );
      }

   }

/*
===================
=
= ViewerIncell
=
===================
*/












int ViewerIncell( viewer_t *viewer, level_t *level )
   {
   node_t *node;






   node = level->nodes;
   while ( node )
      {
      if ( node->normal.x * viewer->origin.x + node->normal.y * viewer->origin.y + node->normal.z * viewer->origin.z + node->dist > 0 )
         {
         if ( node->front == NULL )

            return( node->cell );



         node = node->front;
         }

      else
         {
         node = node->back;
         }
      }

   return( -1 );
   }

/*
===================
=
= DecompressCell
=
===================
*/

void DecompressCell( level_t *level, int cell )
   {
   cell_t *c;






   c = &level->cells[ cell ];
   RLE_Decompress( c->incellvis, _currincellvis, _numincellbytes, 255 );
   RLE_Decompress( c->nodevis, _currnodevis, _numnodebytes, 255 );
   }

/*
===================
=
= RLE_Decompress
=
===================
*/

void RLE_Decompress( byte *src, byte *dest, int length, byte escape )
   {
   byte          *end;
   byte           c;
   unsigned short count;
   byte           value;







   end = dest + length;
   do
      {
      c = *src++;

      if ( c != escape )
         {

         *dest++ = c;
         }

      else
         {

         count = *src++;
         value = *src++;
         memset( dest, value, count );
         dest += count;
         }
      }
   while ( dest < end );
   }
/*
===================
=
= DrawBox
===================
*/
void DrawBox( short x, short y, short size, byte color ) {
   byte  *top;
   byte  *bottom;
   byte  *p;
   short  half; short  i;
   half = ( size - 1 ) / 2;

   if ( ( x - half >= 0 ) && ( x + half <= 319 ) && ( y - half >= 0 ) && ( y + half <= 199 ) )
      {



      top = &display_buffer[ ylookup[ y - half ] + x - half ];
      bottom = &display_buffer[ ylookup[ y + half ] + x - half ];
      for ( p = top; p <= bottom; p += 320 )
         *p = color;
      for ( i = 0; i < size; i++ )
         {
         *top++ = color;
         *bottom++ = color;
         }
      for ( p = top; p <= bottom; p += 320 )
         *p = color;
      }
   }

/*
===================
=
= IncrementalLine
=
===================
*/



void IncrementalLine( int x1, int y1, int x2, int y2, int color )
   {
   int slope;
   int x, y;
   int t;
   int i, end;












   if ( abs( y2 - y1 ) > abs( x2 - x1 ) )
      {
      if ( ( y2 >> 16 ) - ( y1 >> 16 ) == 0 )
         return;

      if ( y1 > y2 )
         {
         t = y1; y1 = y2; y2 = t;
         t = x1; x1 = x2; x2 = t;
         }

      slope = FixedDiv( x2 - x1, y2 - y1 );

      x = x1 + FixedMul( ( -y1 ) & 0xFFFF, slope );

      for ( i = y1 >> 16; i < ( y2 >> 16 ); i++ )
         {
         display_buffer[ ylookup[ i ] + ( x >> 16 ) ] = color;
         x += slope;
         }
      x = x2 + FixedMul( ( y2 & 0xFFFF0000 ) - y2, slope );

      display_buffer[ ylookup[ y2 >> 16 ] + ( x >> 16 ) ] = color;
      }

   else
      {
      if ( ( x2 >> 16 ) - ( x1 >> 16 ) == 0 )
         return;



      if ( x1 > x2 )
         {
         t = x1; x1 = x2; x2 = t;
         t = y1; y1 = y2; y2 = t;
         }

      slope = FixedDiv( y2 - y1, x2 - x1 );

      y = y1 + FixedMul( ( -x1 ) & 0xFFFF, slope );

      i = x1 >> 16; x = x2 >> 16;


      for ( ; i < x; i++ ) {
         display_buffer[ ylookup[ y >> 16 ] + i ] = color; y += slope; }
      y = y2 + FixedMul( ( x2 & 0xFFFF0000 ) - x2, slope );

      display_buffer[ ylookup[ y >> 16 ] + x ] = color;
      }
   }

/*
===================
=
= BresenhamLine
=
===================
*/




void BresenhamLine( int x1, int y1, int x2, int y2, byte color )
   {
   int endofs;
   int err;
   int xinc;
   int dx;
   int ofs;
   int dy;
   int x;
   int yinc;



   dx = ( x2 - x1 ) * 2; xinc = 1;
   if ( dx < 0 )
      {

      dx = -dx;
      xinc = -1;
      }
   yinc = 320;
   dy = ( y2 - y1 ) * 2;
   if ( dy < 0 )
      {

      dy = -dy;
      yinc = -320;
      }
   x = x1;
   ofs = ylookup[ y1 ];

   if ( dx > dy )
      {


      err = dy - ( dx >> 1 );
      while ( 1 )
         {

         display_buffer[ ofs + x ] = color;
         if ( x == x2 )
            break;



         if ( err >= 0 )
            {

            err -= dx;
            ofs += yinc;

            }
         err += dy; x += xinc;
         }
      }
   else
      {

      err = dx - ( dy >> 1 );
      endofs = ylookup[ y2 ];
      while ( 1 )
         {

         display_buffer[ ofs + x ] = color;
         if ( ofs == endofs )
            break;



         if ( err >= 0 )
            {

            err -= dy;
            x += xinc;

            }
         err += dx; ofs += yinc;
         }
      }
   }
