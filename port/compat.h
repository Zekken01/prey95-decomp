/*
 * compat.h - force-included into every source file of the port.
 * Supplies the Watcom C 10.0a keywords and names that the DOS sources use,
 * so the decompiled files compile unchanged under MSVC, GCC and Clang.
 *
 * The files in port/ are compiled with PREY_PORT_FILE defined: they are
 * ordinary C and skip the parts meant for the decompiled sources.
 */
#ifndef PREY_PORT_COMPAT_H
#define PREY_PORT_COMPAT_H

#define PREY_PORT 1

#ifdef _MSC_VER
#define _CRT_SECURE_NO_WARNINGS 1
#define _CRT_NONSTDC_NO_WARNINGS 1

/* MSVC warns about Watcom's "#pragma aux"; the functions are provided in watcom_aux.c */
#pragma warning( disable : 4068 )
#endif

#include <stdint.h>   /* uintptr_t for the few PREY_PORT pointer fixes */

/* Watcom's global argv; set by main() in compat.c */
extern char **_argv;

#ifndef PREY_PORT_FILE

/* Watcom calling-convention / segment keywords: meaningless in a flat build */
#define __interrupt
#define __far
#define __near
#define __loadds
#define __saveregs

#ifndef _WIN32

/* Every system header the sources use comes in here, before the packing and
   the renames below; their own #includes are then no-ops. */
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <math.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

/* Watcom's default structure packing (control.c overrides it: see CMakeLists.txt).
   A pragma rather than -fpack-struct, so the headers above keep the normal layout. */
#if defined( PREY_PACK ) && PREY_PACK == 4
#pragma pack( 4 )
#else
#pragma pack( 1 )
#endif

/* The game's long is 32 bits: file formats and struct layouts depend on it */
#define long int

/* time_dos.h has its own timer_t; <sys/types.h> took the name */
#define timer_t prey_timer_t

/* sys_posix.c: "%ld" for that long, and case-insensitive DOS file names */
int   prey_printf( const char *format, ... );
int   prey_fprintf( FILE *fp, const char *format, ... );
int   prey_sprintf( char *dest, const char *format, ... );
int   prey_sscanf( const char *text, const char *format, ... );
int   prey_vprintf( const char *format, va_list ap );
int   prey_vsprintf( char *dest, const char *format, va_list ap );
FILE *prey_fopen( const char *name, const char *mode );
int   prey_open( const char *name, int flags, ... );
int   prey_access( const char *name, int mode );
int   prey_chdir( const char *name );
int   prey_filelength( int handle );

#undef  printf
#undef  fprintf
#undef  sprintf
#undef  sscanf
#undef  vprintf
#undef  vsprintf
#define printf     prey_printf
#define fprintf    prey_fprintf
#define sprintf    prey_sprintf
#define sscanf     prey_sscanf
#define vprintf    prey_vprintf
#define vsprintf   prey_vsprintf
#define fopen      prey_fopen
#define open       prey_open
#define access     prey_access
#define chdir      prey_chdir
#define filelength prey_filelength

/* Watcom library names the Unix headers lack */
#define stricmp  strcasecmp
#define strcmpi  strcasecmp
#define strnicmp strncasecmp
#define max( a, b ) ( ( ( a ) > ( b ) ) ? ( a ) : ( b ) )
#define min( a, b ) ( ( ( a ) < ( b ) ) ? ( a ) : ( b ) )
#ifndef O_BINARY
#define O_BINARY 0
#endif
#ifndef O_TEXT
#define O_TEXT 0
#endif
#ifndef S_IREAD
#define S_IREAD  S_IRUSR
#define S_IWRITE S_IWUSR
#endif

#else /* _WIN32 */

/* Watcom's io.h has access() modes; MSVC's has the function only */
#define F_OK 0
#define R_OK 4
#define W_OK 2

#endif

/* compat.c has the real main() */
#define main prey_main

/* Functions called before their definition. Watcom assumed int and warned;
   modern compilers reject the later void definition. Unprototyped
   declarations fix it without touching the shared sources. */
void AdjustVelocity();
void InitScanConversion();

#endif /* PREY_PORT_FILE */

/* MSVC treats inp/outp as intrinsics. Only control.c calls inp(); outp is
   engine.c's FILE * for clip.dat, so it just gets a name of its own. */
#define inp  prey_inp
#define outp prey_clipfile

#endif
