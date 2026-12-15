/*
   tokenlib.c - Token file parsing (3D Realms MACT library, P:\LIBMACT\tokenlib.c)
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef int boolean;

#define true  1
#define false 0

void   Error( char *error, ... );
void  *SafeMalloc( int size );
void   SafeFree( void *ptr );
int    LoadFile( char *filename, void **bufferptr );

#define MAXTOKEN        128
#define MAXTOKENFILES   20

typedef struct
   {
   char  filename[ MAXTOKEN ];
   char *data;    // guess
   char *ptr;     // guess
   char *end;     // guess
   int   line;
   int   ungot;   // guess
   } tokenfile_t;

static int          tokenlibrarycalled = false;
static tokenfile_t *tokenfiles[ MAXTOKENFILES ];
char                token[ MAXTOKEN ];

/*
==============
=
= TOKEN_GetLineNumber
=
==============
*/

int TOKEN_GetLineNumber
   (
   int tokenhandle
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_GetLineNumber: not a valid tokenhandle\n" );
      }

   return( tokenfiles[ tokenhandle ]->line );
   }

/*
==============
=
= TOKEN_Reset
=
==============
*/

void TOKEN_Reset
   (
   int tokenhandle
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_Reset: not a valid tokenhandle\n" );
      }

   tokenfiles[ tokenhandle ]->ptr   = tokenfiles[ tokenhandle ]->data;
   tokenfiles[ tokenhandle ]->line  = 1;
   tokenfiles[ tokenhandle ]->ungot = false;
   }

/*
==============
=
= SkipToEOL
=
==============
*/

boolean SkipToEOL
   (
   char **ptr,
   char *end
   )

   {
   while( **ptr != '\n' )
      {
      if ( *ptr >= end )
         {
         return( true );
         }
      ( *ptr )++;
      }

   return( false );
   }

/*
==============
=
= TOKEN_CheckOverflow
=
==============
*/

void TOKEN_CheckOverflow
   (
   int tokenhandle
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_CheckOverflow: not a valid tokenhandle\n" );
      }

   if ( tokenfiles[ tokenhandle ]->ptr >= tokenfiles[ tokenhandle ]->end )
      {
      Error( "End of token file reached prematurely reading %s\n",
         tokenfiles[ tokenhandle ]->filename );
      }
   }

/*
==============
=
= TOKEN_SkipWhiteSpace
=
==============
*/

void TOKEN_SkipWhiteSpace
   (
   int tokenhandle,
   boolean crossline
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_SkipWhiteSpace: not a valid tokenhandle\n" );
      }

   TOKEN_CheckOverflow( tokenhandle );

   while( *tokenfiles[ tokenhandle ]->ptr <= ' ' )
      {
      if ( *tokenfiles[ tokenhandle ]->ptr++ == '\n' )
         {
         if ( !crossline )
            {
            Error( "Line %i is incomplete\nin file %s\n",
               tokenfiles[ tokenhandle ]->line,
               tokenfiles[ tokenhandle ]->filename );
            }
         tokenfiles[ tokenhandle ]->line++;
         }
      TOKEN_CheckOverflow( tokenhandle );
      }
   }

/*
==============
=
= TOKEN_SkipNonToken
=
==============
*/

void TOKEN_SkipNonToken
   (
   int tokenhandle,
   boolean crossline
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_SkipNonToken: not a valid tokenhandle\n" );
      }

   while( 1 )
      {
      TOKEN_SkipWhiteSpace( tokenhandle, crossline );

      if ( *tokenfiles[ tokenhandle ]->ptr != ';' )
         {
         break;
         }

      SkipToEOL( &tokenfiles[ tokenhandle ]->ptr, tokenfiles[ tokenhandle ]->end );
      }
   }

/*
==============
=
= TOKEN_TokenAvailable
=
==============
*/

