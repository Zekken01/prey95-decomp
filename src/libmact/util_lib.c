//-------------------------------------------------------------------------
// util_lib.c - general utility routines
//-------------------------------------------------------------------------

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>

typedef unsigned char byte;
typedef short int16;
typedef long int32;
typedef int boolean;

#define false 0
#define true  1

void ShutDown( void );

extern int    _argc;
extern char **_argv;

static char   *Base;
static int32 ( *Comp )( char *, char * );
static int32  Width;
static void  ( *Switch )( char *, char * );

/*
=================
=
= Error
=
= For abnormal program terminations
=
=================
*/

void Error
   (
   char *error,
   ...
   )

   {
   va_list argptr;
   static boolean inerror = false;

   if ( inerror )
      {
      return;
      }

   inerror = true;

   ShutDown();

   va_start( argptr, error );
   vprintf( error, argptr );
   va_end( argptr );
   printf( "\n" );

   exit( 1 );
   }

/*
=================
=
= CheckParm
=
= Checks for the given parameter in the program's command line arguments
=
= Returns the argument number (1 to argc-1) or 0 if not present
=
=================
*/

byte CheckParm
   (
   char *check
   )

   {
   byte i;
   char *parm;
   char tempstring[ 128 ];
   char delims[ 4 ] = "\\-/";

   for ( i = 1; i < _argc; i++ )
      {
      strcpy( tempstring, _argv[ i ] );
      parm = strtok( tempstring, delims );
      if ( parm == NULL )
         {
         continue;
         }

      if ( !stricmp( check, parm ) )
         {
         return( i );
         }
      }

   return( 0 );
   }

/*
=============================================================================

                  PARSING STUFF

=============================================================================
*/

/*
=================
=
= ParseHex
=
=================
*/

int32 ParseHex
   (
   char *hex
   )

   {
   char  *str;
   int32 num;

   num = 0;
   str = hex;

   while ( *str )
      {
      num <<= 4;
      if ( ( *str >= '0' ) && ( *str <= '9' ) )
         {
         num += *str - '0';
         }
      else if ( ( *str >= 'a' ) && ( *str <= 'f' ) )
         {
         num += *str - 'a' + 10;
         }
      else if ( ( *str >= 'A' ) && ( *str <= 'F' ) )
         {
         num += *str - 'A' + 10;
         }
      else
         {
         Error( "Bad hex number: %s", hex );
         }
      str++;
      }

   return( num );
   }

/*
=================
=
= ParseNum
=
=================
*/

int32 ParseNum
   (
   char *str
   )

   {
   if ( str[ 0 ] == '$' )
      {
      return( ParseHex( str + 1 ) );
      }
   if ( ( str[ 0 ] == '0' ) && ( str[ 1 ] == 'x' ) )
      {
      return( ParseHex( str + 2 ) );
      }
   return( atol( str ) );
   }

int16 MotoShort
   (
   int16 l
   )

   {
   byte b1, b2;

   b1 = l & 255;
   b2 = ( l >> 8 ) & 255;

   return( ( b1 << 8 ) + b2 );
   }

int16 IntelShort
   (
   int16 l
   )

   {
   return( l );
   }

int32 MotoLong
   (
   int32 l
   )

   {
   byte b1, b2, b3, b4;

   b1 = l & 255;
   b2 = ( l >> 8 ) & 255;
   b3 = ( l >> 16 ) & 255;
   b4 = ( l >> 24 ) & 255;

   return( ( ( int32 )b1 << 24 ) + ( ( int32 )b2 << 16 ) + ( ( int32 )b3 << 8 ) + b4 );
   }

int32 IntelLong
   (
   int32 l
   )

   {
   return( l );
   }

/*
=================
=
= HeapSort
=
=================
*/

static void newsift_down( int32 L, int32 U );

void HeapSort
   (
   char  *base,
   int32 nel,
   int32 width,
   int32 ( *compare )( char *, char * ),
   void  ( *switcher )( char *, char * )
   )

   {
   static int32 i;
   static int32 n;
   static int32 l;

   Width = width;
   Comp = compare;
   Switch = switcher;
   n = nel * width;
   Base = base - width;
   for ( i = ( ( n / width ) / 2 ) * width; i >= Width; i -= Width )
      newsift_down( i, n );
   l = Width * 2;
   for ( i = n; i >= l; )
      {
      Switch( base, Base + i );
      newsift_down( Width, i -= Width );
      }
   }

static void newsift_down
   (
   int32 L,
   int32 U
   )

   {
   int32 c;

   while ( 1 )
      {
      c = L + L;
      if ( c > U )
         {
         break;
         }

      if ( ( c + Width <= U ) && ( Comp( Base + c + Width, Base + c ) > 0 ) )
         {
         c += Width;
         }

      if ( Comp( Base + L, Base + c ) >= 0 )
         {
         break;
         }

      Switch( Base + L, Base + c );
      L = c;
      }
   }

void *SafeMalloc
   (
   int32 size
   )

   {
   void *ptr;

   ptr = malloc( size );
   if ( !ptr )
      {
      Error( "SafeMalloc failure for %lu bytes", size );
      }

   return( ptr );
   }

void SafeRealloc
   (
   void **x,
   int32 size
   )

   {
   *x = realloc( *x, size );
   if ( *x == NULL )
      {
      Error( "SafeRealloc failure for %ld bytes", size );
      }
   }

void SafeFree
   (
   void *ptr
   )

   {
   if ( ptr == NULL )
      {
      Error( "SafeFree : Tried to free a freed pointer\n" );
      }

   free( ptr );
   }
