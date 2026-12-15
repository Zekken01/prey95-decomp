#include <math.h>
#include <string.h>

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

static vertex_t *Invertarray[ MAXSPLITVERTS ];
static vertex_t *Outvertarray[ MAXSPLITVERTS ];
static vertex_t *Preclipvert[ MAXPOLYVERTS ];
static vertex_t  EmptyVertex[ MAXPOLYVERTS ];
float            _Mipdist[ 6 ];
vertex_t        *Postclipvert[ MAXPOLYVERTS ];
static int       oldinverts;
static int       Numoutverts;
static int       oldoutverts;
static int       Numinverts;
int              cvcount;
static vertex_t *_emptyvertexptr;
int              Numclippedverts;
int              _maxmip;
int              _minmip;

line_t ClipLine[ 4 ] =
   {
      { 0, 0, 319, 0 },
      { 319, 0, 319, 199 },
      { 319, 199, 0, 199 },
      { 0, 199, 0, 0 }
   };

void EncodeVertex( vertex_t *v )
   {
   v->clipcode = ( v->x < v->z ) << 1;

   v->clipcode |= ( v->y < v->z ) << 2;

   v->clipcode |= ( -v->z < v->x ) << 3;

   v->clipcode |= ( -v->z < v->y ) << 0;

   v->clipcode |= ( v->z > MINZ ) << 4;
   }


vertex_t *Intersect( float t, vertex_t *a, vertex_t *b )
   {
   vertex_t *v;

   v = _emptyvertexptr;
   _emptyvertexptr++;
   v->x = ( b->x - a->x ) * t + a->x;
   v->y = ( b->y - a->y ) * t + a->y;
   v->z = ( b->z - a->z ) * t + a->z;
   v->pvertex = NULL;

   return( v );
   }


void PointerSetup( void )
   {
   memcpy( Preclipvert, Postclipvert, Numclippedverts * sizeof( vertex_t * ) );
   }

