#include <stdio.h>
#include <string.h>
#include <math.h>

/*
 * Shared world / camera types: see loader.c for the full commented layouts.
 */

typedef struct
   {
   float x;
   float y;
   float z;
   } vector3;

typedef struct
   {
   int      pad0[ 3 ];          // 0x00 guess
   vector3  right;              // 0x0C guess
   vector3  up;                 // 0x18 guess
   vector3  normal;             // 0x24 viewnormal
   vector3  frustum[ 3 ];       // 0x30 guess
   vector3  corner;             // 0x54 guess
   vector3  origin;             // 0x60 viewpoint
   vector3  velocity;           // 0x6C guess
   float    cosfov;             // 0x78 guess
   float    sinfov;             // 0x7C guess
   float    cosedge;            // 0x80 guess
   float    fov;                // 0x84 guess (159.8)
   float    fixedfov;           // 0x88 guess (fov * 65536)
   int      pad8c[ 3 ];         // 0x8C guess
   } camera_t;                  // 0x98

typedef struct
   {
   unsigned char  id;           // 0x00
   char           pad1[ 3 ];
   int            numverts;     // 0x04
   void         **verts;        // 0x08
   vector3        normal;       // 0x0C
   char           rest[ 0xB0 - 0x18 ];
   } polygon_t;                 // 0xB0

typedef struct
   {
   int         numpolys;        // 0x00
   int         numverts;        // 0x04
   int         numnodes;        // 0x08
   int         pad[ 9 ];
   polygon_t  *polys;           // 0x30
   } world_t;

typedef struct
   {
   long dx;
   long dy;
   long dz;
   long dyaw;
   long dpitch;
   long droll;
   } ControlInfo;

extern volatile unsigned char KB_KeyDown[];
extern unsigned long CONTROL_ButtonState1;
extern vector3 UnitGravityVector;
extern unsigned char currdrawmode;
extern unsigned char *display_buffer;
extern unsigned char *Palette;

#define BUTTON( x ) ( ( CONTROL_ButtonState1 >> ( x ) ) & 1 )

int  CLI_Active( void );
void CLI_Enable( void );
void CLI_Disable( void );
void CLI_printf( char *fmt, ... );
int  SafeOpenWrite( const char *filename, int filetype );
int  SafeOpenRead( const char *filename, int filetype );
void SafeWrite( int handle, void *buffer, long count );
void SafeRead( int handle, void *buffer, long count );
void SafeClose( int handle );
int  SafeFileExists( const char *filename );
void *SafeMalloc( long size );
void SafeFree( void *ptr );
void SaveFile( char *filename, void *buffer, long count );
long SaveLBM( unsigned char *source, unsigned char *lbm, unsigned char *palette, long width, long height );
void CONTROL_GetButtonInput( void );
void CONTROL_GetMovementInput( ControlInfo *info );
void VECTOR3_ScaleVector( vector3 *c, vector3 *a, float scale );
void VECTOR3_NormalizeVector( vector3 *a );
vector3 VECTOR3_RotateVAV( vector3 *v, vector3 *axis, float cosa, float sina );
void Accelerate( camera_t *cam, vector3 *accel );
void UpdateCamera( camera_t *cam, vector3 *angles, vector3 *move );

int timing = 0;
int autolevel = 0;
int gravity = 0;

void CorrectCamera( camera_t *cam )
   {
   vector3 axis;
   float   cosa;
   float   sina;
   float   c;

   c = -cam->up.y;
   if ( fabs( 1 - c ) < 0.0005 )
      {
      cosa = c;
      sina = sqrt( 1.0 - c * c );
      }
   else
      {
      cosa = cos( 0.03 );
      sina = sin( 0.03 );
      }

   axis.x = cam->up.z; axis.y = 0; axis.z = -cam->up.x;
   VECTOR3_NormalizeVector( &axis );
   cam->right = VECTOR3_RotateVAV( &cam->right, &axis, cosa, sina );
   cam->up = VECTOR3_RotateVAV( &cam->up, &axis, cosa, sina );
   cam->normal = VECTOR3_RotateVAV( &cam->normal, &axis, cosa, sina );
   }