boolean TOKEN_TokenAvailable
   (
   int tokenhandle,
   boolean crossline
   )

   {
   char *ptr;

   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_TokenAvailable: not a valid tokenhandle\n" );
      }

   ptr = tokenfiles[ tokenhandle ]->ptr;
   if ( ptr >= tokenfiles[ tokenhandle ]->end )
      {
      return( false );
      }

   while( 1 )
      {
      while( *ptr <= ' ' )
         {
         if ( ( *ptr == '\n' ) && ( !crossline ) )
            {
            return( false );
            }

         ptr++;
         if ( ptr >= tokenfiles[ tokenhandle ]->end )
            {
            return( false );
            }
         }

      if ( *ptr == ';' )
         {
         if ( SkipToEOL( &ptr, tokenfiles[ tokenhandle ]->end ) == true )
            {
            return( false );
            }
         }
      else
         {
         return( true );
         }
      }
   }

/*
==============
=
= TOKEN_CommentAvailable
=
==============
*/

boolean TOKEN_CommentAvailable
   (
   int tokenhandle,
   boolean crossline
   )

   {
   char *ptr;

   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_CommentAvailable: not a valid tokenhandle\n" );
      }

   ptr = tokenfiles[ tokenhandle ]->ptr;
   if ( ptr >= tokenfiles[ tokenhandle ]->end )
      {
      return( false );
      }

   while( *ptr <= ' ' )
      {
      if ( ( *ptr == '\n' ) && ( !crossline ) )
         {
         return( false );
         }

      ptr++;
      if ( ptr >= tokenfiles[ tokenhandle ]->end )
         {
         return( false );
         }
      }

   return( true );
   }

/*
==============
=
= TOKEN_UnGet
=
==============
*/

void TOKEN_UnGet
   (
   int tokenhandle
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_UnGet: not a valid tokenhandle\n" );
      }

   tokenfiles[ tokenhandle ]->ungot = true;
   }

/*
==============
=
= TOKEN_Get
=
==============
*/

void TOKEN_Get
   (
   int tokenhandle,
   boolean crossline
   )

   {
   char *buf;

   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_Get: not a valid tokenhandle\n" );
      }

   if ( tokenfiles[ tokenhandle ]->ungot )
      {
      tokenfiles[ tokenhandle ]->ungot = false;
      return;
      }

   TOKEN_SkipNonToken( tokenhandle, crossline );

   buf = token;
   while( ( *tokenfiles[ tokenhandle ]->ptr > ' ' ) &&
      ( *tokenfiles[ tokenhandle ]->ptr != ';' ) )
      {
      *buf++ = *tokenfiles[ tokenhandle ]->ptr++;
      if ( tokenfiles[ tokenhandle ]->ptr == tokenfiles[ tokenhandle ]->end )
         {
         break;
         }

      if ( buf == &token[ MAXTOKEN ] )
         {
         Error( "Token too large on line %i\nin file %s\n",
            tokenfiles[ tokenhandle ]->line,
            tokenfiles[ tokenhandle ]->filename );
         }
      }

   *buf = 0;
   }

/*
==============
=
= TOKEN_GetLine
=
==============
*/

void TOKEN_GetLine
   (
   int tokenhandle,
   boolean crossline
   )

   {
   char *start;
   int   length;

   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_GetLine: not a valid tokenhandle\n" );
      }

   if ( tokenfiles[ tokenhandle ]->ungot )
      {
      tokenfiles[ tokenhandle ]->ungot = false;
      return;
      }

   TOKEN_SkipNonToken( tokenhandle, crossline );

   start = tokenfiles[ tokenhandle ]->ptr;
   SkipToEOL( &tokenfiles[ tokenhandle ]->ptr, tokenfiles[ tokenhandle ]->end );

   length = tokenfiles[ tokenhandle ]->ptr - start;
   if ( length < MAXTOKEN )
      {
      memcpy( token, start, length );
      token[ length ] = 0;
      }
   else
      {
      Error( "Token too large on line %i\nin file %s\n",
         tokenfiles[ tokenhandle ]->line,
         tokenfiles[ tokenhandle ]->filename );
      }
   }

/*
==============
=
= TOKEN_GetRaw
=
==============
*/

void TOKEN_GetRaw
   (
   int tokenhandle
   )

   {
   char *start;
   int   length;

   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_GetRaw: not a valid tokenhandle\n" );
      }

   TOKEN_SkipWhiteSpace( tokenhandle, true );

   start = tokenfiles[ tokenhandle ]->ptr;
   SkipToEOL( &tokenfiles[ tokenhandle ]->ptr, tokenfiles[ tokenhandle ]->end );

   length = tokenfiles[ tokenhandle ]->ptr - start;
   if ( length < MAXTOKEN )
      {
      memset( token, 0, sizeof( token ) );
      memcpy( token, start, length + 1 );
      }
   else
      {
      Error( "Token too large on line %i\nin file %s\n",
         tokenfiles[ tokenhandle ]->line,
         tokenfiles[ tokenhandle ]->filename );
      }
   }

