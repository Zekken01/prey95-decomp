/*
   file_lib.c - File routines (3D Realms MACT library, P:\LIBMACT\file_lib.c)
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <io.h>
#include <dos.h>
#include <direct.h>
#include <sys\types.h>
#include <sys\stat.h>

typedef int boolean;
typedef unsigned char byte;

#define true  1
#define false 0

void   Error( char *error, ... );
void  *SafeMalloc( int size );
void   SafeFree( void *ptr );

enum
   {
   filetype_binary,
   filetype_text
   };

#define MAXFILENAMES    20
#define MAXIOSIZE       0x7fff
#define MAXDIRNAME      8

static char   *FileNames[ MAXFILENAMES ] = { NULL };
static boolean SoftwareErrorStarted = false;
static int     SoftwareErrorHandle = 0;

/*
==============
=
= SafeOpen
=
==============
*/

int SafeOpen
   (
   char *filename,
   int mode,
   int sharemode
   )

   {
   int handle;

   if ( mode & O_CREAT )
      {
      handle = open( filename, mode, sharemode );
      }
   else
      {
      handle = open( filename, mode );
      }

   if ( handle == -1 )
      {
      Error( "Error opening %s: %s\n", filename, strerror( errno ) );
      }

   if ( handle < MAXFILENAMES )
      {
      if ( FileNames[ handle ] != NULL )
         {
         SafeFree( FileNames[ handle ] );
         }
      FileNames[ handle ] = SafeMalloc( strlen( filename ) + 1 );
      strcpy( FileNames[ handle ], filename );
      }

   return( handle );
   }

/*
==============
=
= SafeOpenWrite
=
==============
*/

int SafeOpenWrite
   (
   char *filename,
   int filetype
   )

   {
   if ( filetype == filetype_binary )
      {
      return( SafeOpen( filename, O_RDWR | O_BINARY | O_CREAT | O_TRUNC,
         S_IREAD | S_IWRITE ) );
      }
   else if ( filetype == filetype_text )
      {
      return( SafeOpen( filename, O_RDWR | O_TEXT | O_CREAT | O_TRUNC,
         S_IREAD | S_IWRITE ) );
      }

   Error( "SafeOpenWrite: Illegal filetype specified" );
   return( -1 );
   }

/*
==============
=
= SafeOpenRead
=
==============
*/

int SafeOpenRead
   (
   char *filename,
   int filetype
   )

   {
   if ( filetype == filetype_binary )
      {
      return( SafeOpen( filename, O_RDONLY | O_BINARY, 0 ) );
      }
   else if ( filetype == filetype_text )
      {
      return( SafeOpen( filename, O_RDONLY | O_TEXT, 0 ) );
      }

   Error( "SafeOpenRead: Illegal filetype specified" );
   return( -1 );
   }

/*
==============
=
= SafeOpenAppend
=
==============
*/

int SafeOpenAppend
   (
   char *filename,
   int filetype
   )

   {
   if ( filetype == filetype_binary )
      {
      return( SafeOpen( filename, O_RDWR | O_BINARY | O_CREAT | O_APPEND,
         S_IREAD | S_IWRITE ) );
      }
   else if ( filetype == filetype_text )
      {
      return( SafeOpen( filename, O_RDWR | O_TEXT | O_CREAT | O_APPEND,
         S_IREAD | S_IWRITE ) );
      }

   Error( "SafeOpenAppend: Illegal filetype specified" );
   return( -1 );
   }

/*
==============
=
= SafeClose
=
==============
*/

void SafeClose
   (
   int handle
   )

   {
   if ( close( handle ) )
      {
      if ( handle < MAXFILENAMES )
         {
         Error( "Unable to close file %s\n", FileNames[ handle ] );
         }
      else
         {
         Error( "Unable to close file\n" );
         }
      return;
      }

   if ( handle < MAXFILENAMES )
      {
      SafeFree( FileNames[ handle ] );
      FileNames[ handle ] = NULL;
      }
   }

/*
==============
=
= SafeFileExists
=
==============
*/

