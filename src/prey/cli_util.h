#ifndef _cli_util_h
#define _cli_util_h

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

#endif