void ClipAgainstFront( void )
   {
   int i;
   vertex_t *cur;
   vertex_t *last;
   float t;

   PointerSetup();
   cvcount = 0;

   last = Preclipvert[ Numclippedverts - 1 ];
   for ( i = 0; i < Numclippedverts; i++ )
      {
      cur = Preclipvert[ i ];
      if ( cur->z > MINZ )
         {
         if ( last->z <= MINZ )
            {
            t = ( 80.0 - last->z ) / ( cur->z - last->z );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         Postclipvert[ cvcount++ ] = cur;
         }
      else
         {
         if ( last->z > MINZ )
            {
            t = ( 80.0 - last->z ) / ( cur->z - last->z );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         }
      last = cur;
      }
   Numclippedverts = cvcount;
   }


void ClipAgainstTop( void )
   {
   int i;
   vertex_t *cur;
   vertex_t *last;
   float t;

   PointerSetup();
   cvcount = 0;

   last = Preclipvert[ Numclippedverts - 1 ];
   for ( i = 0; i < Numclippedverts; i++ )
      {
      cur = Preclipvert[ i ];
      if ( -cur->z < cur->y )
         {
         if ( -last->z >= last->y )
            {
            t = ( last->y + last->z ) / ( ( last->y + last->z ) - cur->y - cur->z );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         Postclipvert[ cvcount++ ] = cur;
         }
      else
         {
         if ( -last->z < last->y )
            {
            t = ( last->y + last->z ) / ( ( last->y + last->z ) - cur->y - cur->z );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         }
      last = cur;
      }
   Numclippedverts = cvcount;
   }

void ClipAgainstRight( void )
   {
   int i;
   vertex_t *cur;
   vertex_t *last;
   float t;

   PointerSetup();
   cvcount = 0;

   last = Preclipvert[ Numclippedverts - 1 ];
   for ( i = 0; i < Numclippedverts; i++ )
      {
      cur = Preclipvert[ i ];
      if ( cur->x < cur->z )
         {
         if ( last->x >= last->z )
            {
            t = ( last->z - last->x ) / ( ( last->z - last->x ) - cur->z + cur->x );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         Postclipvert[ cvcount++ ] = cur;
         }
      else
         {
         if ( last->x < last->z )
            {
            t = ( last->z - last->x ) / ( ( last->z - last->x ) - cur->z + cur->x );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         }
      last = cur;
      }
   Numclippedverts = cvcount;
   }


void ClipAgainstBottom( void )
   {
   int i;
   vertex_t *cur;
   vertex_t *last;
   float t;

   PointerSetup();
   cvcount = 0;

   last = Preclipvert[ Numclippedverts - 1 ];
   for ( i = 0; i < Numclippedverts; i++ )
      {
      cur = Preclipvert[ i ];
      if ( cur->y < cur->z )
         {
         if ( last->y >= last->z )
            {
            t = ( last->z - last->y ) / ( ( last->z - last->y ) - cur->z + cur->y );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         Postclipvert[ cvcount++ ] = cur;
         }
      else
         {
         if ( last->y < last->z )
            {
            t = ( last->z - last->y ) / ( ( last->z - last->y ) - cur->z + cur->y );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         }
      last = cur;
      }
   Numclippedverts = cvcount;
   }

void ClipAgainstLeft( void )
   {
   int i;
   vertex_t *cur;
   vertex_t *last;
   float t;

   PointerSetup();
   cvcount = 0;

   last = Preclipvert[ Numclippedverts - 1 ];
   for ( i = 0; i < Numclippedverts; i++ )
      {
      cur = Preclipvert[ i ];
      if ( -cur->z < cur->x )
         {
         if ( -last->z >= last->x )
            {
            t = ( last->x + last->z ) / ( ( last->x + last->z ) - cur->x - cur->z );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         Postclipvert[ cvcount++ ] = cur;
         }
      else
         {
         if ( -last->z < last->x )
            {
            t = ( last->x + last->z ) / ( ( last->x + last->z ) - cur->x - cur->z );
            Postclipvert[ cvcount++ ] = Intersect( t, last, cur );
            }
         }
      last = cur;
      }
   Numclippedverts = cvcount;
   }


void Clip( polygon_t *p )
   {
   _emptyvertexptr = EmptyVertex;
   memcpy( Postclipvert, p->verts, p->numverts * sizeof( vertex_t * ) );
   Numclippedverts = p->numverts;

   ClipAgainstRight();
   if ( Numclippedverts == 0 )
      return;

   ClipAgainstBottom();
   if ( Numclippedverts == 0 )
      return;

   ClipAgainstLeft();
   if ( Numclippedverts == 0 )
      return;

   ClipAgainstTop();
   if ( Numclippedverts == 0 )
      return;

   ClipAgainstFront();
   }


void SetMipdists( view_t *view )
   {
   int i;

   for ( i = 0; i < 6; i++ )
      _Mipdist[ i ] = pow( 2.0, i + 1 ) * _texture_unit_length * view->dist;
   }


void ZSplit( float z, vertex_t **verts, int numverts );

void MipmapSubdivide( polygon_t *p, view_t *view )
   {
   vertex_t *v;
   vertex_t **verts;
   int num;
   int i;
   float split;
   float minz;
   float maxz;

   minz = maxz = Postclipvert[ 0 ]->z;
   for ( i = 1; i < Numclippedverts; i++ )
      {
      v = Postclipvert[ i ];
      minz = ( minz < v->z ) ? minz : v->z;
      maxz = ( maxz > v->z ) ? maxz : v->z;
      }

   for ( _minmip = 0; minz > _Mipdist[ _minmip ]; _minmip++ );
   for ( _maxmip = 0; maxz > _Mipdist[ _maxmip ]; _maxmip++ );

   if ( _maxmip > _minmip )
      {
      verts = Postclipvert;
      num = Numclippedverts;
      Numoutverts = 0;
      Numinverts = 0;
      for ( i = _minmip; i < _maxmip; i++ )
         {
         split = _Mipdist[ i ];
         oldinverts = Numinverts;
         oldoutverts = Numoutverts;
         ZSplit( split, verts, num );
         MakeLinkedBrep( &Invertarray[ oldinverts ], Numinverts - oldinverts, view );
         _miplevel = i;
         RenderPolygon( p, view );
         verts = &Outvertarray[ oldoutverts ];
         num = Numoutverts - oldoutverts;
         }
      _miplevel = i;
      MakeLinkedBrep( verts, num, view );
      RenderPolygon( p, view );
      }
   else
      {
      _miplevel = _minmip;
      MakeLinkedBrep( Postclipvert, Numclippedverts, view );
      RenderPolygon( p, view );
      }
   }


void ZSplit( float z, vertex_t **verts, int numverts )
   {
   int i;
   vertex_t *cur;
   vertex_t *last;
   vertex_t *v;

   last = verts[ numverts - 1 ];
   for ( i = 0; i < numverts; i++ )
      {
      cur = verts[ i ];
      if ( cur->z < z )
         {
         if ( last->z >= z )
            {
            v = Intersect( ( z - last->z ) / ( cur->z - last->z ), last, cur );
            Outvertarray[ Numoutverts++ ] = v;
            Invertarray[ Numinverts++ ] = v;
            }
         Invertarray[ Numinverts++ ] = cur;
         }
      else
         {
         if ( last->z < z )
            {
            v = Intersect( ( z - last->z ) / ( cur->z - last->z ), last, cur );
            Invertarray[ Numinverts++ ] = v;
            Outvertarray[ Numoutverts++ ] = v;
            }
         Outvertarray[ Numoutverts++ ] = cur;
         }
      last = cur;
      }
   }


int InView( line_t line, double x, double y )
   {
   double ny;
   double dx;
   double nx;
   double dy;

   dx = x - line.x1;
   ny = line.y1 - line.y2;
   dy = line.y1 - y;
   nx = line.x1 - line.x2;
   if ( ny * dx + nx * dy > 0 )
      return( 1 );
   else
      return( 0 );
   }


void LineIntersect( line_t line, double x1, double y1, double *x2, double *y2 )
   {
   double t;
   double lx1;
   double ly1;
   double lx2;
   double ly2;
   double ldy;
   double ldx;
   double ax;
   double ay;
   double bx;
   double by;

   lx1 = line.x1;
   ly1 = line.y1;
   lx2 = line.x2;
   ly2 = line.y2;

   ldy = ly1 - ly2;
   ldx = lx1 - lx2;

   ax = lx1 - x1;
   ay = y1 - ly1;

   bx = *x2 - x1;
   by = y1 - *y2;

   t = ( ax * ldy + ay * ldx ) / ( ldy * bx + ldx * by );

   *x2 = x1 + bx * t;
   *y2 = y1 - by * t;
   }


void LineClip( double px1, double py1, double px2, double py2 )
   {
   int i;
   int visible;
   double x1;
   double y1;
   double x2;
   double y2;

   x1 = px1;
   y1 = py1;
   x2 = px2;
   y2 = py2;

   visible = 1;
   for ( i = 0; i < 4; i++ )
      {
      if ( InView( ClipLine[ i ], x1, y1 ) )
         {
         if ( !InView( ClipLine[ i ], x2, y2 ) )
            LineIntersect( ClipLine[ i ], x1, y1, &x2, &y2 );
         }
      else if ( InView( ClipLine[ i ], x2, y2 ) )
         LineIntersect( ClipLine[ i ], x2, y2, &x1, &y1 );
      else
         visible = 0;
      }
   if ( visible )
      BresenhamLine( x1, y1, x2, y2, 30 );
   }