boolean SafeFileExists
   (
   char *filename
   )

   {
   return( access( filename, F_OK ) == 0 );
   }

/*
==============
=
= SafeFileLength
=
==============
*/

int SafeFileLength
   (
   int handle
   )

   {
   return( filelength( handle ) );
   }

/*
==============
=
= SafeRead
=
==============
*/

void SafeRead
   (
   int handle,
   void *buffer,
   int count
   )

   {
   unsigned iocount;

   while( count )
      {
      iocount = count > MAXIOSIZE ? MAXIOSIZE : count;
      if ( read( handle, buffer, iocount ) != iocount )
         {
         Error( "File read failure %s reading %ld bytes from file %s",
            strerror( errno ), count, FileNames[ handle ] );
         }
      buffer = ( void * )( ( byte * )buffer + iocount );
      count -= iocount;
      }
   }

/*
==============
=
= SafeWrite
=
==============
*/

void SafeWrite
   (
   int handle,
   void *buffer,
   int count
   )

   {
   unsigned iocount;

   while( count )
      {
      iocount = count > MAXIOSIZE ? MAXIOSIZE : count;
      if ( write( handle, buffer, iocount ) != iocount )
         {
         Error( "File write failure %s writing %ld bytes to file %s",
            strerror( errno ), count, FileNames[ handle ] );
         }
      buffer = ( void * )( ( byte * )buffer + iocount );
      count -= iocount;
      }
   }

/*
==============
=
= LoadFile
=
==============
*/

int LoadFile
   (
   char *filename,
   void **bufferptr
   )

   {
   int handle;
   int length;

   handle = SafeOpenRead( filename, filetype_binary );
   length = SafeFileLength( handle );
   *bufferptr = SafeMalloc( length );
   SafeRead( handle, *bufferptr, length );
   SafeClose( handle );

   return( length );
   }

/*
==============
=
= SaveFile
=
==============
*/

void SaveFile
   (
   char *filename,
   void *buffer,
   int count
   )

   {
   int handle;

   handle = SafeOpenWrite( filename, filetype_binary );
   SafeWrite( handle, buffer, count );
   SafeClose( handle );
   }

/*
==============
=
= GetPathFromEnvironment
=
==============
*/

void GetPathFromEnvironment
   (
   char *fullname,
   const char *envname,
   const char *filename
   )

   {
   char *path;

   path = getenv( envname );
   if ( path != NULL )
      {
      strcpy( fullname, path );
      if ( fullname[ strlen( fullname ) ] != '\\' )
         {
         strcat( fullname, "\\\0" );
         }
      strcat( fullname, filename );
      }
   else
      {
      strcpy( fullname, filename );
      }
   }

/*
==============
=
= DefaultExtension
=
==============
*/

void DefaultExtension
   (
   char *path,
   char *extension
   )

   {
   char *src;

   //
   // if path doesn't have a .EXT, append extension
   // (extension should include the .)
   //
   src = path + strlen( path ) - 1;

   while( ( *src != '\\' ) && ( src != path ) )
      {
      if ( *src == '.' )
         {
         return;                 // it has an extension
         }
      src--;
      }

   strcat( path, extension );
   }

/*
==============
=
= DefaultPath
=
==============
*/

void DefaultPath
   (
   char *path,
   char *basepath
   )

   {
   char temp[ 128 ];

   if ( path[ 0 ] == '\\' )
      {
      return;                   // absolute path location
      }

   strcpy( temp, path );
   strcpy( path, basepath );
   strcat( path, temp );
   }

/*
==============
=
= ExtractFileBase
=
==============
*/

void ExtractFileBase
   (
   char *path,
   char *dest
   )

   {
   char *src;
   int   length;

   src = path + strlen( path ) - 1;

   //
   // back up until a \ or the start
   //
   while( ( src != path ) && ( *( src - 1 ) != '\\' ) )
      {
      src--;
      }

   //
   // copy up to eight characters
   //
   memset( dest, 0, 8 );
   length = 0;
   while( ( *src ) && ( *src != '.' ) )
      {
      if ( ++length == 9 )
         {
         Error( "Filename base of %s > 8 chars", path );
         }
      *dest++ = tolower( *src++ );
      }
   }

