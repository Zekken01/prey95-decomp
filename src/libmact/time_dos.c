//-------------------------------------------------------------------------
// time_dos.c - DOS timer services built on the task manager
//-------------------------------------------------------------------------

#include "time_dos.h"

static boolean TimeStarted = false;
static timer_t Timer[ MAXTIMERS ];







static void IncrementCounter
   (
   task *t
   )

   {
   ( *( volatile int32 * )t->data )++;
   }

int32 TIME_AddTimer
   (
   int32 rate,
   volatile int32 *counter
   )

   {
   int32 i;
   int32 handle;

   if ( !TimeStarted )
      {
      for ( i = 0; i < MAXTIMERS; i++ )
         {
         Timer[ i ].active = false;
         }

      TimeStarted = true;
      }

   handle = -1;
   i = 0; do
      {
      if ( !Timer[ i ].active )
         {
         handle = i;
         break;
         }
      i++; } while ( i < MAXTIMERS );

   if ( handle != -1 )
      {



      Timer[ handle ].active = true;
      Timer[ handle ].timer = TS_ScheduleTask( IncrementCounter, rate, 1, ( void * )counter );

      TS_Dispatch(); }
   return( handle );
   }


void TIME_RemoveTimer
   (
   int32 handle
   )

   {
   int32 i;
   int32 count;

   if ( ( handle < 0 ) || ( handle >= MAXTIMERS ) )
      {
      return;
      }

   if ( !Timer[ handle ].active ) {
      return; }
   TS_Terminate( Timer[ handle ].timer );
   Timer[ handle ].active = false;

   count = 0;
   for ( i = 0; i < MAXTIMERS; i++ )
      {
      if ( Timer[ i ].active )
         {
         count++;
         }
      }

   if ( !count )
      {
      TS_Shutdown();
      }

   }
