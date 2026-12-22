/*
 * sdl_vid.c - replacement for vidmsdos.c (VGA mode 13h and the int 33h mouse).
 * The game still renders into a 320x200 8-bit buffer; VID_Update converts it
 * through the palette and shows it in a resizable 4:3 window.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <SDL.h>

typedef unsigned char byte;
typedef short int16;
typedef int int32;
typedef int boolean;

#define false 0
#define true  1

#define SCREENWIDTH   320
#define SCREENHEIGHT  200
#define WINDOWSCALE   3

typedef struct
   {
   byte  *buffer;
   byte  *screen;
   int32  numpages;
   int32  bytesperline;
   int32  width;
   int32  height;
   float  aspect;
   int32  bitsperpixel;
   int32  numcolors;
   } vidinfo_t;

void KB_PortKeyEvent( SDL_Scancode sc, boolean down );   // sdl_kb.c
void KB_ClearKeysDown( void );
extern volatile byte KB_KeyDown[];
extern int _argc;                                        // compat.c

static byte display_buffer[ SCREENWIDTH * SCREENHEIGHT ];

boolean   vid_flushall;
vidinfo_t vid;                       // preymain.c reads its first field as "byte *vid"

static SDL_Window   *window;
static SDL_Renderer *renderer;
static SDL_Texture  *texture;
static byte          vgapal[ 768 ];   // 6-bit DAC values, as the VGA holds them
static Uint32        rgbpal[ 256 ];
static Uint32        pixels[ SCREENWIDTH * SCREENHEIGHT ];

static int32 mousedx, mousedy;
static int32 mousex, mousey;
static int32 mousebuttons;

void VID_SetPalette( byte *pal );

static void Fatal( const char *what )
   {
   fprintf( stderr, "%s: %s\n", what, SDL_GetError() );
   SDL_ShowSimpleMessageBox( SDL_MESSAGEBOX_ERROR, "prey95", SDL_GetError(), NULL );
   exit( 1 );
   }

/* Fullscreen (at desktop resolution) unless -window is on the command line;
   Alt+Enter toggles. The mouse is captured (relative mode) while the window
   has focus, so it turns the view like the DOS mouse driver did. */
static boolean StartWindowed( void )
   {
   int i;

   for ( i = 1; i < _argc; i++ )
      {
      if ( !SDL_strcasecmp( _argv[ i ], "-window" ) || !SDL_strcasecmp( _argv[ i ], "-windowed" ) )
         return true;
      }
   return false;
   }

static void CaptureMouse( boolean on )
   {
   SDL_SetRelativeMouseMode( on ? SDL_TRUE : SDL_FALSE );
   SDL_SetWindowGrab( window, on ? SDL_TRUE : SDL_FALSE );
   }

static void ToggleFullscreen( void )
   {
   Uint32 flags = SDL_GetWindowFlags( window );

   SDL_SetWindowFullscreen( window, ( flags & SDL_WINDOW_FULLSCREEN_DESKTOP ) ? 0 : SDL_WINDOW_FULLSCREEN_DESKTOP );
   }

static void OpenWindow( void )
   {
   Uint32 flags = SDL_WINDOW_RESIZABLE;

   if ( window )
      return;
   if ( SDL_InitSubSystem( SDL_INIT_VIDEO | SDL_INIT_EVENTS ) )
      Fatal( "SDL_Init" );
   if ( !StartWindowed() )
      flags |= SDL_WINDOW_FULLSCREEN_DESKTOP;
   window = SDL_CreateWindow( "Prey (1995-11-09 prototype)",
                              SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED,
                              SCREENWIDTH * WINDOWSCALE, 240 * WINDOWSCALE,
                              flags );
   if ( !window )
      Fatal( "SDL_CreateWindow" );
   renderer = SDL_CreateRenderer( window, -1, SDL_RENDERER_ACCELERATED | SDL_RENDERER_PRESENTVSYNC );
   if ( !renderer )
      renderer = SDL_CreateRenderer( window, -1, 0 );
   if ( !renderer )
      Fatal( "SDL_CreateRenderer" );
   SDL_SetHint( SDL_HINT_RENDER_SCALE_QUALITY, "nearest" );
   // 320x200 shown at 4:3, as on a CRT: logical size 320x240 stretches the rows
   SDL_RenderSetLogicalSize( renderer, SCREENWIDTH, 240 );
   texture = SDL_CreateTexture( renderer, SDL_PIXELFORMAT_ARGB8888, SDL_TEXTUREACCESS_STREAMING,
                                SCREENWIDTH, SCREENHEIGHT );
   if ( !texture )
      Fatal( "SDL_CreateTexture" );
   SDL_ShowCursor( SDL_DISABLE );
   CaptureMouse( true );
   }

