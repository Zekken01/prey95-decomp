/*
 * sys_win32.c - Windows half of the runtime layer: crash report, clock, drives.
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <direct.h>
#include <stdio.h>
#include <string.h>
#include <dbghelp.h>

#pragma comment( lib, "dbghelp.lib" )

#include "dos.h"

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

void SYS_InstallCrashHandler( void )
   {
   SetUnhandledExceptionFilter( CrashFilter );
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