/*
==============
=
= TOKEN_GetSpecific
=
==============
*/

void TOKEN_GetSpecific
   (
   int tokenhandle,
   char *string
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_GetSpecific: not a valid tokenhandle\n" );
      }

   do
      {
      TOKEN_Get( tokenhandle, true );
      }
   while( strcmp( token, string ) );
   }

/*
==============
=
= TOKEN_GetInteger
=
==============
*/

void TOKEN_GetInteger
   (
   int tokenhandle,
   int *number,
   boolean crossline
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_GetInteger: not a valid tokenhandle\n" );
      }

   TOKEN_Get( tokenhandle, crossline );
   *number = atoi( token );
   }

/*
==============
=
= TOKEN_GetDouble
=
==============
*/

void TOKEN_GetDouble
   (
   int tokenhandle,
   double *number,
   boolean crossline
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_GetDouble: not a valid tokenhandle\n" );
      }

   TOKEN_Get( tokenhandle, crossline );
   *number = strtod( token, NULL );
   }

/*
==============
=
= TOKEN_LinesInFile
=
==============
*/

int TOKEN_LinesInFile
   (
   int tokenhandle
   )

   {
   tokenfile_t save;
   int         lines;

   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      Error( "TOKEN_LinesInFile: not a valid tokenhandle\n" );
      }

   memcpy( &save, tokenfiles[ tokenhandle ], sizeof( tokenfile_t ) );

   lines = 0;
   TOKEN_Reset( tokenhandle );
   while( TOKEN_TokenAvailable( tokenhandle, true ) )
      {
      TOKEN_GetLine( tokenhandle, true );
      lines++;
      }

   memcpy( tokenfiles[ tokenhandle ], &save, sizeof( tokenfile_t ) );

   return( lines );
   }

/*
==============
=
= TOKEN_New
=
==============
*/

int TOKEN_New
   (
   void
   )

   {
   int i;

   if ( !tokenlibrarycalled )
      {
      tokenlibrarycalled = true;
      memset( tokenfiles, 0, sizeof( tokenfiles ) );
      }

   i = 0;
   while( i < MAXTOKENFILES )
      {
      if ( tokenfiles[ i ] == NULL )
         {
         tokenfiles[ i ] = SafeMalloc( sizeof( tokenfile_t ) );
         return( i );
         }
      i++;
      }

   Error( "TOKEN_New: No free token file slots available\n" );
   return( -1 );
   }

/*
==============
=
= TOKEN_Free
=
==============
*/

void TOKEN_Free
   (
   int tokenhandle
   )

   {
   if ( tokenfiles[ tokenhandle ] == NULL )
      {
      return;
      }

   if ( tokenfiles[ tokenhandle ]->data )
      {
      SafeFree( tokenfiles[ tokenhandle ]->data );
      }

   SafeFree( tokenfiles[ tokenhandle ] );
   tokenfiles[ tokenhandle ] = NULL;
   }

/*
==============
=
= TOKEN_Parse
=
==============
*/

int TOKEN_Parse
   (
   char *data,
   int length,
   char *filename
   )

   {
   int handle;

   handle = TOKEN_New();

   tokenfiles[ handle ]->data = SafeMalloc( length );
   memcpy( tokenfiles[ handle ]->data, data, length );

   TOKEN_Reset( handle );
   tokenfiles[ handle ]->end = tokenfiles[ handle ]->ptr + length;
   strcpy( tokenfiles[ handle ]->filename, filename );

   return( handle );
   }

/*
==============
=
= TOKEN_Load
=
==============
*/

int TOKEN_Load
   (
   char *filename
   )

   {
   char *buffer;
   int   length;
   int   handle;

   length = LoadFile( filename, ( void ** )&buffer );
   handle = TOKEN_Parse( buffer, length, filename );
   SafeFree( buffer );

   return( handle );
   }
