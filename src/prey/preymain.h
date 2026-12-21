#ifndef _preymain_h
#define _preymain_h

typedef unsigned char byte;

typedef struct
   {
   int data[ 38 ];
   } camera_t; // guess, 0x98 bytes

typedef struct
   {
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   int   data[ 8 ];
   void *components_[ 3 ];
#else
   int   data[ 11 ];
#endif
   void *bsptree;   // guess
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   void *data2[ 5 ];      // polys, vertexrefs, vertices, cells, portals
#else
   int   data2[ 5 ];
#endif
   } world_t; // guess, 0x44 bytes

extern byte *vid;
extern volatile byte KB_KeyDown[ 128 ];
extern int timing;

int  LoadMap( char *filename, world_t *world, camera_t *camera );
void FreeWorld( world_t *world );
void ENGINE_Init( world_t *world );
void ENGINE_Shutdown( void );
void ENGINE_DrawScene( byte *buffer, world_t *world, camera_t *camera );
void KeyboardControl( world_t *world, camera_t *camera );
void PlayerTryMove( void *bsptree, camera_t *camera );
void InitBlockerList( void );
void InitActorList( void );
void CLI_Update( byte *buffer, int time );
void CLI_printf( char *format, ... );
void CLI_Startup( byte *palette, int timerrate, void *font );
void CLI_Shutdown( void );
extern int videosize;
extern int videotype;

void *Z_Init( int size );
void  Z_FreeZone( void *zone );
void  Z_ShutDown( void );
void  WAD_InitFile( char *filename );
void *WAD_CacheLumpName( char *name, void *zone, int tag );
void  MOUSE_Init( void );
void  KB_Startup( void );
void  KB_Shutdown( void );
void  ServiceEvents( void );
void  VID_Init( byte *palette, byte type, int size );
void  VID_UpdateScreen( void );
void  VID_Shutdown( void );
void  TIMELIB_StartTiming( void );
int   TIMELIB_StopTiming( void );
int   TIME_AddTimer( int rate, volatile int *counter );
void  TIME_RemoveTimer( int timerid );
void  CONTROL_Startup( int which, int ( *timefunction )( void ), int ticspersecond );
void  CONTROL_Shutdown( void );
void  CONTROL_DefineFlag( int which, int toggle );
void  CONTROL_MapButton( int whichfunction, int whichbutton, int doubleclicked );

void StartUp( void );
void ShutDown( void );

#endif
