//-------------------------------------------------------------------------
// keyboard.c - low level keyboard interrupt handler and key queue
//-------------------------------------------------------------------------

#include <stdio.h>
#include <string.h>
#include <dos.h>
#include <conio.h>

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

static byte PauseScanCode[ 6 ] = { 0xe1, 0x1d, 0x45, 0xe1, 0x9d, 0xc5 };

static void ( __interrupt __far *oldkeyboardisr )( void ) = NULL;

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
static volatile int  PauseCount;
static volatile int  Keyhead;
static volatile int  ExtendedKeyFlag;
volatile kb_scancode KB_LastScan;

/*
=================
=
= KB_KeyEvent
=
=================
*/


































void KB_KeyEvent
   (
   int scancode,
   boolean keypressed
   )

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
           ( scancode == 0x37 ) ) ) {
         c = 0;
         }
      else
         {

         if ( KB_KeyDown[ sc_RightShift ] || KB_KeyDown[ sc_LeftShift ] )
            {

            c = ShiftNames[ scancode ];
            }
         else
            {
            c = ASCIINames[ scancode ];
            }
         }

      KB_Addch( c );
      if ( c == 0 )
         {
         KB_Addch( scancode );
         }
      }
   }

/*
=================
=
= KB_Isr
=
=================
*/






static void __interrupt __far KB_Isr
   (
   void
   )

   {
   int scancode;
   int keyup;
   int key;
   int temp;
   boolean process;
   char c;

   // Get the scan code



   scancode = inp( 0x60 );

   // Tell the XT keyboard controller to clear the key
   temp = inp( 0x61 );
   outp( 0x61, temp | 0x80 );
   outp( 0x61, temp );


   process = true;


   if ( scancode == PauseScanCode[ PauseCount ] )
      {
      PauseCount++;
      if ( PauseCount == 6 )
         {
         scancode = sc_Pause;
         if ( KB_KeyDown[ sc_Pause ] )
            {
            scancode |= 0x80;
            }
         PauseCount = 0;
         }
      else
         {
         process = false;
         }
      }
   if ( process )
      {
      PauseCount = 0;

      if ( KB_KeyDown[ sc_Pause ] )
         {
         KB_KeyDown[ sc_Pause ] = false;
         }

      if ( scancode == 0xe0 )
         {
         ExtendedKeyFlag = true;
         }
      else
         {
         keyup = scancode & 0x80;
         key = scancode & 0x7f;





         if ( ExtendedKeyFlag )
            {
            if ( ( key == sc_LeftShift ) || ( key == sc_RightShift ) )
               {

               scancode = 0;
               }
            else
               {
               key = ExtendedScanCodes[ key ];
               }
            }

         if ( scancode )
            {
            if ( keyup )
               {

               KB_KeyDown[ key ] = false;
               }
            else
               {

               KB_KeyDown[ key ] = true;


               KB_LastScan = key;


               if ( !KB_KeypadActive() && ( ( ( key >= 0x47 ) && ( key <= 0x53 ) ) || ( ( key >= 0x67 ) && ( key <= 0x68 ) ) ||
                    ( key == 0x37 ) ) ) {
                  c = 0;
                  }

               else
                  {
                  if ( KB_KeyDown[ sc_RightShift ] || KB_KeyDown[ sc_LeftShift ] )
                     {



                     c = ShiftNames[ key ];
                     }
                  else
                     {
                     c = ASCIINames[ key ];
                     }
                  }
               if ( c == 0 )
                  {
                  KB_Addch( 0 );
                  KB_Addch( key );
                  }
               else
                  {
                  KB_Addch( c );
                  }
               }
            }

         ExtendedKeyFlag = false;
         }
      }


   outp( 0x20, 0x20 );
   }

/*
=================
=
= KB_KeyWaiting
=
=================
*/




boolean KB_KeyWaiting
   (
   void
   )

   {
   return( Keyhead != Keytail );



   }

/*
=================
=
= KB_Getch
=
=================
*/





char KB_Getch
   (
   void
   )

   {
   char key;


   while ( !KB_KeyWaiting() )
      ServiceEvents();

   key = KeyboardQueue[ Keyhead ];
   Keyhead = ( Keyhead + 1 ) & ( KEYQUEUESIZE - 1 );

   return( key );
   }

/*
=================
=
= KB_Addch
=
=================
*/




void KB_Addch
   (
   char ch
   )

   {
   int tmp;

   tmp = ( Keytail + 1 ) & ( KEYQUEUESIZE - 1 );
   if ( tmp != Keyhead )
      {

      KeyboardQueue[ Keytail ] = ch;
      Keytail = tmp;
      }
   }

/*
=================
=
= KB_TurnKeypadOn
=
=================
*/



void KB_TurnKeypadOn
   (
   void
   )

   {
   KeyPadActive = true;
   }

/*
=================
=
= KB_TurnKeypadOff
=
=================
*/



void KB_TurnKeypadOff
   (
   void
   )

   {
   KeyPadActive = false;
   }

/*
=================
=
= KB_KeypadActive
=
=================
*/



boolean KB_KeypadActive
   (
   void
   )

   {
   return( KeyPadActive );
   }

/*
=================
=
= KB_FlushKeyboardQueue
=
=================
*/



void KB_FlushKeyboardQueue
   (
   void
   )

   {
   Keyhead = 0;
   Keytail = 0;
   }

/*
=================
=
= KB_ClearKeysDown
=
=================
*/




void KB_ClearKeysDown
   (
   void
   )

   {
   KB_LastScan = 0;
   memset( ( void * )KB_KeyDown, 0, sizeof( KB_KeyDown ) );
   }

/*
=================
=
= KB_ScanCodeToString
=
=================
*/


char *KB_ScanCodeToString
   (
   kb_scancode scancode
   )

   {
   if ( scancode >= MAXSCANCODES )
      scancode = 0;
   return( ScanStrings[ scancode ] );
   }

/*
=================
=
= KB_StringToScanCode
=
=================
*/

kb_scancode KB_StringToScanCode
   (
   char *string
   )

   {
   kb_scancode i;
   for ( i = 0; i < MAXSCANCODES; i++ )
      {
      if ( !stricmp( ScanStrings[ i ], string ) )
         {
         return( i );
         }
      }
   return( 0 );
   }

/*
=================
=
= KB_Startup
=
=================
*/


void KB_Startup
   (
   void
   )

   {
   if ( KeyboardStarted ) {
      return; }
   KeyboardStarted = true;

   KeyPadActive = false;
   KB_FlushKeyboardQueue();
   KB_ClearKeysDown();


   PauseCount = 0;
   ExtendedKeyFlag = false;
   oldkeyboardisr = _dos_getvect( 0x09 );
   _dos_setvect( 0x8009, KB_Isr );


   printf( "KB_Startup: Keyboard Started\n" );

   }

/*
=================
=
= KB_Shutdown
=
=================
*/


void KB_Shutdown
   (
   void
   )

   {
   if ( !KeyboardStarted ) return;


   _dos_setvect( 0x09, oldkeyboardisr );
   PauseCount = 0;
   ExtendedKeyFlag = false;

   // Clear out the BIOS keyboard buffer
   *( short * )0x41c = *( short * )0x41a;


   KeyboardStarted = false;

   KB_FlushKeyboardQueue();
   KB_ClearKeysDown();

   }