void VID_Init( byte *palette, int videotype, int videosize )
   {
   (void)videotype;
   (void)videosize;
   OpenWindow();
   VID_SetPalette( palette );
   vid_flushall = true;
   vid.width = SCREENWIDTH;
   vid.height = SCREENHEIGHT;
   vid.aspect = 1.2f;
   vid.numpages = 1;
   vid.bytesperline = SCREENWIDTH;
   vid.bitsperpixel = 8;
   vid.numcolors = 256;
   vid.buffer = display_buffer;
   }

void VID_Shutdown( void )
   {
   if ( texture )
      SDL_DestroyTexture( texture );
   if ( renderer )
      SDL_DestroyRenderer( renderer );
   if ( window )
      SDL_DestroyWindow( window );
   texture = NULL;
   renderer = NULL;
   window = NULL;
   SDL_QuitSubSystem( SDL_INIT_VIDEO );
   }

void VID_GetBuffer( void )
   {
   }

/* Debug aid: PREY_SHOT=n writes frame n to shot.bmp (PREY_SHOT_EXIT=1 then quits). */
static void DumpFrame( void )
   {
   static int frame, target = -2;
   SDL_Surface *s;
   int i;

   if ( target == -2 )
      {
      const char *e = SDL_getenv( "PREY_SHOT" );
      target = e ? SDL_atoi( e ) : -1;
      }
   if ( target < 0 || frame++ != target )
      return;
   s = SDL_CreateRGBSurfaceWithFormat( 0, SCREENWIDTH, SCREENHEIGHT, 8, SDL_PIXELFORMAT_INDEX8 );
   for ( i = 0; i < 256; i++ )
      {
      SDL_Color c;
      c.r = ( rgbpal[ i ] >> 16 ) & 0xff;
      c.g = ( rgbpal[ i ] >> 8 ) & 0xff;
      c.b = rgbpal[ i ] & 0xff;
      c.a = 0xff;
      SDL_SetPaletteColors( s->format->palette, &c, i, 1 );
      }
   for ( i = 0; i < SCREENHEIGHT; i++ )
      memcpy( ( byte * )s->pixels + i * s->pitch, vid.buffer + i * SCREENWIDTH, SCREENWIDTH );
   SDL_SaveBMP( s, "shot.bmp" );
   SDL_FreeSurface( s );
   printf( "VID: frame %d written to shot.bmp\n", target );
   fflush( stdout );
   if ( SDL_getenv( "PREY_SHOT_EXIT" ) )
      KB_KeyDown[ 1 ] = 1;
   }

void VID_Update( int x, int y )
   {
   int i;

   (void)x;
   (void)y;
   vid_flushall = false;
   if ( !texture )
      return;
   DumpFrame();
   for ( i = 0; i < SCREENWIDTH * SCREENHEIGHT; i++ )
      pixels[ i ] = rgbpal[ vid.buffer[ i ] ];
   SDL_UpdateTexture( texture, NULL, pixels, SCREENWIDTH * sizeof( Uint32 ) );
   SDL_RenderClear( renderer );
   SDL_RenderCopy( renderer, texture, NULL, NULL );
   SDL_RenderPresent( renderer );
   }

