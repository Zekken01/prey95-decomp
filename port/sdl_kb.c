/*
 * sdl_kb.c - replacement for keyboard.c (the int 9 keyboard handler).
 * The key queue, KB_KeyDown[] and the ASCII tables are the original module's;
 * only the hardware side changes: SDL key events are turned into the PC
 * set-1 scan codes the game uses (KB_KeyDown[ 1 ] is Escape, and so on).
 * Tables below are copied from src/libmact/keyboard.c.
 */
#include <stdio.h>
#include <string.h>
#include <SDL.h>

typedef unsigned char byte;
typedef int boolean;
typedef byte kb_scancode;

#define false 0
#define true  1

#define KEYQUEUESIZE   256
#define MAXKEYBOARDSCAN 128
#define MAXSCANCODES   0x6a

#define sc_LeftShift   0x2a
#define sc_RightShift  0x36
#define sc_Pause       0x59

void ServiceEvents( void );
void KB_Addch( char ch );
boolean KB_KeypadActive( void );

static boolean KeyboardStarted = false;

static byte ExtendedScanCodes[ MAXKEYBOARDSCAN ] =
   {
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x68, 0x66, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x67, 0x00, 0x69, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x61, 0x5a, 0x63, 0x00, 0x5c, 0x00, 0x5d, 0x00, 0x62,
   0x5b, 0x64, 0x5e, 0x5f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   };

static byte ASCIINames[ MAXKEYBOARDSCAN ] =
   {
   0x00, 0x1b, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x30, 0x2d, 0x3d, 0x08, 0x09,
   0x71, 0x77, 0x65, 0x72, 0x74, 0x79, 0x75, 0x69, 0x6f, 0x70, 0x5b, 0x5d, 0x0d, 0x00, 0x61, 0x73,
   0x64, 0x66, 0x67, 0x68, 0x6a, 0x6b, 0x6c, 0x3b, 0x27, 0x60, 0x00, 0x5c, 0x7a, 0x78, 0x63, 0x76,
   0x62, 0x6e, 0x6d, 0x2c, 0x2e, 0x2f, 0x00, 0x2a, 0x00, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x37, 0x38, 0x39, 0x2d, 0x34, 0x35, 0x36, 0x2b, 0x31,
   0x32, 0x33, 0x30, 0x2e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x2f, 0x0d, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   };

static byte ShiftNames[ MAXKEYBOARDSCAN ] =
   {
   0x00, 0x1b, 0x21, 0x40, 0x23, 0x24, 0x25, 0x5e, 0x26, 0x2a, 0x28, 0x29, 0x5f, 0x2b, 0x08, 0x09,
   0x51, 0x57, 0x45, 0x52, 0x54, 0x59, 0x55, 0x49, 0x4f, 0x50, 0x7b, 0x7d, 0x0d, 0x00, 0x41, 0x53,
   0x44, 0x46, 0x47, 0x48, 0x4a, 0x4b, 0x4c, 0x3a, 0x22, 0x7e, 0x00, 0x7c, 0x5a, 0x58, 0x43, 0x56,
   0x42, 0x4e, 0x4d, 0x3c, 0x3e, 0x3f, 0x00, 0x2a, 0x00, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x37, 0x38, 0x39, 0x2d, 0x34, 0x35, 0x36, 0x2b, 0x31,
   0x32, 0x33, 0x30, 0x2e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x2f, 0x0d, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
   };

static char *ScanStrings[ MAXSCANCODES ] =
   {
   "N/A", "Escape", "1", "2", "3", "4", "5", "6",
   "7", "8", "9", "0", "-", "=", "BakSpc", "Tab",
   "Q", "W", "E", "R", "T", "Y", "U", "I",
   "O", "P", "[", "]", "Enter", "LCtrl", "A", "S",
   "D", "F", "G", "H", "J", "K", "L", ";",
   "'", "`", "LShift", "\\", "Z", "X", "C", "V",
   "B", "N", "M", ",", ".", "/", "RShift", "Kpad*",
   "LAlt", "Space", "CapLck", "F1", "F2", "F3", "F4", "F5",
   "F6", "F7", "F8", "F9", "F10", "NumLck", "ScrLck", "KPad7",
   "KPad8", "Kpad9", "Kpad-", "Kpad4", "KPad5", "KPad6", "Kpad+", "Kpad1",
   "Kpad2", "Kpad3", "Kpad0", "Kpad.", "N/A", "N/A", "N/A", "F11",
   "F12", "Pause", "Up", "Down", "Left", "Right", "Insert", "Delete",
   "N/A", "Home", "End", "PgUp", "PgDn", "RAlt", "RCtrl", "Kpad/",
   "KpdEnt", "PrtScn",
   };

