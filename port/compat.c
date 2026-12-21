/*
 * compat.c - Windows port replacements for the Watcom / DOS runtime calls
 * that the decompiled sources make (see include/dos.h, i86.h, conio.h).
 */
#include <stdlib.h>
#include <string.h>
#include <direct.h>
#define WIN32_LEAN_AND_MEAN
#include <windows.h>

#include "dos.h"
#include "conio.h"

/* ------------------------------------------------------------------------ */
/* _argv: Watcom's global copy of argv, read by CheckParm and CONTROL_Startup */

char **_argv;

static int __cdecl SetArgv( void )
   {
   _argv = __argv;
   return 0;
   }

#pragma section( ".CRT$XCU", read )
__declspec( allocate( ".CRT$XCU" ) ) static int ( __cdecl *SetArgvInit )( void ) = SetArgv;

/* ------------------------------------------------------------------------ */
/* Software interrupts */

int int386x( int intno, union REGS *in, union REGS *out, struct SREGS *seg )
   {
   (void)seg;
   if ( out != in )
      *out = *in;
   if ( intno == 0x31 && ( in->x.eax & 0xffff ) == 0x500 )
      {
      // DPMI "get free memory information": the first dword of the buffer at
      // ES:EDI is the largest free block. Report 64 MB; the rest stays unknown.
      unsigned int *info = ( unsigned int * )( size_t )in->x.edi;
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
/* I/O ports: there is no game port or keyboard controller to read */

unsigned inp( unsigned port )
   {
   (void)port;
   return 0xff;   // an unconnected game port reads all ones
   }

unsigned outp( unsigned port, unsigned value )
   {
   (void)port;
   return value;
   }

/* ------------------------------------------------------------------------ */
/* DOS services */

void _dos_gettime( struct dostime_t *time )
   {
   SYSTEMTIME st;

   GetLocalTime( &st );
   time->hour = ( unsigned char )st.wHour;
   time->minute = ( unsigned char )st.wMinute;
   time->second = ( unsigned char )st.wSecond;
   time->hsecond = ( unsigned char )( st.wMilliseconds / 10 );
   }

void _dos_setdrive( unsigned drive, unsigned *total )
   {
   _chdrive( ( int )drive );
   if ( total )
      *total = 26;
   }

void _dos_getdrive( unsigned *drive )
   {
   *drive = ( unsigned )_getdrive();
   }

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