/*
==============
=
= GetExtension
=
==============
*/

boolean GetExtension
   (
   char *filename,
   char *base
   )

   {
   char *src;

   src = filename + strlen( filename ) - 1;

   while( ( src != filename ) && ( *( src - 1 ) != '.' ) )
      {
      src--;
      }

   if ( src == filename )
      {
      return( false );
      }

   strcpy( base, src );

   return( true );
   }

/*
==============
=
= SetExtension
=
==============
*/

void SetExtension
   (
   char *filename,
   const char *extension
   )

   {
   char *src;

   src = filename + strlen( filename ) - 1;

   while( ( src != filename ) && ( *( src - 1 ) != '.' ) )
      {
      src--;
      }

   src--;
   *src = 0;
   strcat( src, extension );
   }

/*
==============
=
= GetPath
=
==============
*/

const char *GetPath
   (
   const char *path,
   char *dir
   )

   {
   boolean done;
   int     cnt;

   done = false;
   cnt  = 0;

   if ( *path == '\\' )
      {
      path++;
      }

   while( !done )
      {
      *dir = *path;
      cnt++;
      if ( cnt > MAXDIRNAME )
         {
         Error( "ERROR : Directory name can only be %d characters long.\n",
            MAXDIRNAME );
         }

      path++;
      dir++;

      if ( ( *path == ( char )'\\' ) || ( *path == ( char )0 ) )
         {
         done = true;
         }
      }

   *dir = 0;

   return( path );
   }

/*
==============
=
= ChangeDirectory
=
==============
*/


boolean ChangeDirectory
   (
   char *path
   )

   {
   char        dir[ MAXDIRNAME + 1 ];
   const char *ptr;
   char       *d;              // guess

   ptr = path;
   d = dir;
   memset( dir, 0, MAXDIRNAME + 1 );

   if ( path[ 1 ] == ':' )
      {
      dir[ 0 ] = path[ 0 ];
      ptr = &path[ 1 ];
      d++;
      *d = *ptr++;
      if ( !ChangeDrive( dir ) )
         {
         return( false );
         }
      }

   if ( *ptr == '\\' )
      {
      chdir( "\\" );
      ptr++;
      }

   d = dir;
   while( *ptr )
      {
      ptr = GetPath( ptr, d );
      if ( chdir( d ) == -1 )
         {
         return( false );
         }
      }

   return( true );
   }

/*
==============
=
= ChangeDrive
=
==============
*/

boolean ChangeDrive
   (
   char *drive
   )

   {
   unsigned drv;
   unsigned total;
   unsigned newdrv;

   drv = toupper( *drive ) - 'A' + 1;

   _dos_setdrive( drv, &total );
   _dos_getdrive( &newdrv );

   if ( drv == newdrv )
      {
      return( true );
      }
   else
      {
      return( false );
      }
   }

/*
==============
=
= OpenSoftwareError
=
==============
*/

static void OpenSoftwareError
   (
   void
   )

   {
   if ( !SoftwareErrorStarted )
      {
      SoftwareErrorHandle = SafeOpenWrite( "ERROR.TXT", filetype_text );
      SoftwareErrorStarted = true;
      }
   else
      {
      SoftwareErrorHandle = SafeOpenAppend( "ERROR.TXT", filetype_text );
      }
   }

/*
==============
=
= CloseSoftwareError
=
==============
*/

static void CloseSoftwareError
   (
   void
   )

   {
   SafeClose( SoftwareErrorHandle );
   }

/*
==============
=
= SoftwareError
=
==============
*/

void SoftwareError
   (
   char *error,
   ...
   )

   {
   char    buf[ 400 ];
   va_list argptr;

   va_start( argptr, error );
   vsprintf( buf, error, argptr );
   va_end( argptr );

   OpenSoftwareError();
   SafeWrite( SoftwareErrorHandle, buf, strlen( buf ) );
   CloseSoftwareError();
   }