static volatile byte KeyboardQueue[ KEYQUEUESIZE ];
volatile byte        KB_KeyDown[ MAXKEYBOARDSCAN ];
static volatile int  Keytail;
static volatile int  KeyPadActive;
static volatile int  Keyhead;
volatile kb_scancode KB_LastScan;

/* SDL scancode to PC scan code. Keys that send an E0 prefix on a PC use the
   original's remapped codes (ExtendedScanCodes: 0x5a Up ... 0x69 PrtScn). */
static byte ScanFromSDL( SDL_Scancode sc )
   {
   static const byte letters[ 26 ] =
      {
      0x1e, 0x30, 0x2e, 0x20, 0x12, 0x21, 0x22, 0x23, 0x17, 0x24, 0x25, 0x26, 0x32,   // A-M
      0x31, 0x18, 0x19, 0x10, 0x13, 0x1f, 0x14, 0x16, 0x2f, 0x11, 0x2d, 0x15, 0x2c,   // N-Z
      };
   static const byte digits[ 10 ] = { 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b };   // 1-0
   static const byte fkeys[ 12 ] = { 0x3b, 0x3c, 0x3d, 0x3e, 0x3f, 0x40, 0x41, 0x42, 0x43, 0x44, 0x57, 0x58 };

   if ( sc >= SDL_SCANCODE_A && sc <= SDL_SCANCODE_Z )
      return letters[ sc - SDL_SCANCODE_A ];
   if ( sc >= SDL_SCANCODE_1 && sc <= SDL_SCANCODE_0 )
      return digits[ sc - SDL_SCANCODE_1 ];
   if ( sc >= SDL_SCANCODE_F1 && sc <= SDL_SCANCODE_F12 )
      return fkeys[ sc - SDL_SCANCODE_F1 ];

   switch ( sc )
      {
      case SDL_SCANCODE_ESCAPE:       return 0x01;
      case SDL_SCANCODE_MINUS:        return 0x0c;
      case SDL_SCANCODE_EQUALS:       return 0x0d;
      case SDL_SCANCODE_BACKSPACE:    return 0x0e;
      case SDL_SCANCODE_TAB:          return 0x0f;
      case SDL_SCANCODE_LEFTBRACKET:  return 0x1a;
      case SDL_SCANCODE_RIGHTBRACKET: return 0x1b;
      case SDL_SCANCODE_RETURN:       return 0x1c;
      case SDL_SCANCODE_LCTRL:        return 0x1d;
      case SDL_SCANCODE_SEMICOLON:    return 0x27;
      case SDL_SCANCODE_APOSTROPHE:   return 0x28;
      case SDL_SCANCODE_GRAVE:        return 0x29;
      case SDL_SCANCODE_LSHIFT:       return 0x2a;
      case SDL_SCANCODE_BACKSLASH:    return 0x2b;
      case SDL_SCANCODE_COMMA:        return 0x33;
      case SDL_SCANCODE_PERIOD:       return 0x34;
      case SDL_SCANCODE_SLASH:        return 0x35;
      case SDL_SCANCODE_RSHIFT:       return 0x36;
      case SDL_SCANCODE_KP_MULTIPLY:  return 0x37;
      case SDL_SCANCODE_LALT:         return 0x38;
      case SDL_SCANCODE_SPACE:        return 0x39;
      case SDL_SCANCODE_CAPSLOCK:     return 0x3a;
      case SDL_SCANCODE_NUMLOCKCLEAR: return 0x45;
      case SDL_SCANCODE_SCROLLLOCK:   return 0x46;
      case SDL_SCANCODE_KP_7:         return 0x47;
      case SDL_SCANCODE_KP_8:         return 0x48;
      case SDL_SCANCODE_KP_9:         return 0x49;
      case SDL_SCANCODE_KP_MINUS:     return 0x4a;
      case SDL_SCANCODE_KP_4:         return 0x4b;
      case SDL_SCANCODE_KP_5:         return 0x4c;
      case SDL_SCANCODE_KP_6:         return 0x4d;
      case SDL_SCANCODE_KP_PLUS:      return 0x4e;
      case SDL_SCANCODE_KP_1:         return 0x4f;
      case SDL_SCANCODE_KP_2:         return 0x50;
      case SDL_SCANCODE_KP_3:         return 0x51;
      case SDL_SCANCODE_KP_0:         return 0x52;
      case SDL_SCANCODE_KP_PERIOD:    return 0x53;
      case SDL_SCANCODE_PAUSE:        return sc_Pause;
      case SDL_SCANCODE_UP:           return 0x5a;
      case SDL_SCANCODE_DOWN:         return 0x5b;
      case SDL_SCANCODE_LEFT:         return 0x5c;
      case SDL_SCANCODE_RIGHT:        return 0x5d;
      case SDL_SCANCODE_INSERT:       return 0x5e;
      case SDL_SCANCODE_DELETE:       return 0x5f;
      case SDL_SCANCODE_HOME:         return 0x61;
      case SDL_SCANCODE_END:          return 0x62;
      case SDL_SCANCODE_PAGEUP:       return 0x63;
      case SDL_SCANCODE_PAGEDOWN:     return 0x64;
      case SDL_SCANCODE_RALT:         return 0x65;
      case SDL_SCANCODE_RCTRL:        return 0x66;
      case SDL_SCANCODE_KP_DIVIDE:    return 0x67;
      case SDL_SCANCODE_KP_ENTER:     return 0x68;
      case SDL_SCANCODE_PRINTSCREEN:  return 0x69;
      default:                        return 0;
      }
   }

