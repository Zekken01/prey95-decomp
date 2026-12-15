//-------------------------------------------------------------------------
// time_dos.c - DOS timer services built on the task manager
//-------------------------------------------------------------------------

typedef int boolean;
typedef long int32;

#define false 0
#define true  1

typedef struct task
   {
   struct task   *next;
   struct task   *prev;
   void          ( *TaskService )( struct task * );
   void          *data;
   long          rate;
   volatile long count;
   int           priority;
   int           active;
   } task;

task *TS_ScheduleTask( void ( *Function )( task * ), int rate, int priority, void *data );
int  TS_Terminate( task *ptr );
void TS_Dispatch( void );
void TS_Shutdown( void );

#define MAXTIMERS 10

typedef struct
   {
   task    *timer;
   boolean active;
   } timer_t;      // guess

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
   i = 0;
   do
      {
      if ( !Timer[ i ].active )
         {
         handle = i;
         break;
         }
      i++;
      }
   while ( i < MAXTIMERS );

   if ( handle != -1 )
      {
      Timer[ handle ].active = true;
      Timer[ handle ].timer = TS_ScheduleTask( IncrementCounter, rate, 1, ( void * )counter );
      TS_Dispatch();
      }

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

   if ( !Timer[ handle ].active )
      {
      return;
      }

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
