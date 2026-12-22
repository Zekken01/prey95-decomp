/*
 * sdl_timer.c - replacement for task_man.c (PC timer interrupt scheduler).
 * One SDL thread services every scheduled task at its own rate, using the
 * high-resolution performance counter so long runs do not drift.
 * time_dos.c (TIME_AddTimer / TIME_RemoveTimer) is compiled unchanged on top.
 */
#include <stdlib.h>
#include <SDL.h>

/* the game's long is 32 bits (compat.h); task must match time_dos.c's */
#define long    int
#define timer_t prey_timer_t       /* <sys/types.h> has one on Unix */
#include "time_dos.h"
#undef timer_t
#undef long

#define TaskMan_Warning -2
#define TaskMan_Error   -1
#define TaskMan_Ok      0

#define MAXTASKS 16

typedef struct
   {
   task   *t;
   int     hz;
   Uint64  start;
   Uint64  done;          // service calls made since start
   } slot_t;

static slot_t        slots[ MAXTASKS ];
static SDL_mutex    *tasklock;
static SDL_Thread   *thread;
static volatile int  running;

static int TimerThread( void *unused )
   {
   Uint64 freq = SDL_GetPerformanceFrequency();
   int    i;

   (void)unused;
   while ( running )
      {
      Uint64 now = SDL_GetPerformanceCounter();

      SDL_LockMutex( tasklock );
      for ( i = 0; i < MAXTASKS; i++ )
         {
         slot_t *s = &slots[ i ];
         Uint64  due;

         if ( !s->t || !s->t->active || s->hz <= 0 )
            continue;
         due = ( now - s->start ) * ( Uint64 )s->hz / freq;
         while ( s->done < due )
            {
            s->done++;
            s->t->count++;
            s->t->TaskService( s->t );
            }
         }
      SDL_UnlockMutex( tasklock );
      SDL_Delay( 1 );
      }
   return 0;
   }

static void TS_Startup( void )
   {
   if ( running )
      return;
   SDL_InitSubSystem( SDL_INIT_TIMER );
   tasklock = SDL_CreateMutex();
   running = 1;
   thread = SDL_CreateThread( TimerThread, "prey95 timer", NULL );
   }

void TS_Shutdown( void )
   {
   int i;

   if ( !running )
      return;
   running = 0;
   SDL_WaitThread( thread, NULL );
   thread = NULL;
   for ( i = 0; i < MAXTASKS; i++ )
      {
      if ( slots[ i ].t )
         free( slots[ i ].t );
      slots[ i ].t = NULL;
      }
   SDL_DestroyMutex( tasklock );
   tasklock = NULL;
   }

task *TS_ScheduleTask( void ( *Function )( task * ), int rate, int priority, void *data )
   {
   task *ptr;
   int   i;

   TS_Startup();
   ptr = calloc( 1, sizeof( task ) );
   if ( !ptr )
      return NULL;
   ptr->TaskService = Function;
   ptr->data = data;
   ptr->rate = rate;
   ptr->priority = priority;
   ptr->active = 0;

   SDL_LockMutex( tasklock );
   for ( i = 0; i < MAXTASKS; i++ )
      {
      if ( !slots[ i ].t )
         {
         slots[ i ].t = ptr;
         slots[ i ].hz = rate;
         slots[ i ].start = SDL_GetPerformanceCounter();
         slots[ i ].done = 0;
         break;
         }
      }
   SDL_UnlockMutex( tasklock );
   if ( i == MAXTASKS )
      {
      free( ptr );
      return NULL;
      }
   return ptr;
   }

int TS_Terminate( task *ptr )
   {
   int i;

   if ( !running )
      return TaskMan_Warning;
   SDL_LockMutex( tasklock );
   for ( i = 0; i < MAXTASKS; i++ )
      {
      if ( slots[ i ].t == ptr )
         {
         slots[ i ].t = NULL;
         SDL_UnlockMutex( tasklock );
         free( ptr );
         return TaskMan_Ok;
         }
      }
   SDL_UnlockMutex( tasklock );
   return TaskMan_Warning;
   }

void TS_Dispatch( void )
   {
   int i;

   if ( !running )
      return;
   SDL_LockMutex( tasklock );
   for ( i = 0; i < MAXTASKS; i++ )
      {
      if ( slots[ i ].t && !slots[ i ].t->active )
         {
         slots[ i ].t->active = 1;
         slots[ i ].start = SDL_GetPerformanceCounter();
         slots[ i ].done = 0;
         }
      }
   SDL_UnlockMutex( tasklock );
   }

void TS_SetTaskRate( task *ptr, int rate )
   {
   int i;

   SDL_LockMutex( tasklock );
   for ( i = 0; i < MAXTASKS; i++ )
      {
      if ( slots[ i ].t == ptr )
         {
         ptr->rate = rate;
         slots[ i ].hz = rate;
         slots[ i ].start = SDL_GetPerformanceCounter();
         slots[ i ].done = 0;
         }
      }
   SDL_UnlockMutex( tasklock );
   }
