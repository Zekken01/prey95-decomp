#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>

#include "cli.h"

int clistarted = 0;
int float_precision = 0;
int videosize = 1;
int videotype = 0;
int blockshading = 0;

cliframe_t *preyframe;
int cliscripthandle;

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
void CLI_printf( char *format, ... ) {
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