/*
 * Demo pacing. A .DMO is one camera per rendered frame and playback copies
 * one per frame drawn, with no timing, so it runs as fast as the machine
 * draws. The original recorded at whatever rate its PC managed (~27-29 fps
 * for MARK/TEST, ~71 for MARK2). That rate is measured from the demo itself:
 * keyboard turning is exactly DEMO_TURN radians per 100 Hz tic (doubled when
 * running), so in turning runs that contain an odd multiple (walking), turn
 * angle / DEMO_TURN is the frame's tic count. Same method as port/demofps.py.
 */
extern int   demoplayback;
extern byte *demobuffer;
extern byte *demoend;

#define DEMO_CAMERA  0x98
#define DEMO_TURN    0.0401425739
#define DEMO_DEFAULT 28.0

static double DemoAngle( const byte *a, const byte *b )
   {
   const float *ra = ( const float * )( a + 0x0c ), *rb = ( const float * )( b + 0x0c );
   double d = ra[ 0 ] * rb[ 0 ] + ra[ 1 ] * rb[ 1 ] + ra[ 2 ] * rb[ 2 ];

   return acos( d > 1.0 ? 1.0 : d < -1.0 ? -1.0 : d );
   }

static double MeasureDemoFPS( const byte *buf, const byte *end )
   {
   long   frames = 0, tics = 0, runframes = 0, runtics = 0;
   int    runodd = 0;
   const byte *p;

   for ( p = buf; p + 2 * DEMO_CAMERA <= end; p += DEMO_CAMERA )
      {
      double t = DemoAngle( p, p + DEMO_CAMERA ) / DEMO_TURN;
      long   n = ( long )( t + 0.5 );

      if ( n >= 1 && fabs( t - n ) < 0.02 )
         {
         runframes++;
         runtics += n;
         runodd |= ( int )( n & 1 );
         continue;
         }
      if ( runodd )
         {
         frames += runframes;
         tics += runtics;
         }
      runframes = runtics = 0;
      runodd = 0;
      }
   if ( runodd )
      {
      frames += runframes;
      tics += runtics;
      }
   if ( frames < 10 || !tics )
      return DEMO_DEFAULT;
   return 100.0 * frames / tics;
   }

static void PaceDemo( void )
   {
   static const byte *measured;
   static double      period;
   static Uint64      next;
   Uint64             now, freq = SDL_GetPerformanceFrequency();

   if ( !demoplayback || !demobuffer )
      {
      measured = NULL;
      return;
      }
   if ( measured != demobuffer )                 // a new demo was loaded
      {
      double fps = MeasureDemoFPS( demobuffer, demoend );

      measured = demobuffer;
      period = freq / fps;
      next = SDL_GetPerformanceCounter();
      printf( "VID: demo recorded at about %.0f fps, playing at that rate\n", fps );
      fflush( stdout );
      }
   next += ( Uint64 )period;
   now = SDL_GetPerformanceCounter();
   if ( next > now )
      {
      Uint64 ms = ( next - now ) * 1000 / freq;
      if ( ms > 1 )
         SDL_Delay( ( Uint32 )( ms - 1 ) );
      while ( SDL_GetPerformanceCounter() < next )
         ;
      }
   else if ( now - next > freq / 4 )             // fell far behind: do not race to catch up
      next = now;
   }

/* Debug aid: PREY_FPS=1 prints the frame rate once a second. */
static void CountFPS( void )
   {
   static int    on = -1, count;
   static Uint32 start;
   Uint32        now;

   if ( on < 0 )
      on = SDL_getenv( "PREY_FPS" ) != NULL;
   if ( !on )
      return;
   now = SDL_GetTicks();
   count++;
   if ( now - start >= 1000 )
      {
      printf( "VID: %d fps%s\n", count, demoplayback ? " (demo)" : "" );
      fflush( stdout );
      count = 0;
      start = now;
      }
   }

void VID_UpdateScreen( void )
   {
   VID_Update( 0, 0 );
   PaceDemo();
   CountFPS();
   }

