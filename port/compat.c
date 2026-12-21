/*
 * compat.c - Windows port replacements for the Watcom / DOS runtime calls
 * that the decompiled sources make (see include/dos.h, i86.h, conio.h).
 */
#include <stdlib.h>
#include <string.h>
#include <direct.h>
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <dbghelp.h>

#pragma comment( lib, "dbghelp.lib" )

#include "dos.h"
#include "conio.h"

/* ------------------------------------------------------------------------ */
/* _argc / _argv: Watcom's global copies of argc / argv, read by CheckParm and CONTROL_Startup */

int    _argc;
char **_argv;

/* Crash report: exception, then a stack walk with function names and lines
   (needs the .pdb next to the exe; build RelWithDebInfo or Debug). */
static void PrintFrame( HANDLE proc, DWORD64 addr )
   {
   char             buf[ sizeof( SYMBOL_INFO ) + 256 ];
   SYMBOL_INFO     *sym = ( SYMBOL_INFO * )buf;
   IMAGEHLP_LINE64  line;
   DWORD64          disp = 0;
   DWORD            ldisp = 0;

   memset( buf, 0, sizeof( buf ) );
   sym->SizeOfStruct = sizeof( SYMBOL_INFO );
   sym->MaxNameLen = 255;
   line.SizeOfStruct = sizeof( line );
   if ( SymFromAddr( proc, addr, &disp, sym ) )
      {
      if ( SymGetLineFromAddr64( proc, addr, &ldisp, &line ) )
         fprintf( stderr, "  %08llx %s+0x%llx  %s(%lu)\n", addr, sym->Name, disp, line.FileName, line.LineNumber );
      else
         fprintf( stderr, "  %08llx %s+0x%llx\n", addr, sym->Name, disp );
      }
   else
      fprintf( stderr, "  %08llx ?\n", addr );
   }

static LONG WINAPI CrashFilter( EXCEPTION_POINTERS *ep )
   {
   HANDLE        proc = GetCurrentProcess();
   CONTEXT       ctx = *ep->ContextRecord;
   STACKFRAME64  sf;
   int           i;

   fprintf( stderr, "\nprey95: exception %08lx at %p", ep->ExceptionRecord->ExceptionCode,
            ep->ExceptionRecord->ExceptionAddress );
   if ( ep->ExceptionRecord->ExceptionCode == EXCEPTION_ACCESS_VIOLATION )
      fprintf( stderr, " (%s %p)", ep->ExceptionRecord->ExceptionInformation[ 0 ] ? "writing" : "reading",
               ( void * )ep->ExceptionRecord->ExceptionInformation[ 1 ] );
   fprintf( stderr, "\n" );

   SymSetOptions( SYMOPT_LOAD_LINES | SYMOPT_UNDNAME );
   SymInitialize( proc, NULL, TRUE );
   memset( &sf, 0, sizeof( sf ) );
#ifdef _M_X64
   sf.AddrPC.Offset = ctx.Rip;    sf.AddrPC.Mode = AddrModeFlat;
   sf.AddrFrame.Offset = ctx.Rbp; sf.AddrFrame.Mode = AddrModeFlat;
   sf.AddrStack.Offset = ctx.Rsp; sf.AddrStack.Mode = AddrModeFlat;
#define WALK_MACHINE IMAGE_FILE_MACHINE_AMD64
#else
   sf.AddrPC.Offset = ctx.Eip;    sf.AddrPC.Mode = AddrModeFlat;
   sf.AddrFrame.Offset = ctx.Ebp; sf.AddrFrame.Mode = AddrModeFlat;
   sf.AddrStack.Offset = ctx.Esp; sf.AddrStack.Mode = AddrModeFlat;
#define WALK_MACHINE IMAGE_FILE_MACHINE_I386
#endif
   for ( i = 0; i < 24; i++ )
      {
      if ( !StackWalk64( WALK_MACHINE, proc, GetCurrentThread(), &sf, &ctx, NULL,
                         SymFunctionTableAccess64, SymGetModuleBase64, NULL ) || !sf.AddrPC.Offset )
         break;
      PrintFrame( proc, sf.AddrPC.Offset );
      }
   fflush( stderr );
   return EXCEPTION_EXECUTE_HANDLER;
   }

static int __cdecl SetArgv( void )
   {
   _argc = __argc;
   _argv = __argv;
   SetUnhandledExceptionFilter( CrashFilter );
   return 0;
   }

#pragma section( ".CRT$XCU", read )
__declspec( allocate( ".CRT$XCU" ) ) static int ( __cdecl *SetArgvInit )( void ) = SetArgv;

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
