#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>

typedef unsigned char byte;

typedef struct
   {
   byte height;
   byte width[ 255 ];
   } font_t; // guess

typedef struct message_s
   {
   int time;
   struct message_s *next;
   struct message_s *prev;
   } message_t; // guess

typedef struct inputline_s
   {
   char *text;
   struct inputline_s *next;
   struct inputline_s *prev;
   } inputline_t; // guess

typedef struct
   {
   byte        *buffer;
   int          x;
   int          y;
   int          width;
   int          height;
   int          left;
   int          right;
   int          top;
   int          bottom;
   int          cursortime;
   int          cursorstate;
   byte         backcolor;
   byte         forecolor;
   byte         inputpos;
   char         input[ 80 ];
   byte         pad;          // guess: alignment
   int          inputx;
   int          inputy;
   int          nummessages;
   int          maxmessages;
   int          lasttime;
   message_t   *messages;
   inputline_t *inputs;
   inputline_t *currentinput;
   font_t      *font;
   } cliframe_t; // guess

#define CLI_LONG    0
#define CLI_STRING  1
#define CLI_BOOLEAN 2
#define CLI_DOUBLE  3

extern int _cellvis;
extern int _volume_render;
extern int _mipmap;
extern int _ftob;
extern int _shading;
extern byte egacolor[ 16 ];

int  SafeFileExists( char *filename );
int  SCRIPT_Load( char *filename );
void SCRIPT_Save( int scripthandle, char *filename );
void SCRIPT_Free( int scripthandle );

void CLI_AddVariable( int type, char *name, void *ptr );
void CLIUTIL_ReadVariables( int scripthandle, cliframe_t *frame );
void CLIUTIL_WriteVariables( int scripthandle );
void CLI_MessageString( cliframe_t *frame, char *string );
void CLI_UpdateFrame( cliframe_t *frame, int time );
int  CLI_Active( void );
void CLI_DisplayMessages( cliframe_t *frame, byte *buffer );
void CLIUTIL_Startup( byte *palette, int timerrate );
void CLIUTIL_ShutDown( void );
cliframe_t *CLI_CreateFrame( int width, int height, byte backcolor, byte forecolor,
   int top, int bottom, int left, int right, font_t *font );
void CLI_DeleteFrame( cliframe_t *frame );
void CLI_Disable( void );

int clistarted = 0;
int float_precision = 0;
int videosize = 1;
int videotype = 0;
int blockshading = 0;

cliframe_t *preyframe;
int cliscripthandle;

void CLI_ReadSetup( void );

/*
===================
=
= CLI_Setup
=
===================
*/

void CLI_Setup( void )
   {
   CLI_AddVariable( CLI_BOOLEAN, "precision", &float_precision );
   CLI_AddVariable( CLI_BOOLEAN, "cellvis", &_cellvis );
   CLI_AddVariable( CLI_BOOLEAN, "volumerender", &_volume_render );
   CLI_AddVariable( CLI_BOOLEAN, "mipmap", &_mipmap );
   CLI_AddVariable( CLI_BOOLEAN, "span", &_ftob );
   CLI_AddVariable( CLI_BOOLEAN, "shading", &_shading );
   CLI_AddVariable( CLI_BOOLEAN, "blockshading", &blockshading );
   CLI_AddVariable( CLI_LONG, "videosize", &videosize );
   CLI_AddVariable( CLI_LONG, "videotype", &videotype );
   CLI_ReadSetup();
   }

/*
===================
=
= CLI_ReadSetup
=
===================
*/

void CLI_ReadSetup( void )
   {
   if ( SafeFileExists( "prey.cfg" ) )
      {
      cliscripthandle = SCRIPT_Load( "prey.cfg" );
      CLIUTIL_ReadVariables( cliscripthandle, preyframe );
      }
   }

/*
===================
=
= CLI_WriteSetup
=
===================
*/

void CLI_WriteSetup( void )
   {
   CLIUTIL_WriteVariables( cliscripthandle );
   SCRIPT_Save( cliscripthandle, "prey.cfg" );
   SCRIPT_Free( cliscripthandle );
   }

/*
===================
=
= CLI_printf
=
===================
*/

void CLI_printf( char *format, ... )
   {
   va_list argptr;
   char    text[ 512 ];
   int     length;

   if ( !clistarted )
      {
      va_start( argptr, format );
      vprintf( format, argptr );
      va_end( argptr );
      fflush( stdout );
      return;
      }

   va_start( argptr, format );
   vsprintf( text, format, argptr );
   va_end( argptr );
   length = strlen( text );
   if ( text[ length - 1 ] != '\n' )
      {
      text[ length ] = '\n';
      text[ length + 1 ] = 0;
      }
   CLI_MessageString( preyframe, text );
   }

/*
===================
=
= CLI_Update
=
===================
*/

void CLI_Update( byte *buffer, int time )
   {
   CLI_UpdateFrame( preyframe, time );
   if ( CLI_Active() )
      {
      memcpy( buffer, preyframe->buffer, preyframe->width * preyframe->height );
      }
   else
      {
      CLI_DisplayMessages( preyframe, buffer );
      }
   }

/*
===================
=
= CLI_Startup
=
===================
*/

void CLI_Startup( byte *palette, int timerrate, font_t *font )
   {
   if ( clistarted )
      return;
   clistarted = 1;
   CLIUTIL_Startup( palette, timerrate );
   preyframe = CLI_CreateFrame( 320, 121, egacolor[ 0 ], egacolor[ 7 ], 0, 120, 0, 319, font );
   CLI_Disable();
   CLI_Setup();
   }

/*
===================
=
= CLI_Shutdown
=
===================
*/

void CLI_Shutdown( void )
   {
   if ( !clistarted )
      return;
   clistarted = 0;
   CLI_WriteSetup();
   CLI_DeleteFrame( preyframe );
   CLIUTIL_ShutDown();
   }
