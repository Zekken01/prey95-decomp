#include <stdio.h>
#include <stdlib.h>

#define MAXSCREENHEIGHT 200   // guess
#define SPANCACHESIZE   100000 // guess

typedef struct span_s
   {
   int startx;
   int endx;
   struct span_s *next;
   struct span_s *prev;
   } span_t; // guess

void Error( char *error, ... );
void *SafeMalloc( int size );
void SafeFree( void *ptr );

extern void ( *_span_function )( int x1, int y, int x2, int z );

static int spanbufferstarted = 0;
static span_t *spanbuffer[ MAXSCREENHEIGHT ];
static span_t *spannodeptr;
static span_t *spancache;

/*
===================
=
= GetSpan
=
===================
*/

span_t *GetSpan( void )
   {
   if ( ( span_t * )( ( char * )spancache + SPANCACHESIZE ) <= spannodeptr )
      Error( "SPAN: Depleted Span Cache\n" );
   return( spannodeptr++ );
   }

/*
===================
=
= InitSpanBuffer
=
===================
*/

void ResetSpanBuffer( void );

void InitSpanBuffer( void )
   {
   int i;
   span_t *s;

   if ( spanbufferstarted )
      {
      ResetSpanBuffer();
      return;
      }
   spanbufferstarted = 1;
   spancache = SafeMalloc( SPANCACHESIZE );
   for ( i = 0; i < MAXSCREENHEIGHT; i++ )
      {
      s = spanbuffer[ i ] = SafeMalloc( sizeof( span_t ) );
      s->startx = -2;
      s->next = s->prev = s;
      spanbuffer[ i ]->endx = -2;
      }
   }

/*
===================
=
= FreeSpanBuffer
=
===================
*/

void FreeSpanBuffer( void )
   {
   int i;

   if ( spanbufferstarted == 0 )
      return;
   spanbufferstarted = 0;
   for ( i = 0; i < MAXSCREENHEIGHT; i++ )
      {
      SafeFree( spanbuffer[ i ] );
      }
   SafeFree( spancache );
   }

/*
===================
=
= ResetSpanBuffer
=
===================
*/

void ResetSpanBuffer( void )
   {
   int i;

   spannodeptr = spancache;
   for ( i = 0; i < MAXSCREENHEIGHT; i++ )
      {
      spanbuffer[ i ]->prev = spanbuffer[ i ];
      spanbuffer[ i ]->next = spanbuffer[ i ];
      }
   }

/*
===================
=
= SpanDepth
=
===================
*/

int SpanDepth( span_t *head )
   {
   span_t *s;
   int depth;
   int lastx;

   lastx = -2;
   depth = 0;
   for ( s = head->next; s != head; s = s->next )
      {
      printf( "span%ld startx=%ld endx=%ld\n", depth, s->startx, s->endx );
      depth++;
      if ( s->startx == lastx + 1 )
         Error( "Non-merged span\n" );
      lastx = s->endx;
      }
   return( depth );
   }

/*
===================
=
= AddSpan
=
===================
*/

void AddSpan( int x1, int y, int x2, int z )
   {
   span_t *head;
   span_t *s;
   span_t *newspan;
   int sx;
   int ex;
   int startx;
   span_t *next;

   sx = x1 >> 16;
   ex = x2 >> 16;
   head = spanbuffer[ y >> 16 ];
   startx = sx;
   newspan = NULL;
   for ( s = head->next; s != head; s = s->next )
      {
      if ( sx < s->startx )
         {
         newspan = GetSpan();
         newspan->next = s;
         newspan->prev = s->prev;
         s->prev->next = newspan;
         s->prev = newspan;
         newspan->startx = sx;
         break;
         }
      if ( sx <= s->endx + 1 )
         {
         if ( ex <= s->endx )
            return;
         newspan = s;
         sx = s->endx + 1;
         break;
         }
      }

   if ( newspan == NULL )
      {
      newspan = GetSpan();
      newspan->next = head;
      newspan->prev = head->prev;
      head->prev->next = newspan;
      head->prev = newspan;
      newspan->startx = sx;
      newspan->endx = ex;
      _span_function( x1, y, x2, z );
      return;
      }

   for ( s = newspan->next; s != head; s = next )
      {
      if ( s->startx - 1 > ex )
         {
         newspan->endx = ex;
         if ( sx == startx )
            _span_function( x1, y, x2, z );
         else
            _span_function( sx << 16, y, x2, z );
         return;
         }
      if ( ex <= s->endx )
         {
         if ( sx == startx )
            _span_function( x1, y, ( s->startx - 1 ) << 16, y );
         else
            _span_function( sx << 16, y, ( s->startx - 1 ) << 16, y );
         newspan->endx = s->endx;
         s->prev->next = s->next;
         s->next->prev = s->prev;
         s->next = s;
         s->prev = s;
         return;
         }
      if ( sx == startx )
         _span_function( x1, y, ( s->startx - 1 ) << 16, y );
      else
         _span_function( sx << 16, y, ( s->startx - 1 ) << 16, y );
      next = s->next;
      sx = s->endx + 1;
      s->prev->next = s->next;
      s->next->prev = s->prev;
      s->next = s;
      s->prev = s;
      }
   _span_function( sx << 16, y, x2, z );
   newspan->endx = ex;
   }
