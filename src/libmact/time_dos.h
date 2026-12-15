#ifndef _time_dos_h
#define _time_dos_h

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

#endif