void KeyboardControl( world_t *world, camera_t *cam )
   {
   vector3     move;
   int         speed;
   unsigned char *buffer;
   int         j;
   int         i;
   long        size;
   int         handle;
   char        filename[ 128 ];
   vector3     jump;
   vector3     angles;
   float       movespeed;
   float       turnspeed;
   ControlInfo info;

   memset( &move, 0, sizeof( move ) );
   memset( &angles, 0, sizeof( angles ) );

   if ( KB_KeyDown[ 0x0f ] )
      {
      KB_KeyDown[ 0x0f ] = 0;
      if ( CLI_Active() )
         {
         CLI_Disable();
         }
      else
         {
         CLI_Enable();
         }
      }

   if ( CLI_Active() )
      {
      return;
      }

   if ( KB_KeyDown[ 0x38 ] && KB_KeyDown[ 0x20 ] )
      {
      handle = SafeOpenWrite( "cam.dmp", 0 );
      SafeWrite( handle, cam, sizeof( camera_t ) );
      SafeClose( handle );
      CLI_printf( "camera saved\n" );
      KB_KeyDown[ 0x38 ] = 0;
      KB_KeyDown[ 0x20 ] = 0;
      }

   if ( KB_KeyDown[ 0x38 ] && KB_KeyDown[ 0x26 ] )
      {
      handle = SafeOpenRead( "cam.dmp", 0 );
      SafeRead( handle, cam, sizeof( camera_t ) );
      SafeClose( handle );
      CLI_printf( "camera loaded at %f %f %f\n", cam->origin.x, cam->origin.y, cam->origin.z );
      KB_KeyDown[ 0x38 ] = 0;
      KB_KeyDown[ 0x26 ] = 0;
      }

   if ( KB_KeyDown[ 0x31 ] )
      {
      for ( i = 0; i < world->numpolys; i++ )
         {
         VECTOR3_ScaleVector( &world->polys[ i ].normal, &world->polys[ i ].normal, -1 );
         }
      KB_KeyDown[ 0x31 ] = 0;
      }

   if ( KB_KeyDown[ 0x39 ] || BUTTON( 2 ) )
      {
      VECTOR3_ScaleVector( &jump, &UnitGravityVector, -1000 );
      Accelerate( cam, &jump );
      KB_KeyDown[ 0x39 ] = 0;
      }

   if ( KB_KeyDown[ 0x21 ] )
      {
      timing = 1;
      KB_KeyDown[ 0x21 ] = 0;
      }

   speed = ( KB_KeyDown[ 0x2a ] || KB_KeyDown[ 0x36 ] ) + 1;

   movespeed = speed * 300.0;
   turnspeed = speed * 0.0401425739;

   if ( KB_KeyDown[ 0x5d ] )
      {
      angles.y = turnspeed;
      }
   else if ( KB_KeyDown[ 0x5c ] )
      {
      angles.y = -turnspeed;
      }

   if ( KB_KeyDown[ 0x1e ] )
      {
      move.y = -movespeed;
      }
   else if ( KB_KeyDown[ 0x2c ] )
      {
      move.y = movespeed;
      }

   if ( KB_KeyDown[ 0x2d ] )
      {
      move.x = -movespeed;
      }
   else if ( KB_KeyDown[ 0x2e ] )
      {
      move.x = movespeed;
      }

   if ( KB_KeyDown[ 0x5a ] )
      {
      move.z = movespeed;
      }
   else if ( KB_KeyDown[ 0x5b ] )
      {
      move.z = -movespeed;
      }

   if ( KB_KeyDown[ 0x63 ] )
      {
      angles.x = turnspeed;
      }
   else if ( KB_KeyDown[ 0x64 ] )
      {
      angles.x = -turnspeed;
      }

   CONTROL_GetButtonInput();
   if ( BUTTON( 1 ) )
      {
      move.z = movespeed;
      }

   CONTROL_GetMovementInput( &info );
   angles.x += info.dz * 0.00002;
   angles.y += info.dyaw * 0.0000625;

   if ( KB_KeyDown[ 0x11 ] )
      {
      if ( ++currdrawmode == (unsigned char)3 )
         {
         currdrawmode = 0;
         }
      KB_KeyDown[ 0x11 ] = 0;
      }

   if ( KB_KeyDown[ 0x26 ] )
      {
      autolevel ^= 1;
      if ( autolevel )
         {
         CLI_printf( "auto leveling on\n" );
         }
      else
         {
         CLI_printf( "auto leveling off\n" );
         }
      KB_KeyDown[ 0x26 ] = 0;
      }

   if ( KB_KeyDown[ 0x22 ] )
      {
      gravity ^= 1;
      if ( gravity )
         {
         CLI_printf( "gravity on\n" );
         }
      else
         {
         CLI_printf( "gravity off\n" );
         }
      KB_KeyDown[ 0x22 ] = 0;
      }

   if ( KB_KeyDown[ 0x21 ] )
      {
      if ( KB_KeyDown[ 0x33 ] )
         {
         cam->fov = cam->fov + -0.5;
         }
      else if ( KB_KeyDown[ 0x34 ] )
         {
         cam->fov += 0.5;
         if ( cam->fov > 160 )
            {
            cam->fov = 100;
            }
         }
      }
   else if ( KB_KeyDown[ 0x33 ] )
      {
      angles.z = -turnspeed;
      }
   else if ( KB_KeyDown[ 0x34 ] )
      {
      angles.z = turnspeed;
      }

   if ( KB_KeyDown[ 0x0e ] )
      {
      char base[ 15 ] = "prey";
      char number[ 15 ];
      char ext[ 15 ] = ".lbm";

      for ( j = 0; j < 1000; j++ )
         {
         strcpy( filename, base );
         sprintf( number, "%ld", j );
         strcat( filename, number );
         strcat( filename, ext );
         if ( !SafeFileExists( filename ) )
            {
            break;
            }
         }
      KB_KeyDown[ 0x0e ] = 0;
      buffer = SafeMalloc( 80000 );
      size = SaveLBM( display_buffer, buffer, Palette, 320, 200 );
      SaveFile( filename, buffer, size );
      SafeFree( buffer );
      printf( "screen saved\n" );
      }

   UpdateCamera( cam, &angles, &move );

   if ( ( autolevel && ( angles.x == 0 ) && ( angles.z == 0 ) ) || BUTTON( 0 ) )
      {
      CorrectCamera( cam );
      }
   }
