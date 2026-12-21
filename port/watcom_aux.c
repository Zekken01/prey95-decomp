/*
 * watcom_aux.c - C versions of the Watcom "#pragma aux" inline-asm functions
 * declared in engine.h, texture.h, texture.c and control.h, and of the two
 * small asm modules precise.asm and joystick.asm.
 * Each body follows the original instruction sequence's arithmetic exactly.
 */
#include <math.h>
#include <float.h>

/* engine.h: imul ebx / add eax,8000h / adc edx,0 / shrd eax,edx,16 */
long FixedMul( long a, long b )
   {
   long long p = ( long long )a * b + 0x8000;
   return ( long )( p >> 16 );
   }

/* engine.h: cdq / shld edx,eax,16 / shl eax,16 / idiv ebx */
long FixedDiv( long a, long b )
   {
   return ( long )( ( ( long long )a << 16 ) / b );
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
long FixedMulShift( long a, long b, long shift )
   {
   return ( long )( ( ( long long )a * b ) >> ( shift & 31 ) );
   }

/* precise.asm: x87 precision control, 64-bit and 24-bit mantissa */
void PRECISION_High( void )
   {
   _clearfp();
   _controlfp( _PC_64, _MCW_PC );
   }

void PRECISION_Low( void )
   {
   _clearfp();
   _controlfp( _PC_24, _MCW_PC );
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
