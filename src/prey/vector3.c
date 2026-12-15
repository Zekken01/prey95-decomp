#include <math.h>
#include <errno.h>

typedef struct
   {
   float x;
   float y;
   float z;
   } vector3;

vector3 _IVEC = { 1, 0, 0 };
vector3 _JVEC = { 0, 1, 0 };
vector3 _KVEC = { 0, 0, 1 };
vector3 _ZEROVEC = { 0, 0, 0 };

void VECTOR3_VectorAdd( vector3 *c, vector3 *a, vector3 *b )
   {
   c->x = a->x + b->x;
   c->y = a->y + b->y;
   c->z = a->z + b->z;
   }

void VECTOR3_VectorSub( vector3 *c, vector3 *a, vector3 *b )
   {
   c->x = a->x - b->x;
   c->y = a->y - b->y;
   c->z = a->z - b->z;
   }


void VECTOR3_ScaleVector( vector3 *c, vector3 *a, float scale )
   {
   c->x = a->x * scale;
   c->y = a->y * scale;
   c->z = a->z * scale;
   }


float VECTOR3_VectorLength( vector3 *a )
   {
   float length;

   length = sqrt( a->x * a->x + a->y * a->y + a->z * a->z );
   if ( ( errno == EDOM ) && 0 )
      {
      length = 0;
      }
   return( length );
   }



void VECTOR3_NormalizeVector( vector3 *a )
   {
   float length;
   float scale;

   length = VECTOR3_VectorLength( a );
   scale = 1.0f / length;
   a->x *= scale;
   a->y *= scale;
   a->z *= scale;
   }

float VECTOR3_2x2Det( float a, float b, float c, float d )
   {
   return( a * d - c * b );
   }

void VECTOR3_CrossProduct( vector3 *c, vector3 *a, vector3 *b )
   {
   c->x = VECTOR3_2x2Det( a->y, a->z, b->y, b->z );
   c->y = -VECTOR3_2x2Det( a->x, a->z, b->x, b->z );
   c->z = VECTOR3_2x2Det( a->x, a->y, b->x, b->y );
   }

float VECTOR3_TripleProduct( vector3 *a, vector3 *b, vector3 *c )
   {
   vector3 cross;

   VECTOR3_CrossProduct( &cross, b, c );

   return( a->x * cross.x + a->y * cross.y + a->z * cross.z );
   }

void VECTOR3_DecomposeVector( vector3 *a, vector3 *dir, float *length )
   {
   float scale;

   *length = VECTOR3_VectorLength( a );
   scale = 1.0f / *length;
   dir->x = a->x * scale;
   dir->y = a->y * scale;
   dir->z = a->z * scale;
   }


vector3 VECTOR3_RotateVAV( vector3 *v, vector3 *axis, float cosa, float sina )
   {
   vector3 a;
   vector3 b;
   vector3 c;
   vector3 result;
   float   dot;

   VECTOR3_ScaleVector( &a, v, cosa );
   VECTOR3_CrossProduct( &b, axis, v );
   VECTOR3_ScaleVector( &b, &b, sina );
   dot = ( axis->x * v->x + axis->y * v->y + axis->z * v->z ) * ( 1.0f - cosa );
   VECTOR3_ScaleVector( &c, axis, dot );
   result.x = a.x + b.x + c.x;
   result.y = a.y + b.y + c.y;
   result.z = a.z + b.z + c.z;

   return( result );
   }