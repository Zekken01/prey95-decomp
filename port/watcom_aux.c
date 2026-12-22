/*
 * watcom_aux.c - C versions of the Watcom "#pragma aux" inline-asm functions
 * declared in engine.h, texture.h, texture.c and control.h, and of the two
 * small asm modules precise.asm and joystick.asm.
 * They take 32-bit ints: that is what the game's long is on every platform.
 * Each body follows the original instruction sequence's arithmetic exactly.
 */
#include <math.h>
#include <float.h>

/* engine.h: imul ebx / add eax,8000h / adc edx,0 / shrd eax,edx,16 */
int FixedMul( int a, int b )
   {
   long long p = ( long long )a * b + 0x8000;
   return ( int )( p >> 16 );
   }

/* engine.h: cdq / shld edx,eax,16 / shl eax,16 / idiv ebx */
int FixedDiv( int a, int b )
   {
   return ( int )( ( ( long long )a * 65536 ) / b );
   }

/* engine.h: fistp dword ptr [ebx] (round to nearest, the x87 default) */
void FloatToFixed( int *dest, float value )
   {
   *dest = ( int )lrintf( value );
   }

/* texture.h: fistp dword ptr [ebx] */
void FloatToInt( int *dest, double value )
   {
   *dest = ( int )lrint( value );
   }

/* texture.c: StartDivide does fld1 / fdiv [w] and leaves the quotient on the
   x87 stack while the span is drawn; EndDivide pops it into *dest. */
static float pendingquotient;

void StartDivide( float *w )
   {
   pendingquotient = 1.0f / *w;
   }

void EndDivide( float *dest )
   {
   *dest = pendingquotient;
   }

/* control.h: imul ebx / shrd eax,edx,cl */
int FixedMulShift( int a, int b, int shift )
   {
   return ( int )( ( ( long long )a * b ) >> ( shift & 31 ) );
   }

/* precise.asm: x87 precision control, 64-bit and 24-bit mantissa. Only 32-bit
   x86 builds compute on the x87; elsewhere there is nothing to switch. */
#if defined( _MSC_VER )

static void SetPrecision( int high )
   {
   _clearfp();
   _controlfp( high ? _PC_64 : _PC_24, _MCW_PC );
   }

#elif defined( __i386__ )

static void SetPrecision( int high )
   {
   unsigned short cw;

   __asm__ __volatile__( "fnclex\n\tfnstcw %0" : "=m"( cw ) );
   cw = ( unsigned short )( ( cw & ~0x300 ) | ( high ? 0x300 : 0 ) );
   __asm__ __volatile__( "fldcw %0" : : "m"( cw ) );
   }

#else

static void SetPrecision( int high )
   {
   (void)high;
   }

#endif

void PRECISION_High( void )
   {
   SetPrecision( 1 );
   }

void PRECISION_Low( void )
   {
   SetPrecision( 0 );
   }

/* joystick.asm: no game port here; the timing loop reads all ones, so both
   axes come back as zero counts. */
unsigned char  Joy_xb, Joy_yb, Joy_xs, Joy_ys;
unsigned short Joy_x, Joy_y;

void JoyStick_Vals( void )
   {
   Joy_x = 0;
   Joy_y = 0;
   }
