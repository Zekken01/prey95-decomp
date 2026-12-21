/* i86.h - Windows port stand-in for Watcom's i86.h (register unions, int386) */
#ifndef PREY_PORT_I86_H
#define PREY_PORT_I86_H

struct DWORDREGS { unsigned int eax, ebx, ecx, edx, esi, edi, cflag; };
struct WORDREGS  { unsigned short ax, _1, bx, _2, cx, _3, dx, _4, si, _5, di, _6; unsigned int cflag; };
struct BYTEREGS  { unsigned char al, ah, _1[ 2 ], bl, bh, _2[ 2 ], cl, ch, _3[ 2 ], dl, dh, _4[ 2 ]; };

union REGS
   {
   struct DWORDREGS x;
   struct WORDREGS  w;
   struct BYTEREGS  h;
   };

struct SREGS { unsigned short es, cs, ss, ds, fs, gs; };

/* Real-mode / DPMI interrupts do not exist here: see compat.c for what each returns */
int int386( int intno, union REGS *in, union REGS *out );
int int386x( int intno, union REGS *in, union REGS *out, struct SREGS *seg );

/* There are no segments. FP_OFF keeps the whole pointer for int386x, since
   the 32-bit register fields cannot hold it in a 64-bit build. */
extern void *prey_fp_pointer;
#define FP_SEG( p ) ( 0 )
#define FP_OFF( p ) ( prey_fp_pointer = ( void * )( p ), 0u )

#endif
