#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>

typedef unsigned char byte;

typedef struct
   {
   byte  height;
   byte  width[ 256 ];
   byte  pad;       // guess: alignment
   short offset[ 256 ];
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

typedef struct cvar_s
   {
   int   type;
   char *name;
   void *ptr;
   struct cvar_s *next;
   struct cvar_s *prev;
   } cvar_t; // guess

typedef struct
   {
   char *name;
   void ( *function )( cliframe_t *frame );
   } clicommand_t; // guess

#define CLI_LONG    0
#define CLI_STRING  1
#define CLI_BOOLEAN 2
#define CLI_DOUBLE  3

#define MAXDEMOSIZE   300000 // guess
#define MAXINPUTLINES 32     // guess
#define MESSAGETIME   500    // guess
#define CURSORTIME    500    // guess
#define DEBUGMESSAGES 0      // guess

#define sc_UpArrow    0x5a // guess
#define sc_DownArrow  0x5b // guess
#define sc_LeftArrow  0x5c // guess
#define sc_RightArrow 0x5d // guess
#define sc_Delete     0x5f // guess
#define sc_Home       0x61 // guess
#define sc_End        0x62 // guess

typedef struct
   {
   double r;
   double g;
   double b;
   } colorrgb_t; // guess

extern int   demorecording;
extern int   demoplayback;
extern byte *demoptr;
extern byte *demoend;
extern byte  egacolor[ 16 ];
extern char  token[];

void  Error( char *error, ... );
void *SafeMalloc( int size );
void  SafeFree( void *ptr );
int   SafeFileExists( char *filename );
void  SaveFile( char *filename, void *buffer, int count );
int   LoadFile( char *filename, void **buffer );
void  LoadPreyMap( char *filename );

int   TOKEN_Parse( char *text, int length, char *name );
int   TOKEN_TokenAvailable( int tokenhandle, int crossline );
void  TOKEN_Get( int tokenhandle, int crossline );
void  TOKEN_Free( int tokenhandle );

void  SCRIPT_GetNumber( int scripthandle, char *sectionname, char *entryname, int *number );
void  SCRIPT_GetString( int scripthandle, char *sectionname, char *entryname, char *dest );
void  SCRIPT_GetDouble( int scripthandle, char *sectionname, char *entryname, double *number );
void  SCRIPT_PutNumber( int scripthandle, char *sectionname, char *entryname, int number,
         int hexadecimal, int defaultvalue );
void  SCRIPT_PutString( int scripthandle, char *sectionname, char *entryname, char *string );
void  SCRIPT_PutDouble( int scripthandle, char *sectionname, char *entryname, double number,
         int defaultvalue );

void  CMAP_CalculateColorMap( byte *colormap, byte *palette, byte numshades, colorrgb_t *color,
         byte a, byte b, byte c, byte d, byte e, int f );
void  CMAP_FindEGAColors( byte *palette );

int   KB_KeyWaiting( void );
byte  KB_Getch( void );

void CLI_RecordCommand( cliframe_t *frame );
void CLI_SaveCommand( cliframe_t *frame );
void CLI_PlayCommand( cliframe_t *frame );
void CLI_SetCommand( cliframe_t *frame );
void CLI_PrintCommand( cliframe_t *frame );
void CLI_LoadCommand( cliframe_t *frame );
void CLI_HelpCommand( cliframe_t *frame );
void CLI_PrintVariable( cliframe_t *frame, cvar_t *var );
void CLI_ScrollFrame( cliframe_t *frame, int lines );
void CLI_NextLine( cliframe_t *frame, font_t *font );
int  CLI_DrawString( font_t *font, cliframe_t *frame, char *string, int erase );
void CLI_DrawPrompt( cliframe_t *frame, int erase );
void CLI_AddInputNode( cliframe_t *frame );
void CLI_DrawInput( cliframe_t *frame, int erase, int cursor );
void CLI_UpdateDisplay( cliframe_t *frame, int time );
void CLI_ClearDisplay( cliframe_t *frame );
void CLIUTIL_printf( cliframe_t *frame, char *format, ... );

int clisystemstarted = 0;
int linecounter = 0;
int cliactive = 0;

clicommand_t commands[] =
   {
      { "set",    CLI_SetCommand },
      { "print",  CLI_PrintCommand },
      { "help",   CLI_HelpCommand },
      { "load",   CLI_LoadCommand },
      { "record", CLI_RecordCommand },
      { "play",   CLI_PlayCommand },
      { "save",   CLI_SaveCommand },
      { NULL,     NULL }
   };

byte   *demobuffer;
cvar_t *vars;
int     ticmultiplier;
int     tokenhandle;
static byte *colormap;

/*
===================
=
= CLI_RecordCommand
=
===================
*/

void CLI_RecordCommand( cliframe_t *frame )
   {
   CLI_NextLine( frame, frame->font );
   if ( demorecording || demoplayback )
      SafeFree( demobuffer );
   demorecording = 1;
   demoplayback = 0;
   demobuffer = SafeMalloc( MAXDEMOSIZE );
   demoptr = demobuffer;
   demoend = demobuffer + MAXDEMOSIZE - 1;
   }

/*
===================
=
= CLI_SaveCommand
=
===================
*/

void CLI_SaveCommand( cliframe_t *frame )
   {
   CLI_NextLine( frame, frame->font );
   if ( TOKEN_TokenAvailable( tokenhandle, 0 ) )
      {
      TOKEN_Get( tokenhandle, 0 );
      strcat( token, ".dmo" );
      if ( demorecording )
         {
         demorecording = 0;
         SaveFile( token, demobuffer, demoptr - demobuffer );
         SafeFree( demobuffer );
         }
      else
         {
         CLI_DrawString( frame->font, frame, "\\4SAVE: No demo recorded\n", 0 );
         }
      }
   else
      {
      CLI_DrawString( frame->font, frame, "\\4SAVE: No filename specified\n", 0 );
      }
   }

/*
===================
=
= CLI_PlayCommand
=
===================
*/

void CLI_PlayCommand( cliframe_t *frame )
   {
   int length;

   CLI_NextLine( frame, frame->font );
   if ( TOKEN_TokenAvailable( tokenhandle, 0 ) )
      {
      TOKEN_Get( tokenhandle, 0 );
      strcat( token, ".dmo" );
      if ( SafeFileExists( token ) )
         {
         if ( demorecording || demoplayback )
            SafeFree( demobuffer );
         demorecording = 0;
         demoplayback = 1;
         length = LoadFile( token, &demobuffer );
         demoptr = demobuffer;
         demoend = demobuffer + length;
         }
      else
         {
         CLI_DrawString( frame->font, frame, "\\4PLAY: No demo found\n", 0 );
         }
      }
   else
      {
      CLI_DrawString( frame->font, frame, "\\4PLAY: No filename specified\n", 0 );
      }
   }

/*
===================
=
= CLIUTIL_ReadVariables
=
===================
*/

void CLIUTIL_ReadVariables( int scripthandle, cliframe_t *frame )
   {
   cvar_t *var;
   int     number;
   double  dbl;

   CLI_NextLine( frame, frame->font );
   for ( var = vars->next; var != vars; var = var->next )
      {
      switch ( var->type )
         {
         case CLI_LONG :
            SCRIPT_GetNumber( scripthandle, "CLISETUP", var->name, &number );
            *( int * )var->ptr = number;
            break;
         case CLI_STRING :
            SCRIPT_GetString( scripthandle, "CLISETUP", var->name, var->ptr );
            break;
         case CLI_BOOLEAN :
            SCRIPT_GetNumber( scripthandle, "CLISETUP", var->name, &number );
            *( int * )var->ptr = number;
            break;
         case CLI_DOUBLE :
            SCRIPT_GetDouble( scripthandle, "CLISETUP", var->name, &dbl );
            *( double * )var->ptr = dbl;
            break;
         default :
            Error( "CLIUTIL_ReadVariables: Unknown variable type %ld\n", var->type );
            break;
         }
      CLI_PrintVariable( frame, var );
      }
   }

/*
===================
=
= CLIUTIL_WriteVariables
=
===================
*/

void CLIUTIL_WriteVariables( int scripthandle )
   {
   cvar_t *var;

   for ( var = vars->next; var != vars; var = var->next )
      {
      switch ( var->type )
         {
         case CLI_LONG :
         case CLI_BOOLEAN :
            SCRIPT_PutNumber( scripthandle, "CLISETUP", var->name, *( int * )var->ptr, 0, 0 );
            break;
         case CLI_STRING :
            SCRIPT_PutString( scripthandle, "CLISETUP", var->name, var->ptr );
            break;
         case CLI_DOUBLE :
            SCRIPT_PutDouble( scripthandle, "CLISETUP", var->name, *( double * )var->ptr, 0 );
            break;
         default :
            Error( "CLIUTIL_WriteVariable: Unknown variable type %ld\n", var->type );
            break;
         }
      }
   }

/*
===================
=
= CLI_Enable
=
===================
*/

void CLI_Enable( void )
   {
   cliactive = 1;
   }

/*
===================
=
= CLI_Disable
=
===================
*/

void CLI_Disable( void )
   {
   cliactive = 0;
   }

/*
===================
=
= CLI_Active
=
===================
*/

int CLI_Active( void )
   {
   return( cliactive );
   }

/*
===================
=
= CLI_DeleteVariable
=
===================
*/

void CLI_DeleteVariable( cvar_t *var )
   {
   var->prev->next = var->next;
   var->next->prev = var->prev;
   var->next = var;
   var->prev = var;
   SafeFree( var->name );
   SafeFree( var );
   }

/*
===================
=
= CLI_AddVariable
=
===================
*/

void CLI_AddVariable( int type, char *name, void *ptr )
   {
   cvar_t *var;

   var = SafeMalloc( sizeof( cvar_t ) );
   var->type = type;
   var->name = SafeMalloc( strlen( name ) + 1 );
   strcpy( var->name, name );
   var->ptr = ptr;
   var->next = vars;
   var->prev = vars->prev;
   vars->prev->next = var;
   vars->prev = var;
   }

/*
===================
=
= CLI_GetVariable
=
===================
*/

cvar_t *CLI_GetVariable( char *name )
   {
   cvar_t *var;

   for ( var = vars->next; var != vars; var = var->next )
      {
      if ( !strcmpi( name, var->name ) )
         return( var );
      }
   return( NULL );
   }

/*
===================
=
= CLI_PrintVariable
=
===================
*/

void CLI_PrintVariable( cliframe_t *frame, cvar_t *var )
   {
   int number;

   switch ( var->type )
      {
      case CLI_LONG :
         CLIUTIL_printf( frame, "\\3%s = %ld (0x%lx)\n", var->name, *( int * )var->ptr,
            *( int * )var->ptr );
         break;
      case CLI_STRING :
         CLIUTIL_printf( frame, "\\3%s = \"%s\"\n", var->name, var->ptr );
         break;
      case CLI_BOOLEAN :
         number = *( int * )var->ptr;
         if ( number )
            CLIUTIL_printf( frame, "\\3%s = true\n", var->name );
         else
            CLIUTIL_printf( frame, "\\3%s = false\n", var->name );
         break;
      case CLI_DOUBLE :
         CLIUTIL_printf( frame, "\\3%s = %f\n", var->name, *( double * )var->ptr );
         break;
      default :
         Error( "CLI_PrintVariable: Unknown variable type %ld\n", var->type );
         break;
      }
   }

/*
===================
=
= CLI_SetVariable
=
===================
*/

void CLI_SetVariable( cliframe_t *frame, cvar_t *var, char *value )
   {
   int    *number;
   double *dbl;

   switch ( var->type )
      {
      case CLI_LONG :
         number = var->ptr;
         if ( ( value[ 0 ] == '0' ) && ( value[ 1 ] == 'x' ) )
            sscanf( value + 2, "%lx", number );
         else
            sscanf( value, "%ld", number );
         break;
      case CLI_STRING :
         strcpy( var->ptr, value );
         break;
      case CLI_BOOLEAN :
         number = var->ptr;
         if ( !strcmpi( value, "true" ) )
            *number = 1;
         else
            *number = 0;
         break;
      case CLI_DOUBLE :
         dbl = var->ptr;
         *dbl = strtod( value, NULL );
         break;
      default :
         Error( "CLI_SetVariable: Unknown variable type %ld\n", var->type );
         break;
      }
   CLI_PrintVariable( frame, var );
   }

/*
===================
=
= CLI_PrintAll
=
===================
*/

void CLI_PrintAll( cliframe_t *frame )
   {
   cvar_t *var;

   for ( var = vars->next; var != vars; var = var->next )
      {
      CLI_PrintVariable( frame, var );
      }
   }

/*
===================
=
= CLI_CheckCommand
=
===================
*/

void ( *CLI_CheckCommand( char *name ) )( cliframe_t *frame )
   {
   int i;

   for ( i = 0; commands[ i ].name; i++ )
      {
      if ( !strcmpi( name, commands[ i ].name ) )
         return( commands[ i ].function );
      }
   return( NULL );
   }

/*
===================
=
= CLI_SetCommand
=
===================
*/

void CLI_SetCommand( cliframe_t *frame )
   {
   cvar_t *var;

   CLI_NextLine( frame, frame->font );
   if ( TOKEN_TokenAvailable( tokenhandle, 0 ) )
      {
      TOKEN_Get( tokenhandle, 0 );
      var = CLI_GetVariable( token );
      if ( var )
         {
         if ( TOKEN_TokenAvailable( tokenhandle, 0 ) )
            {
            if ( var->type == CLI_STRING )
               TOKEN_Get( tokenhandle, 0 );
            else
               TOKEN_Get( tokenhandle, 0 );
            CLI_SetVariable( frame, var, token );
            }
         else
            {
            CLI_DrawString( frame->font, frame, "\\4SET: No value specified\n", 0 );
            }
         }
      else
         {
         CLIUTIL_printf( frame, "\\4SET: variable %s not found\n", token );
         }
      }
   else
      {
      CLI_DrawString( frame->font, frame, "\\4SET: No variable specified\n", 0 );
      }
   }

/*
===================
=
= CLI_PrintCommand
=
===================
*/

void CLI_PrintCommand( cliframe_t *frame )
   {
   cvar_t *var;

   CLI_NextLine( frame, frame->font );
   if ( TOKEN_TokenAvailable( tokenhandle, 0 ) )
      {
      TOKEN_Get( tokenhandle, 0 );
      if ( !strcmpi( token, "ALL" ) )
         {
         CLI_PrintAll( frame );
         }
      else
         {
         var = CLI_GetVariable( token );
         if ( var )
            CLI_PrintVariable( frame, var );
         else
            CLIUTIL_printf( frame, "\\4PRINT: variable %s not found\n", token );
         }
      }
   else
      {
      CLI_DrawString( frame->font, frame, "\\4PRINT: No variable specified\n", 0 );
      }
   }

/*
===================
=
= CLI_LoadCommand
=
===================
*/

void CLI_LoadCommand( cliframe_t *frame )
   {
   CLI_NextLine( frame, frame->font );
   if ( TOKEN_TokenAvailable( tokenhandle, 0 ) )
      {
      TOKEN_Get( tokenhandle, 0 );
      LoadPreyMap( token );
      }
   else
      {
      CLI_DrawString( frame->font, frame, "\\4LOAD: No map specified\n", 0 );
      }
   }

/*
===================
=
= CLI_PrintDirectory
=
===================
*/

void CLI_PrintDirectory( cliframe_t *frame )
   {
   CLI_NextLine( frame, frame->font );
   CLI_DrawString( frame->font, frame, "PrintDirectory\n", 0 );
   }

/*
===================
=
= CLI_HelpCommand
=
===================
*/

void CLI_HelpCommand( cliframe_t *frame )
   {
   int i;

   CLI_NextLine( frame, frame->font );
   CLI_DrawString( frame->font, frame, "HELP: Available commands\n", 0 );
   for ( i = 0; commands[ i ].name; i++ )
      {
      CLI_DrawString( frame->font, frame, "     ", 0 );
      CLI_DrawString( frame->font, frame, commands[ i ].name, 0 );
      CLI_NextLine( frame, frame->font );
      }
   }

/*
===================
=
= CLIUTIL_Startup
=
===================
*/

void CLIUTIL_Startup( byte *palette, int timerrate )
   {
   colorrgb_t color;

   if ( clisystemstarted )
      return;
   clisystemstarted = 1;
   ticmultiplier = 1000 / timerrate;
   printf( "CLI: Building intensity colormap\n" );
   colormap = SafeMalloc( 4096 );
   color.r = 0;
   color.g = 0;
   color.b = 0;
   CMAP_CalculateColorMap( colormap, palette, 16, &color, 255, 0, 255, 0, 255, 1 );
   CMAP_FindEGAColors( palette );
   vars = SafeMalloc( sizeof( cvar_t ) );
   vars->prev = vars;
   vars->next = vars;
   }

/*
===================
=
= CLIUTIL_ShutDown
=
===================
*/

void CLIUTIL_ShutDown( void )
   {
   cvar_t *var;
   cvar_t *temp;

   if ( !clisystemstarted )
      return;
   clisystemstarted = 0;
   SafeFree( colormap );
   var = vars->next;
   while ( var != vars )
      {
      temp = var;
      var = var->next;
      CLI_DeleteVariable( temp );
      }
   SafeFree( vars );
   }

/*
===================
=
= CLI_DrawFrameCharacter
=
===================
*/

void CLI_DrawFrameCharacter( font_t *font, byte ch, byte color, cliframe_t *frame, int erase,
   int cursor )
   {
   byte *dest;
   byte *pixel;
   byte *src;
   byte  c;
   int   width;
   int   height;

   dest = frame->buffer + frame->y * frame->width + frame->x;
   width = font->width[ ch ];
   frame->x += width;
   src = ( byte * )font + font->offset[ ch ];
   while ( width-- )
      {
      pixel = dest;
      height = font->height;
      while ( height-- )
         {
         c = *src;
         if ( ( c != 254 ) && ( !erase ) )
            {
            if ( c > 16 )
               c = 16;
            *pixel = *( colormap + ( c << 8 ) + color );
            }
         else if ( erase )
            {
            *pixel = frame->backcolor;
            }
         else if ( cursor && !erase )
            {
            if ( frame->cursorstate )
               *pixel = frame->forecolor;
            else
               *pixel = frame->backcolor;
            }
         src++;
         pixel += frame->width;
         }
      dest++;
      }
   }

/*
===================
=
= CLI_StringWidth
=
===================
*/

int CLI_StringWidth( font_t *font, char *string )
   {
   unsigned i;
   int      c;
   int      width;
   char    *ptr;

   width = 0;
   ptr = string;
   for ( i = 0; i <= strlen( string ); ptr++, i++ )
      {
      c = ( byte )*ptr - 31;
      if ( c >= 0 )
         width += font->width[ c ];
      }
   return( width );
   }

/*
===================
=
= CLI_NextWordInString
=
===================
*/

int CLI_NextWordInString( char *string, char **end )
   {
   char *start;

   start = string;
   while ( ( byte )*string <= ' ' )
      {
      if ( *string == 0 )
         {
         if ( string == start )
            return( 1 );
         break;
         }
      string++;
      }
   while ( ( byte )*string > ' ' )
      {
      string++;
      }
   *end = string;
   return( 0 );
   }

/*
===================
=
= CLI_ScrollFrame
=
===================
*/

void CLI_ScrollFrame( cliframe_t *frame, int lines )
   {
   int i;

   for ( i = lines + frame->top; i < frame->bottom; i++ )
      {
      memcpy( frame->buffer + ( i - lines ) * frame->width, frame->buffer + i * frame->width,
         frame->width );
      }
   memset( frame->buffer + ( frame->bottom - lines ) * frame->width, frame->backcolor,
      frame->width * lines );
   }

/*
===================
=
= CLI_NextLine
=
===================
*/

void CLI_NextLine( cliframe_t *frame, font_t *font )
   {
   frame->x = frame->left;
   linecounter++;
   if ( frame->y + ( font->height << 1 ) > frame->bottom )
      CLI_ScrollFrame( frame, font->height );
   else
      frame->y += font->height;
   }

/*
===================
=
= CLI_DrawString
=
===================
*/

int CLI_DrawString( font_t *font, cliframe_t *frame, char *string, int erase )
   {
   char  word[ 80 ];
   int   value;
   char *end;
   int   lines;
   int   done;
   char  hex[ 2 ];
   int   color;
   int   length;
   int   i;
   int   c;

   lines = 0;
   color = egacolor[ 2 ];
   do
      {
      done = CLI_NextWordInString( string, &end );
      if ( !done )
         {
         length = end - string;
         memcpy( word, string, length );
         word[ length ] = 0;
         if ( frame->x + CLI_StringWidth( font, word ) > frame->right )
            {
            i = 0;
            while ( word[ i ] == ' ' )
               i++;
            if ( i > 0 )
               {
               length -= i;
               memcpy( word, string + i, length );
               word[ length ] = 0;
               }
            CLI_NextLine( frame, font );
            lines++;
            }
         i = 0;
         if ( word[ 0 ] )
            {
            do
               {
            if ( word[ i ] == '\\' )
                  {
                  i++;
                  switch ( word[ i ] )
                     {
                     case '0' :
                     case '1' :
                     case '2' :
                     case '3' :
                     case '4' :
                     case '5' :
                     case '6' :
                     case '7' :
                     case '8' :
                     case '9' :
                     case 'a' :
                     case 'b' :
                     case 'c' :
                     case 'd' :
                     case 'e' :
                     case 'f' :
                        hex[ 0 ] = word[ i ];
                        hex[ 1 ] = 0;
                        sscanf( hex, "%lx", &value );
                        color = egacolor[ value ];
                        break;
                     default :
                        i -= 2;
                        break;
                     }
                  i++;
                  }
               if ( word[ i ] == '\n' )
                  {
                  CLI_NextLine( frame, font );
                  lines++;
                  }
               else if ( word[ i ] == '\r' )
                  {
                  CLI_NextLine( frame, font );
                  lines++;
                  }
               else
                  {
                  c = word[ i ] - 31;
                  if ( c >= 0 )
                     CLI_DrawFrameCharacter( font, c, color, frame, erase, 0 );
                  }
      i++;
               }
            while ( word[ i ] );
            }
         }
      string = end;
      }
   while ( !done );
   return( lines );
   }

/*
===================
=
= CLI_DrawCursor
=
===================
*/

void CLI_DrawCursor( cliframe_t *frame, int erase )
   {
   int x;
   int y;

   x = frame->x;
   y = frame->y;
   CLI_DrawFrameCharacter( frame->font, 1, 0, frame, erase, 1 );
   frame->x = x;
   frame->y = y;
   }

/*
===================
=
= CLI_DrawPrompt
=
===================
*/

void CLI_DrawPrompt( cliframe_t *frame, int erase )
   {
   CLI_DrawString( frame->font, frame, "Prey> ", erase );
   }

/*
===================
=
= CLI_AddInputNode
=
===================
*/

void CLI_AddInputNode( cliframe_t *frame )
   {
   inputline_t *node;
   int          count;

   node = SafeMalloc( sizeof( inputline_t ) );
   node->text = NULL;
   node->next = frame->inputs;
   node->prev = frame->inputs->prev;
   frame->inputs->prev->next = node;
   frame->inputs->prev = node;

   count = 0;
   for ( node = frame->inputs->next; node != frame->inputs; node = node->next )
      {
      count++;
      }

   if ( count == MAXINPUTLINES )
      {
      node = frame->inputs->next;
      node->prev->next = node->next;
      node->next->prev = node->prev;
      node->next = node;
      node->prev = node;
      SafeFree( node->text );
      SafeFree( node );
      }
   frame->currentinput = frame->inputs->prev;
   }

/*
===================
=
= CLI_AddInput
=
===================
*/

void CLI_AddInput( cliframe_t *frame )
   {
   inputline_t *node;

   node = frame->inputs->prev;
   node->text = SafeMalloc( strlen( frame->input ) + 1 );
   strcpy( node->text, frame->input );
   CLI_AddInputNode( frame );
   }

/*
===================
=
= CLI_ProcessInput
=
===================
*/

void CLI_ProcessInput( cliframe_t *frame )
   {
   char *text;
   void ( *function )( cliframe_t *frame );

   CLI_AddInput( frame );
   text = frame->inputs->prev->prev->text;
   tokenhandle = TOKEN_Parse( text, strlen( text ) + 1, "CLI_Input" );
   if ( TOKEN_TokenAvailable( tokenhandle, 0 ) )
      {
      TOKEN_Get( tokenhandle, 0 );
      function = CLI_CheckCommand( token );
      if ( function )
         {
         function( frame );
         }
      else
         {
         CLI_NextLine( frame, frame->font );
         CLIUTIL_printf( frame, "Unknown command: %s\n", token );
         }
      }
   else
      {
      CLI_NextLine( frame, frame->font );
      }
   TOKEN_Free( tokenhandle );
   }

/*
===================
=
= CLI_DrawInput
=
===================
*/

void CLI_DrawInput( cliframe_t *frame, int erase, int cursor )
   {
   char text[ 80 ];
   int  oldlines;

   frame->x = frame->inputx;
   frame->y = frame->inputy;
   oldlines = linecounter;
   if ( frame->inputpos > 0 )
      {
      memcpy( text, frame->input, frame->inputpos );
      text[ frame->inputpos ] = 0;
      CLI_DrawString( frame->font, frame, text, erase );
      }
   if ( cursor )
      {
      CLI_DrawCursor( frame, erase );
      }
   if ( frame->inputpos < strlen( frame->input ) )
      {
      CLI_DrawString( frame->font, frame, &frame->input[ frame->inputpos ], erase );
      }
   frame->inputy -= ( ( linecounter - oldlines ) * frame->font->height ) -
      ( frame->y - frame->inputy );
   }

/*
===================
=
= CLI_CheckForInput
=
===================
*/

void CLI_CheckForInput( cliframe_t *frame )
   {
   char        *input;
   char        *text;
   inputline_t *prev;
   inputline_t *line;
   int          length;
   char         saved[ 80 ];
   inputline_t *last;
   byte         ch;
   int          i;
   inputline_t *first;

   last = prev = frame->inputs->prev;
   first = frame->inputs->next;
   input = frame->input;
   while ( KB_KeyWaiting() )
      {
      ch = KB_Getch();
      if ( ch )
         {
         switch ( ch )
            {
            case 13 :
               memset( saved, 0, 80 );
               if ( frame->inputpos != strlen( input ) )
                  {
                  strcpy( saved, &input[ frame->inputpos ] );
                  }
               frame->input[ frame->inputpos ] = 0;
               CLI_DrawInput( frame, 0, 0 );
               CLI_ProcessInput( frame );
               if ( frame->x == frame->left )
                  {
                  CLI_DrawPrompt( frame, 0 );
                  }
               memset( input, 0, 80 );
               if ( saved[ 0 ] )
                  {
                  strcpy( input, saved );
                  }
               frame->inputpos = strlen( input );
               frame->inputx = frame->x;
               frame->inputy = frame->y;
               break;

            case 8 :
               if ( frame->inputpos > 0 )
                  {
                  strcpy( &input[ frame->inputpos - 1 ], &input[ frame->inputpos ] );
                  frame->inputpos--;
                  }
               break;

            default :
               length = strlen( input );
               if ( length < 79 )
                  {
                  for ( i = length + 1; i > frame->inputpos; i-- )
                     {
                     frame->input[ i ] = frame->input[ i - 1 ];
                     }
                  frame->input[ frame->inputpos ] = ch;
                  frame->inputpos++;
                  }
               break;
            }
         }
      else
         {
         switch ( KB_Getch() )
            {
            case sc_UpArrow :
               if ( frame->currentinput != first )
                  {
                  frame->currentinput = frame->currentinput->prev;
                  strcpy( input, frame->currentinput->text );
                  frame->inputpos = strlen( frame->currentinput->text );
                  }
               break;
            case sc_DownArrow :
               if ( frame->currentinput != last )
                  {
                  frame->currentinput = frame->currentinput->next;
                  line = frame->currentinput;
                  if ( line == last )
                     {
                     memset( input, 0, 80 );
                     frame->inputpos = 0;
                     }
                  else
                     {
                     strcpy( input, frame->currentinput->text );
                     text = frame->currentinput->text;
                     frame->inputpos = strlen( text );
                     }
                  }
               break;
            case sc_LeftArrow :
               if ( frame->inputpos > 0 )
                  frame->inputpos--;
               break;
            case sc_RightArrow :
               if ( frame->inputpos < strlen( input ) )
                  frame->inputpos++;
               break;
            case sc_Delete :
               strcpy( &input[ frame->inputpos ], &input[ frame->inputpos + 1 ] );
               break;
            case sc_Home :
               frame->inputpos = 0;
               break;
            case sc_End :
               frame->inputpos = strlen( input );
               break;
            }
         }
      }
   }

/*
===================
=
= CLI_EatInput
=
===================
*/

void CLI_EatInput( void )
   {
   while ( KB_KeyWaiting() )
      {
      if ( KB_Getch() == 0 )
         KB_Getch();
      }
   }

/*
===================
=
= CLI_UpdateFrame
=
===================
*/

void CLI_UpdateFrame( cliframe_t *frame, int time )
   {
   int delta;

   delta = ( time - frame->lasttime ) * ticmultiplier;
   frame->lasttime = time;
   frame->cursortime += delta;
   while ( frame->cursortime > CURSORTIME )
      {
      frame->cursortime -= CURSORTIME;
      frame->cursorstate ^= 1;
      }
   if ( CLI_Active() )
      {
      CLI_DrawInput( frame, 1, 1 );
      CLI_CheckForInput( frame );
      CLI_ClearDisplay( frame );
      CLI_DrawInput( frame, 0, 1 );
      }
   else
      {
      CLI_EatInput();
      CLI_UpdateDisplay( frame, delta );
      }
   }

/*
===================
=
= CLI_CreateFrame
=
===================
*/

cliframe_t *CLI_CreateFrame( int width, int height, int backcolor, int forecolor,
   int top, int bottom, int left, int right, font_t *font )
   {
   cliframe_t *frame;
   int         size;

   frame = SafeMalloc( sizeof( cliframe_t ) );
   size = width * height;
   frame->width = width;
   frame->height = height;
   frame->top = top;
   frame->bottom = bottom;
   frame->left = left;
   frame->right = right;
   frame->backcolor = backcolor;
   frame->forecolor = forecolor;
   frame->buffer = SafeMalloc( size );
   frame->x = frame->left;
   frame->y = frame->bottom - font->height;
   frame->cursorstate = 0;
   frame->cursortime = 0;
   frame->inputpos = 0;
   frame->nummessages = 0;
   frame->font = font;
   frame->maxmessages = ( ( bottom - top ) / font->height ) - 1;
   frame->messages = SafeMalloc( sizeof( message_t ) );
   frame->messages->prev = frame->messages;
   frame->messages->next = frame->messages;
   frame->inputs = SafeMalloc( sizeof( inputline_t ) );
   frame->inputs->prev = frame->inputs;
   frame->inputs->next = frame->inputs;
   CLI_AddInputNode( frame );
   memset( frame->input, 0, 80 );
   memset( frame->buffer, frame->backcolor, size );
   CLI_DrawPrompt( frame, 0 );
   frame->inputx = frame->x;
   frame->inputy = frame->y;
   return( frame );
   }

/*
===================
=
= CLI_DeleteFrame
=
===================
*/

void CLI_DeleteFrame( cliframe_t *frame )
   {
   inputline_t *node;
   inputline_t *temp;

   node = frame->inputs->next;
   while ( node != frame->inputs )
      {
      temp = node;
      node = node->next;
      temp->prev->next = temp->next;
      temp->next->prev = temp->prev;
      temp->next = temp;
      temp->prev = temp;
      if ( temp->text )
         SafeFree( temp->text );
      SafeFree( temp );
      }
   SafeFree( frame->messages );
   SafeFree( frame->buffer );
   SafeFree( frame );
   }

/*
===================
=
= CLI_AddMessage
=
===================
*/

void CLI_AddMessage( cliframe_t *frame )
   {
   message_t *msg;

   if ( frame->nummessages < frame->maxmessages )
      {
      msg = SafeMalloc( sizeof( message_t ) );
      msg->time = MESSAGETIME;
      msg->next = frame->messages;
      msg->prev = frame->messages->prev;
      frame->messages->prev->next = msg;
      frame->messages->prev = msg;
      frame->nummessages++;
      }
   // guess: some construct here kept Watcom from inlining CLI_AddMessage into
   // CLI_MessageString; a compiled-out debug message reproduces that
   if ( DEBUGMESSAGES )
      printf( "CLI_AddMessage: %ld messages\n", frame->nummessages );
   }

/*
===================
=
= CLI_UpdateDisplay
=
===================
*/

void CLI_UpdateDisplay( cliframe_t *frame, int time )
   {
   message_t *msg;
   message_t *next;
   int        num;
   int        i;

   if ( frame->nummessages )
      {
      msg = frame->messages->next;
      num = frame->nummessages;
      for ( i = 0; i < num; i++ )
         {
         msg->time -= time;
         next = msg->next;
         if ( msg->time < 0 )
            {
            frame->nummessages--;
            msg->prev->next = msg->next;
            msg->next->prev = msg->prev;
            msg->next = msg;
            msg->prev = msg;
            }
         msg = next;
         }
      }
   }

/*
===================
=
= CLI_ClearDisplay
=
===================
*/

void CLI_ClearDisplay( cliframe_t *frame )
   {
   message_t *msg;
   message_t *next;
   int        num;
   int        i;

   if ( frame->nummessages )
      {
      msg = frame->messages->next;
      num = frame->nummessages;
      for ( i = 0; i < num; i++ )
         {
         next = msg->next;
         msg->prev->next = msg->next;
         msg->next->prev = msg->prev;
         msg->next = msg;
         msg->prev = msg;
         msg = next;
         }
      frame->nummessages = 0;
      }
   }

/*
===================
=
= CLI_MessageString
=
===================
*/

void CLI_MessageString( cliframe_t *frame, char *string )
   {
   int lines;

   frame->x = frame->left;
   CLI_DrawPrompt( frame, 1 );
   CLI_DrawInput( frame, 1, 1 );
   frame->x = frame->left;
   lines = CLI_DrawString( frame->font, frame, string, 0 );
   if ( !CLI_Active() )
      {
      while ( lines-- )
         CLI_AddMessage( frame );
      }
   CLI_DrawPrompt( frame, 0 );
   }

/*
===================
=
= CLIUTIL_printf
=
===================
*/

void CLIUTIL_printf( cliframe_t *frame, char *format, ... )
   {
   va_list argptr;
   char    text[ 512 ];

   va_start( argptr, format );
   vsprintf( text, format, argptr );
   va_end( argptr );
   strlen( text );
   CLI_DrawString( frame->font, frame, text, 0 );
   }

/*
===================
=
= CLI_DisplayMessages
=
===================
*/

void CLI_DisplayMessages( cliframe_t *frame, byte *dest )
   {
   byte *src;
   int   size;
   int   i;

   if ( frame->nummessages )
      {
      src = frame->buffer + ( frame->bottom - ( frame->font->height << 1 ) ) * frame->width;
      size = frame->font->height * frame->width;
      for ( i = 0; i < frame->nummessages; i++ )
         {
         memcpy( dest, src, size );
         dest += size;
         src -= size;
         }
      }
   }
