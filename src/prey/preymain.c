#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "preymain.h"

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
/* LoadPreyMap */
void LoadPreyMap( char *filename )
   {
   camera_t newcamera;
   world_t  newworld;

   if ( LoadMap( filename, &newworld, &newcamera ) )
      {


      if ( maploaded )
         FreeWorld( &world );
      maploaded = 1;
      world = newworld;
      Camera = newcamera;
      _BSPTNode = world.bsptree;
      frames = 0;
      Timer = 0; }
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







   int timingactive = 0;
   int count, t;




   StartUp();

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



         tics--;
         ServiceEvents();
         KeyboardControl( &world, &Camera );
         if ( maploaded )
            PlayerTryMove( world.bsptree, &Camera );
         }
      UpdateDemo( &Camera );
      VID_UpdateScreen();
      frames++;
      if ( timing )
         {
         timingactive = 1;
         timing = 0;
         count = 50;
         TIMELIB_StartTiming();
         }
      if ( timingactive )
         {
         count--;
         if ( count == 0 )
            {

            t = TIMELIB_StopTiming();
            CLI_printf( "time = %f", 500000.0 / t );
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
   void *font;























   mainzone = Z_Init( 500000 );

   WAD_InitFile( "mact.wad" );


   Palette = WAD_CacheLumpName( "PAL", mainzone, 1 );

   MOUSE_Init();
   KB_Startup();

   ENGINE_Init( &world );
   InitBlockerList();
   InitActorList();

   font = WAD_CacheLumpName( "FONT", mainzone, 1 );
   CLI_Startup( Palette, 100, font );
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
