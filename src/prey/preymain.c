#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef unsigned char byte;

typedef struct
   {
   int data[ 38 ];
   } camera_t; // guess, 0x98 bytes

typedef struct
   {
   int   data[ 11 ];
   void *bsptree;   // guess
   int   data2[ 5 ];
   } world_t; // guess, 0x44 bytes

extern byte *vid;
extern volatile byte KB_KeyDown[ 128 ];
extern int timing;

int  LoadMap( char *filename, world_t *world, camera_t *camera );
void FreeWorld( world_t *world );
void ENGINE_Init( world_t *world );
void ENGINE_Shutdown( void );
void ENGINE_DrawScene( byte *buffer, world_t *world, camera_t *camera );
void KeyboardControl( world_t *world, camera_t *camera );
void PlayerTryMove( void *bsptree, camera_t *camera );
void InitBlockerList( void );
void InitActorList( void );
void CLI_Update( byte *buffer, int time );
void CLI_printf( char *format, ... );
void CLI_Startup( byte *palette, int timerrate, void *font );
void CLI_Shutdown( void );
extern int videosize;
extern int videotype;

void *Z_Init( int size );
void  Z_FreeZone( void *zone );
void  Z_ShutDown( void );
void  WAD_InitFile( char *filename );
void *WAD_CacheLumpName( char *name, void *zone, int tag );
void  MOUSE_Init( void );
void  KB_Startup( void );
void  KB_Shutdown( void );
void  ServiceEvents( void );
void  VID_Init( byte *palette, byte type, int size );
void  VID_UpdateScreen( void );
void  VID_Shutdown( void );
void  TIMELIB_StartTiming( void );
int   TIMELIB_StopTiming( void );
int   TIME_AddTimer( int rate, volatile int *counter );
void  TIME_RemoveTimer( int timerid );
void  CONTROL_Startup( int which, int ( *timefunction )( void ), int ticspersecond );
void  CONTROL_Shutdown( void );
void  CONTROL_DefineFlag( int which, int toggle );
void  CONTROL_MapButton( int whichfunction, int whichbutton, int doubleclicked );

int demorecording = 0;
int demoplayback = 0;
int maploaded = 0;

int rowofs[ 200 ];
camera_t Camera;
int columnofs[ 320 ];
world_t world;
int fps;
volatile int Timer;
void *_BSPTNode;
int TimerID;
int frames;
byte *Palette;
byte *demoptr;
void *mainzone;
byte *demoend;

void StartUp( void );
void ShutDown( void );

/*
===================
=
= UpdateDemo
=
===================
*/

void UpdateDemo( camera_t *camera )
   {
   if ( demorecording )
      {
      if ( demoptr + sizeof( camera_t ) < demoend )
         {
         memcpy( demoptr, camera, sizeof( camera_t ) );
         demoptr += sizeof( camera_t );
         }
      }
   else if ( demoplayback )
      {
      if ( demoptr < demoend )
         {
         memcpy( camera, demoptr, sizeof( camera_t ) );
         demoptr += sizeof( camera_t );
         }
      }
   }

/*
===================
=
= LoadPreyMap
=
===================
*/

void LoadPreyMap( char *filename )
   {
   camera_t newcamera;
   world_t  newworld;

   if ( LoadMap( filename, &newworld, &newcamera ) )
      {
      if ( maploaded )
         FreeWorld( &world );
      world = newworld;
      maploaded = 1;
      Camera = newcamera;
      _BSPTNode = world.bsptree;
      frames = 0;
      Timer = 0;
      }
   }

/*
===================
=
= main
=
===================
*/

void main( int argc, char *argv[] )
   {
   int lasttime;
   int tics;
   int timingactive;
   int count;

   StartUp();
   timingactive = 0;
   if ( argc > 1 )
      LoadPreyMap( argv[ 1 ] );
   Timer = 0;
   lasttime = Timer;
   frames = 0;
   while ( !KB_KeyDown[ 1 ] )
      {
      ServiceEvents();
      tics = Timer - lasttime;
      lasttime = Timer;
      if ( maploaded )
         ENGINE_DrawScene( vid, &world, &Camera );
      CLI_Update( vid, Timer );
      while ( tics > 0 )
         {
         ServiceEvents();
         KeyboardControl( &world, &Camera );
         tics--;
         if ( maploaded )
            PlayerTryMove( world.bsptree, &Camera );
         }
      UpdateDemo( &Camera );
      VID_UpdateScreen();
      frames++;
      if ( timing )
         {
         timing = 0;
         timingactive = 1;
         TIMELIB_StartTiming();
         count = 50;
         }
      if ( timingactive )
         {
         count--;
         if ( count == 0 )
            {
            CLI_printf( "time = %f", 500000.0 / TIMELIB_StopTiming() );
            timingactive = 0;
            }
         }
      }
   ShutDown();
   }

/*
===================
=
= GetTime
=
===================
*/

int GetTime( void )
   {
   return( Timer );
   }

/*
===================
=
= StartUp
=
===================
*/

void StartUp( void )
   {
   mainzone = Z_Init( 500000 );
   WAD_InitFile( "mact.wad" );
   Palette = WAD_CacheLumpName( "PAL", mainzone, 1 );
   MOUSE_Init();
   KB_Startup();
   ENGINE_Init( &world );
   InitBlockerList();
   InitActorList();
   CLI_Startup( Palette, 100, WAD_CacheLumpName( "FONT", mainzone, 1 ) );
   TimerID = TIME_AddTimer( 100, &Timer );
   VID_Init( Palette, videotype, videosize );
   CONTROL_Startup( 1, GetTime, 100 );
   CONTROL_DefineFlag( 0, 0 );
   CONTROL_DefineFlag( 1, 0 );
   CONTROL_DefineFlag( 2, 0 );
   CONTROL_MapButton( 0, 0, 0 );
   CONTROL_MapButton( 1, 1, 0 );
   CONTROL_MapButton( 2, 2, 0 );
   }

/*
===================
=
= ShutDown
=
===================
*/

void ShutDown( void )
   {
   TIME_RemoveTimer( TimerID );
   ENGINE_Shutdown();
   KB_Shutdown();
   CLI_Shutdown();
   VID_Shutdown();
   CONTROL_Shutdown();
   Z_FreeZone( mainzone );
   Z_ShutDown();
   }
