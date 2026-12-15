#ifndef _cli_h
#define _cli_h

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
cliframe_t *CLI_CreateFrame( int width, int height, int backcolor, int forecolor,
   int top, int bottom, int left, int right, font_t *font );
void CLI_DeleteFrame( cliframe_t *frame );
void CLI_Disable( void );

void CLI_ReadSetup( void );

#endif
