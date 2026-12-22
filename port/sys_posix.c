/*
 * sys_posix.c - Linux / Unix half of the runtime layer: crash report, clock,
 * drives, and wrappers that make the C library behave as the DOS sources
 * expect. compat.h points the game's calls at the prey_* functions here.
 */
#define _GNU_SOURCE
#include <ctype.h>
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <time.h>
#include <unistd.h>
#ifdef __GLIBC__
#include <execinfo.h>
#endif

#include "dos.h"

/* ------------------------------------------------------------------------ */
/* Crash report: signal, address and return addresses. The addresses are
   exe+offset; "addr2line -fe prey95 <offset>" gives function and line. */

static void CrashHandler( int sig, siginfo_t *info, void *context )
   {
   char buf[ 96 ];
   int  n;

   (void)context;
   n = snprintf( buf, sizeof( buf ), "\nprey95: signal %d at address %p\n", sig, info->si_addr );
   if ( write( STDERR_FILENO, buf, ( size_t )n ) < 0 )
      _exit( 128 + sig );
#ifdef __GLIBC__
      {
      void *frames[ 24 ];

      backtrace_symbols_fd( frames, backtrace( frames, 24 ), STDERR_FILENO );
      }
#endif
   signal( sig, SIG_DFL );
   raise( sig );
   }

void SYS_InstallCrashHandler( void )
   {
   static const int signals[] = { SIGSEGV, SIGBUS, SIGFPE, SIGILL, SIGABRT };
   struct sigaction sa;
   unsigned         i;

   memset( &sa, 0, sizeof( sa ) );
   sa.sa_sigaction = CrashHandler;
   sa.sa_flags = SA_SIGINFO;
   sigemptyset( &sa.sa_mask );
   for ( i = 0; i < sizeof( signals ) / sizeof( signals[ 0 ] ); i++ )
      sigaction( signals[ i ], &sa, NULL );
   }

/* ------------------------------------------------------------------------ */
/* DOS services */

void _dos_gettime( struct dostime_t *t )
   {
   struct timeval tv;
   struct tm      tm;

   gettimeofday( &tv, NULL );
   localtime_r( &tv.tv_sec, &tm );
   t->hour = ( unsigned char )tm.tm_hour;
   t->minute = ( unsigned char )tm.tm_min;
   t->second = ( unsigned char )tm.tm_sec;
   t->hsecond = ( unsigned char )( tv.tv_usec / 10000 );
   }

/* There are no drive letters: remember the choice so ChangeDrive succeeds. */
static unsigned currentdrive = 3;

void _dos_setdrive( unsigned drive, unsigned *total )
   {
   currentdrive = drive;
   if ( total )
      *total = 26;
   }

void _dos_getdrive( unsigned *drive )
   {
   *drive = currentdrive;
   }

/* ------------------------------------------------------------------------ */
/* File names: the game asks for "mact.wad" and "demo4.bsp" while the data
   files are MACT.WAD and DEMO4.BSP, and separates directories with '\\'.
   Each path component that does not exist as given is looked up ignoring case. */

static const char *FindFile( const char *name, char *out, size_t size )
   {
   char        *part, *next;
   struct stat  st;

   if ( strlen( name ) >= size )
      return name;
   strcpy( out, name );
   for ( part = out; *part; part++ )
      if ( *part == '\\' )
         *part = '/';

   for ( part = out; part; part = next )
      {
      next = strchr( part, '/' );
      if ( next )
         *next = 0;
      if ( *part && lstat( out, &st ) )
         {
         DIR           *dir;
         struct dirent *e;

         if ( part == out )
            dir = opendir( "." );
         else
            {
            char slash = part[ -1 ], first = part[ 0 ];

            part[ 0 ] = 0;                      // "dir/" up to this component
            dir = opendir( out );
            part[ -1 ] = slash;
            part[ 0 ] = first;
            }
         while ( dir && ( e = readdir( dir ) ) != NULL )
            {
            if ( !strcasecmp( e->d_name, part ) )
               {
               memcpy( part, e->d_name, strlen( part ) );
               break;
               }
            }
         if ( dir )
            closedir( dir );
         }
      if ( next )
         *next++ = '/';
      }
   return out;
   }

FILE *prey_fopen( const char *name, const char *mode )
   {
   char path[ 1024 ];

   return fopen( FindFile( name, path, sizeof( path ) ), mode );
   }

int prey_open( const char *name, int flags, ... )
   {
   char    path[ 1024 ];
   int     mode = 0;
   va_list ap;

   if ( flags & O_CREAT )
      {
      va_start( ap, flags );
      mode = va_arg( ap, int );
      va_end( ap );
      }
   return open( FindFile( name, path, sizeof( path ) ), flags, mode );
   }

int prey_access( const char *name, int mode )
   {
   char path[ 1024 ];

   return access( FindFile( name, path, sizeof( path ) ), mode );
   }

int prey_chdir( const char *name )
   {
   char path[ 1024 ];

   return chdir( FindFile( name, path, sizeof( path ) ) );
   }

int prey_filelength( int handle )
   {
   struct stat st;

   return fstat( handle, &st ) ? -1 : ( int )st.st_size;
   }

/* ------------------------------------------------------------------------ */
/* printf / scanf: "long" is 32 bits in the game (compat.h), so "%ld" and
   "%lx" must read and write an int. "%lf" keeps its l: scanf needs it. */

static const char *FixFormat( const char *format, char *out, size_t size )
   {
   size_t n = 0;

   while ( *format && n + 1 < size )
      {
      if ( *format != '%' )
         {
         out[ n++ ] = *format++;
         continue;
         }
      out[ n++ ] = *format++;
      while ( *format && strchr( "-+ #0123456789.*", *format ) && n + 1 < size )
         out[ n++ ] = *format++;
      if ( format[ 0 ] == 'l' && format[ 1 ] && strchr( "diouxX", format[ 1 ] ) )
         format++;
      if ( *format && n + 1 < size )
         out[ n++ ] = *format++;
      }
   out[ n ] = 0;
   return out;
   }

int prey_vprintf( const char *format, va_list ap )
   {
   char fixed[ 1024 ];

   return vprintf( FixFormat( format, fixed, sizeof( fixed ) ), ap );
   }

int prey_vsprintf( char *dest, const char *format, va_list ap )
   {
   char fixed[ 1024 ];

   return vsprintf( dest, FixFormat( format, fixed, sizeof( fixed ) ), ap );
   }

int prey_printf( const char *format, ... )
   {
   va_list ap;
   int     n;

   va_start( ap, format );
   n = prey_vprintf( format, ap );
   va_end( ap );
   return n;
   }

int prey_sprintf( char *dest, const char *format, ... )
   {
   va_list ap;
   int     n;

   va_start( ap, format );
   n = prey_vsprintf( dest, format, ap );
   va_end( ap );
   return n;
   }

int prey_fprintf( FILE *fp, const char *format, ... )
   {
   char    fixed[ 1024 ];
   va_list ap;
   int     n;

   va_start( ap, format );
   n = vfprintf( fp, FixFormat( format, fixed, sizeof( fixed ) ), ap );
   va_end( ap );
   return n;
   }

int prey_sscanf( const char *text, const char *format, ... )
   {
   char    fixed[ 1024 ];
   va_list ap;
   int     n;

   va_start( ap, format );
   n = vsscanf( text, FixFormat( format, fixed, sizeof( fixed ) ), ap );
   va_end( ap );
   return n;
   }