/* What KB_Isr did with one decoded make/break code (original logic). */
void KB_KeyEvent( int scancode, boolean keypressed )
   {
   char c;

   if ( !keypressed )
      {
      KB_KeyDown[ scancode ] = false;
      }
   else
      {
      KB_KeyDown[ scancode ] = true;
      KB_LastScan = scancode;

      if ( !KB_KeypadActive() && ( ( ( scancode >= 0x47 ) && ( scancode <= 0x53 ) ) || ( ( scancode >= 0x67 ) && ( scancode <= 0x68 ) ) ||
           ( scancode == 0x37 ) ) )
         {
         c = 0;
         }
      else
         {
         if ( KB_KeyDown[ sc_RightShift ] || KB_KeyDown[ sc_LeftShift ] )
            c = ShiftNames[ scancode ];
         else
            c = ASCIINames[ scancode ];
         }

      KB_Addch( c );
      if ( c == 0 )
         KB_Addch( scancode );
      }
   }

/* Called by ServiceEvents (sdl_vid.c) for every SDL key event. */
void KB_PortKeyEvent( SDL_Scancode sc, boolean down )
   {
   byte key = ScanFromSDL( sc );

   if ( !key )
      return;
   if ( key == sc_Pause )
      {
      // The PC Pause key has no break code; it toggles, as KB_Isr made it
      if ( down )
         KB_KeyDown[ sc_Pause ] = !KB_KeyDown[ sc_Pause ];
      return;
      }
   if ( down && KB_KeyDown[ sc_Pause ] )
      KB_KeyDown[ sc_Pause ] = false;
   KB_KeyEvent( key, down );
   }

boolean KB_KeyWaiting( void )
   {
   return( Keyhead != Keytail );
   }

char KB_Getch( void )
   {
   char key;

   while ( !KB_KeyWaiting() )
      {
      ServiceEvents();
      SDL_Delay( 1 );
      }

   key = KeyboardQueue[ Keyhead ];
   Keyhead = ( Keyhead + 1 ) & ( KEYQUEUESIZE - 1 );
   return( key );
   }

void KB_Addch( char ch )
   {
   int tmp;

   tmp = ( Keytail + 1 ) & ( KEYQUEUESIZE - 1 );
   if ( tmp != Keyhead )
      {
      KeyboardQueue[ Keytail ] = ch;
      Keytail = tmp;
      }
   }

void KB_TurnKeypadOn( void )
   {
   KeyPadActive = true;
   }

void KB_TurnKeypadOff( void )
   {
   KeyPadActive = false;
   }

boolean KB_KeypadActive( void )
   {
   return( KeyPadActive );
   }

void KB_FlushKeyboardQueue( void )
   {
   Keyhead = 0;
   Keytail = 0;
   }

void KB_ClearKeysDown( void )
   {
   KB_LastScan = 0;
   memset( ( void * )KB_KeyDown, 0, sizeof( KB_KeyDown ) );
   }

char *KB_ScanCodeToString( kb_scancode scancode )
   {
   if ( scancode >= MAXSCANCODES )
      scancode = 0;
   return( ScanStrings[ scancode ] );
   }

kb_scancode KB_StringToScanCode( char *string )
   {
   kb_scancode i;

   for ( i = 0; i < MAXSCANCODES; i++ )
      {
      if ( !SDL_strcasecmp( ScanStrings[ i ], string ) )
         return( i );
      }
   return( 0 );
   }

void KB_Startup( void )
   {
   if ( KeyboardStarted )
      return;
   KeyboardStarted = true;
   KeyPadActive = false;
   KB_FlushKeyboardQueue();
   KB_ClearKeysDown();
   printf( "KB_Startup: Keyboard Started\n" );
   }

void KB_Shutdown( void )
   {
   if ( !KeyboardStarted )
      return;
   KeyboardStarted = false;
   KB_FlushKeyboardQueue();
   KB_ClearKeysDown();
   }
