//-------------------------------------------------------------------------
// timelib.c - simple millisecond timing using the DOS clock
//-------------------------------------------------------------------------

#include <dos.h>

typedef long int32;

int32 stoptics;
int32 starttics;

int32 I_Time
   (
   void
   )

   {
   struct dostime_t time;
   int32 t;

   _dos_gettime( &time );

   t = 0;
   t += time.hour * 3600000;
   t += time.minute * 60000;
   t += time.second * 1000;
   t += time.hsecond * 10;

   return( t );
   }

void TIMELIB_StartTiming
   (
   void
   )

   {
   starttics = I_Time();
   }

int32 TIMELIB_StopTiming
   (
   void
   )

   {
   stoptics = I_Time();
   return( stoptics - starttics );
   }