void VID_NormalizePalette( byte *pal )
   {
   int16 i;

   for ( i = 0; i < 768; i++ )
      pal[ i ] = pal[ i ] >> 2;
   }

void VID_GetPalette( byte *pal )
   {
   int16 i;

   for ( i = 0; i < 768; i++ )
      pal[ i ] = vgapal[ i ] << 2;
   }

void VID_SetPalette( byte *pal )
   {
   int i;

   for ( i = 0; i < 768; i++ )
      vgapal[ i ] = ( pal[ i ] >> 2 ) & 63;
   for ( i = 0; i < 256; i++ )
      {
      // 6-bit DAC to 8-bit, replicating the top bits like the VGA's output does
      Uint32 r = ( vgapal[ i * 3 + 0 ] << 2 ) | ( vgapal[ i * 3 + 0 ] >> 4 );
      Uint32 g = ( vgapal[ i * 3 + 1 ] << 2 ) | ( vgapal[ i * 3 + 1 ] >> 4 );
      Uint32 b = ( vgapal[ i * 3 + 2 ] << 2 ) | ( vgapal[ i * 3 + 2 ] >> 4 );
      rgbpal[ i ] = 0xff000000u | ( r << 16 ) | ( g << 8 ) | b;
      }
   }

void VID_ClearViewBuffer( int color )
   {
   memset( vid.buffer, color, SCREENWIDTH * SCREENHEIGHT );
   }

/* Pump window events: keys go to the keyboard module, closing the window
   presses Escape (scan code 1), which ends the main loop. */
void ServiceEvents( void )
   {
   SDL_Event ev;

   while ( SDL_PollEvent( &ev ) )
      {
      switch ( ev.type )
         {
         case SDL_QUIT:
            KB_KeyDown[ 1 ] = 1;
            break;
         case SDL_KEYDOWN:
            if ( ev.key.keysym.scancode == SDL_SCANCODE_RETURN && ( ev.key.keysym.mod & KMOD_ALT ) )
               {
               if ( !ev.key.repeat )
                  ToggleFullscreen();
               break;
               }
            if ( !ev.key.repeat )
               KB_PortKeyEvent( ev.key.keysym.scancode, true );
            break;
         case SDL_WINDOWEVENT:
            if ( ev.window.event == SDL_WINDOWEVENT_FOCUS_GAINED )
               CaptureMouse( true );
            else if ( ev.window.event == SDL_WINDOWEVENT_FOCUS_LOST )
               {
               CaptureMouse( false );
               KB_ClearKeysDown();      // no stuck keys after Alt+Tab
               }
            break;
         case SDL_KEYUP:
            KB_PortKeyEvent( ev.key.keysym.scancode, false );
            break;
         case SDL_MOUSEMOTION:
            mousedx += ev.motion.xrel;
            mousedy += ev.motion.yrel;
            mousex = ev.motion.x;
            mousey = ev.motion.y;
            break;
         case SDL_MOUSEBUTTONDOWN:
         case SDL_MOUSEBUTTONUP:
            {
            int bit = ev.button.button == SDL_BUTTON_LEFT ? 1 :
                      ev.button.button == SDL_BUTTON_RIGHT ? 2 :
                      ev.button.button == SDL_BUTTON_MIDDLE ? 4 : 0;
            if ( ev.type == SDL_MOUSEBUTTONDOWN )
               mousebuttons |= bit;
            else
               mousebuttons &= ~bit;
            }
            break;
         }
      }
   }

/* int 33h mouse driver services */

void MOUSE_GetPosition( int32 *x, int32 *y )
   {
   ServiceEvents();
   *x = mousex;
   *y = mousey;
   }

void MOUSE_GetDelta( int32 *x, int32 *y )
   {
   ServiceEvents();
   *x = mousedx;
   *y = mousedy;
   mousedx = 0;
   mousedy = 0;
   }

int32 MOUSE_GetButtons( void )
   {
   ServiceEvents();
   return mousebuttons;
   }

boolean MOUSE_Init( void )
   {
   OpenWindow();
   return true;
   }
