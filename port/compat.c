/*
 * compat.c - program entry and the Watcom / DOS runtime calls that are the
 * same on every platform (see include/dos.h, i86.h, conio.h). The rest is in
 * sys_win32.c and sys_posix.c.
 */
#include <stdlib.h>
#include <string.h>

#include "dos.h"
#include "conio.h"

/* _argc / _argv: Watcom's global copies of argc / argv, read by CheckParm and CONTROL_Startup */

int    _argc;
char **_argv;

void SYS_InstallCrashHandler( void );       // sys_win32.c / sys_posix.c
void prey_main( int argc, char *argv[] );   // preymain.c's main(), renamed by compat.h

int main( int argc, char *argv[] )
   {
   _argc = argc;
   _argv = argv;
   SYS_InstallCrashHandler();
   prey_main( argc, argv );
   return 0;
   }

/* ------------------------------------------------------------------------ */
/* Software interrupts */

/* FP_OFF() (i86.h) parks the full pointer here: EDI is only 32 bits wide,
   which on x64 cannot hold the DPMI buffer's address. */
void *prey_fp_pointer;

int int386x( int intno, union REGS *in, union REGS *out, struct SREGS *seg )
   {
   (void)seg;
   if ( out != in )
      *out = *in;
   if ( intno == 0x31 && ( in->x.eax & 0xffff ) == 0x500 )
      {
      // DPMI "get free memory information": the first dword of the buffer at
      // ES:EDI is the largest free block. Report 64 MB; the rest stays unknown.
      unsigned int *info = ( unsigned int * )prey_fp_pointer;
      memset( info, 0xff, 0x30 );
      info[ 0 ] = 64 * 1024 * 1024;
      out->x.cflag = 0;
      return 0;
      }
   // Anything else (the CONTROL external-driver interrupt) reports "nothing".
   memset( out, 0, sizeof( *out ) );
   return 0;
   }

int int386( int intno, union REGS *in, union REGS *out )
   {
   return int386x( intno, in, out, NULL );
   }

/* ------------------------------------------------------------------------ */
/* I/O ports: there is no game port to read */

unsigned inp( unsigned port )
   {
   (void)port;
   return 0xff;   // an unconnected game port reads all ones
   }

/* ------------------------------------------------------------------------ */
/* Interrupt vectors */

void ( *_dos_getvect( unsigned intno ) )( void )
   {
   (void)intno;
   return NULL;
   }

void _dos_setvect( unsigned intno, void ( *handler )( void ) )
   {
   (void)intno;
   (void)handler;
   }
