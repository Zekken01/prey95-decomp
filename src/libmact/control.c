/*
 * control.c -- MACT control (keyboard/mouse/joystick/external) library
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <conio.h>
#include <i86.h>

typedef long int32;
typedef int32 boolean;
typedef unsigned char byte;
typedef unsigned short word;
typedef unsigned long uint32;
typedef int32 fixed;
typedef byte kb_scancode;

#define true  1
#define false 0

#define MAXBUTTONS         8
#define CONTROL_NUM_FLAGS  64
#define MaxJoys            2
#define MaxJoyValue        4990          // guess (0x137E)
#define MINJOYSTICKVALUE   0             // guess
#define MAXCONTROLVALUE    0x7fff
#define BUTTONUNDEFINED    0x7f
#define KEYUNDEFINED       0x7f
#define EXTERNALBUTTONUNDEFINED -1
#define CONTROL_ID         0xdead
#define DEFAULTMOUSESENSITIVITY 0x8000   // guess

#define THRESHOLD          0x1000        // guess
#define MINTHRESHOLD       0x0800        // guess

#define INSTANT_ONOFF      0
#define TOGGLE_ONOFF       1

#define EXTERNAL_GetButtons  1           // guess
#define EXTERNAL_GetMovement 2           // guess

// keyboard scan codes used here (old MACT numbering) -- guess names
#define sc_Escape      0x01
#define sc_Enter       0x1c
#define sc_Space       0x39
#define sc_kpad_8      0x48
#define sc_kpad_4      0x4b
#define sc_kpad_6      0x4d
#define sc_kpad_2      0x50
#define sc_UpArrow     0x5a
#define sc_DownArrow   0x5b
#define sc_LeftArrow   0x5c
#define sc_RightArrow  0x5d

typedef enum
   {
   dir_North,
   dir_NorthEast,
   dir_East,
   dir_SouthEast,
   dir_South,
   dir_SouthWest,
   dir_West,
   dir_NorthWest,
   dir_None
   } direction;

typedef enum
   {
   controltype_keyboard,
   controltype_keyboardandmouse,
   controltype_keyboardandjoystick,
   controltype_keyboardandexternal,
   controltype_keyboardandgamepad
   } controltype;

typedef struct
   {
   boolean   button0;
   boolean   button1;
   direction dir;
   } UserInput;

typedef struct
   {
   fixed     dx;
   fixed     dy;
   fixed     dz;
   fixed     dyaw;
   fixed     dpitch;
   fixed     droll;
   } ControlInfo;

typedef struct
   {
   byte active     : 1;
   byte used       : 1;
   byte toggle     : 1;
   byte buttonheld : 1;
   byte cleared    : 1;
   } controlflags;

typedef struct
   {
   kb_scancode key1;
   kb_scancode key2;
   } controlkeymaptype;

typedef struct
   {
   int32 singleclicked;
   int32 doubleclicked;
   } controlbuttontype;

typedef struct
   {
   word     joyMinX;
   word     joyMinY;
   word     threshMinX;
   word     threshMinY;
   word     threshMaxX;
   word     threshMaxY;
   word     joyMaxX;
   word     joyMaxY;
   word     joyMultXL;
   word     joyMultYL;
   word     joyMultXH;
   word     joyMultYH;
   } JoystickDef;

typedef struct
   {
   word         id;
   short        intnum;
   int32        command;
   ControlInfo  info;
   int32        buttonstate;
   int32        buttonmap[MAXBUTTONS][2];
   } ExternalControlInfo;

// joystick.asm
extern byte Joy_ys;
extern byte Joy_xs;
extern byte Joy_yb;
extern byte Joy_xb;
extern word Joy_y;
extern word Joy_x;
void JoyStick_Vals( void );
#pragma aux JoyStick_Vals modify [eax ebx ecx edx esi edi];

// vidmsdos.c / keyboard.c / util_lib.c
void    ServiceEvents( void );
boolean MOUSE_Init( void );
int32   MOUSE_GetButtons( void );
void    MOUSE_GetDelta( int32 *x, int32 *y );
extern volatile byte KB_KeyDown[];
void    Error (char *error, ...);
byte    CheckParm (char *check);
extern char **_argv;

int32 FixedMulShift( int32 a, int32 b, int32 shift );
#pragma aux FixedMulShift = \
   "imul ebx"               \
   "shrd eax,edx,cl"        \
   parm [eax] [ebx] [ecx] value [eax] modify [edx];

boolean CONTROL_GamePadPresent  = false;
boolean CONTROL_MouseEnabled    = false;
boolean CONTROL_ExternalEnabled = false;
boolean CONTROL_JoystickEnabled = false;
byte    CONTROL_JoystickPort    = 0;
static int32 CONTROL_MouseSensitivity = DEFAULTMOUSESENSITIVITY;

static int32 CONTROL_DeviceButtonState[MAXBUTTONS];
static int32 CONTROL_ButtonClickedTime[MAXBUTTONS];
static boolean CONTROL_ButtonClickedState[MAXBUTTONS];
static boolean CONTROL_ButtonClicked[MAXBUTTONS];
static byte CONTROL_ButtonClickedCount[MAXBUTTONS];
static controlbuttontype CONTROL_DeviceButtonMapping[MAXBUTTONS];
static controlflags CONTROL_Flags[CONTROL_NUM_FLAGS];
static JoystickDef JoyDefs[MaxJoys];
static controlkeymaptype CONTROL_KeyMapping[CONTROL_NUM_FLAGS];
boolean CONTROL_JoysPresent[MaxJoys];
static int32 ( *GetTime )( void );
static boolean CONTROL_UserInputCleared[3];
static int32 ticrate;
static ExternalControlInfo *CONTROL_External;
static int32 CONTROL_DoubleClickSpeed;
static boolean CONTROL_Started;
uint32 CONTROL_ButtonHeldState1;
uint32 CONTROL_ButtonHeldState2;
boolean CONTROL_MousePresent;
uint32 CONTROL_ButtonState1;
uint32 CONTROL_ButtonState2;

#define BUTTONSET(x,value) \
   ( \
   ((x)>31) ? \
   (CONTROL_ButtonState2 |= ((value)<<((x)-32))) : \
   (CONTROL_ButtonState1 |= ((value)<<(x))) \
   )

#define BUTTONCLEAR(x) \
   ( \
   ((x)>31) ? \
   (CONTROL_ButtonState2 &= (~(1<<((x)-32)))) : \
   (CONTROL_ButtonState1 &= (~(1<<(x)))) \
   )

#define BOUND(x) \
   { \
   if ((x) > MAXCONTROLVALUE) (x) = MAXCONTROLVALUE; \
   if ((x) < -MAXCONTROLVALUE) (x) = -MAXCONTROLVALUE; \
   }

void CONTROL_GetUserInput( UserInput *info );
void CONTROL_GetButtonInput( void );
void CONTROL_MapButton( int32 whichfunction, int32 whichbutton, boolean clicked );

/*
===================
=
= CONTROL_GetMouseDelta
=
===================
*/

void CONTROL_GetMouseDelta( int32 *x, int32 *y )
   {
   MOUSE_GetDelta( x, y );
   *x <<= 5;
   *y <<= 6;
   if (abs(*x) > abs(*y))
      *y /= 3;
   else
      *x /= 3;
   *x = FixedMulShift( *x, CONTROL_MouseSensitivity, 15 );
   }

/*
===================
=
= CONTROL_GetMouseSensitivity
=
===================
*/

int32 CONTROL_GetMouseSensitivity( void )
   {
   return( CONTROL_MouseSensitivity - 0x1000 );
   }

/*
===================
=
= CONTROL_SetMouseSensitivity
=
===================
*/

void CONTROL_SetMouseSensitivity( int32 newsensitivity )
   {
   CONTROL_MouseSensitivity = newsensitivity + 0x1000;
   }

/*
===================
=
= CONTROL_GetMouseButtons
=
===================
*/

int32 CONTROL_GetMouseButtons( void )
   {
   return( MOUSE_GetButtons() );
   }

/*
===================
=
= CONTROL_StartMouse
=
===================
*/

boolean CONTROL_StartMouse( void )
   {
   return( MOUSE_Init() );
   }

/*
===================
=
= CONTROL_GetJoyAbs
=
===================
*/

void CONTROL_GetJoyAbs( word joy, word *x, word *y )
   {
   if (joy)
      {
      Joy_y = 0; Joy_x = 0; Joy_xs = 2; Joy_ys = 3; Joy_xb = 4; Joy_yb = 8;
      }
   else
      {
      Joy_x = 0; Joy_y = 0; Joy_yb = 2; Joy_ys = 1; Joy_xb = 1; Joy_xs = 0;
      }
   JoyStick_Vals();
   *x = Joy_x;
   *y = Joy_y;
   }

/*
===================
=
= CONTROL_GetJoyDelta
=
===================
*/

void CONTROL_GetJoyDelta( word joy, int32 *dx, int32 *dy )
   {
   word x;
   word y;
   JoystickDef *def;

   CONTROL_GetJoyAbs( joy, &x, &y );
   def = &JoyDefs[joy];

   if (x < def->threshMinX)
      {
      if (x < def->joyMinX)
         x = def->joyMinX;
      x = -(x - def->threshMinX);
      x *= def->joyMultXL;
      *dx = -x;
      }
   else if (x > def->threshMaxX)
      {
      if (x > def->joyMaxX)
         x = def->joyMaxX;
      x = x - def->threshMaxX;
      x *= def->joyMultXH;
      *dx = x;
      }
   else
      {
      *dx = 0;
      }

   if (y < def->threshMinY)
      {
      if (y < def->joyMinY)
         y = def->joyMinY;
      y = -(y - def->threshMinY);
      y *= def->joyMultYL;
      *dy = -y;
      }
   else if (y > def->threshMaxY)
      {
      if (y > def->joyMaxY)
         y = def->joyMaxY;
      y = y - def->threshMaxY;
      y *= def->joyMultYH;
      *dy = y;
      }
   else
      {
      *dy = 0;
      }
   }

/*
===================
=
= CONTROL_JoyButtons
=
===================
*/

byte CONTROL_JoyButtons( word joy )
   {
   byte buttons;
   byte mask;

   buttons = inp( 0x201 );
   if (joy)
      {
      buttons >>= 6;
      }
   else
      {
      buttons >>= 4;
      }

   if (CONTROL_GamePadPresent && !joy)
      {
      mask = 0xf;
      }
   else
      {
      mask = 0x3;
      }

   buttons &= mask;

   buttons ^= mask;

   return( buttons );
   }

/*
===================
=
= CONTROL_SetJoyScale
=
===================
*/

void CONTROL_SetJoyScale( word joy )
   {
   JoystickDef *def;
   int32 scale;
   int32 range;

   if (CONTROL_GamePadPresent)
      scale = 0xa00;
   else
      scale = 0x2000;

   def = &JoyDefs[joy];

   range = def->threshMinX - def->joyMinX;
   if (range == 0)
      range = 1;
   def->joyMultXL = scale / range;
   range = def->joyMaxX - def->threshMaxX;
   if (range == 0)
      range = 1;
   def->joyMultXH = scale / range;
   range = def->threshMinY - def->joyMinY;
   if (range == 0)
      range = 1;
   def->joyMultYL = scale / range;
   range = def->joyMaxY - def->threshMaxY;
   if (range == 0)
      range = 1;
   def->joyMultYH = scale / range;
   }

/*
===================
=
= CONTROL_SetupJoy
=
===================
*/

void CONTROL_SetupJoy
   (
   word joy,
   word minx,
   word maxx,
   word miny,
   word maxy,
   word centerx,
   word centery
   )
   {
   JoystickDef *def;
   word threshold;

   def = &JoyDefs[joy];

   def->joyMinX = minx;
   def->joyMaxX = maxx;
   threshold = (maxx - minx) / 3;
   def->threshMinX = centerx - threshold;
   def->threshMaxX = centerx + threshold;

   def->joyMinY = miny;
   def->joyMaxY = maxy;
   threshold = (maxy - miny) / 3;
   def->threshMinY = centery - threshold;
   def->threshMaxY = centery + threshold;

   CONTROL_SetJoyScale( joy );
   }

/*
===================
=
= CONTROL_ClearUserInput
=
===================
*/

void CONTROL_ClearUserInput( UserInput *info );

/*
===================
=
= CONTROL_CenterJoystick
=
===================
*/

void CONTROL_CenterJoystick
   (
   void ( *CenterCenter )( void ),
   void ( *UpperLeft )( void ),
   void ( *LowerRight )( void )
   )
   {
   UserInput info;
   word minx;
   word centery;
   word centerx;
   word maxy;
   word maxx;
   word miny;

   CenterCenter();
   memset( &info, 0, sizeof( info ) );
   while ( (!info.button0) && (!info.button1) )
      {
      CONTROL_GetUserInput( &info );
      }
   CONTROL_GetJoyAbs( CONTROL_JoystickPort, &centerx, &centery );
   CONTROL_ClearUserInput( &info );

   UpperLeft();
   memset( &info, 0, sizeof( info ) );
   while ( (!info.button0) && (!info.button1) )
      {
      CONTROL_GetUserInput( &info );
      }
   CONTROL_GetJoyAbs( CONTROL_JoystickPort, &minx, &miny );
   CONTROL_ClearUserInput( &info );

   LowerRight();
   memset( &info, 0, sizeof( info ) );
   while ( (!info.button0) && (!info.button1) )
      {
      CONTROL_GetUserInput( &info );
      }
   CONTROL_GetJoyAbs( CONTROL_JoystickPort, &maxx, &maxy );
   CONTROL_ClearUserInput( &info );

   if (abs(minx - maxx) < (centerx / 4))
      {
      minx = 0;
      maxx = centerx * 2;
      }
   if (abs(miny - maxy) < (centery / 4))
      {
      miny = 0;
      maxy = centery * 2;
      }

   CONTROL_SetupJoy( CONTROL_JoystickPort, minx, maxx, miny, maxy, centerx, centery );
   }

/*
===================
=
= CONTROL_StartJoy
=
===================
*/

boolean CONTROL_StartJoy( word joy )
   {
   word x, y;

   CONTROL_GetJoyAbs( joy, &x, &y );

   if ((x == 0) || (x > MaxJoyValue))
      {
      return( false );
      }
   if ((y == 0) || (y > MaxJoyValue))
      {
      return( false );
      }

   CONTROL_SetupJoy( joy, 0, x*2, 0, y*2, x, y );
   return( true );
   }

/*
===================
=
= CONTROL_ShutJoy
=
===================
*/

void CONTROL_ShutJoy( word joy )
   {
   CONTROL_JoysPresent[joy] = false;
   }

/*
===================
=
= CONTROL_ExternalStartup
=
===================
*/

void CONTROL_ExternalStartup( void )
   {
   int32 i;
   char *parm = "control";

   if (CONTROL_ExternalEnabled)
      return;

   i = CheckParm( parm );
   if (i == 0)
      {
      printf( "CONTROL_Startup: %s parameter is not present on the command line\n", parm );
      return;
      }
   i++;
   CONTROL_External = (ExternalControlInfo *) atol( _argv[i] );
   if (CONTROL_External->id != CONTROL_ID)
      {
      printf( "CONTROL_Startup: External API is incompatible with this version. id=%ld\n", CONTROL_External->id );
      return;
      }
   printf( "CONTROL_Startup: External controller found on vector %x\n", CONTROL_External->intnum );
   CONTROL_ExternalEnabled = true;
   }

/*
===================
=
= CONTROL_ExternalSetup
=
===================
*/

void CONTROL_ExternalSetup( void )
   {
   int32 i;
   int32 j;

   for (i=0;i<MAXBUTTONS;i++)
      {
      j = CONTROL_External->buttonmap[i][0];
      if (j != EXTERNALBUTTONUNDEFINED)
         CONTROL_MapButton( j, i, false );
      j = CONTROL_External->buttonmap[i][1];
      if (j != EXTERNALBUTTONUNDEFINED)
         CONTROL_MapButton( j, i, true );
      }
   }

/*
===================
=
= CONTROL_PollExternalButtons
=
===================
*/

int32 CONTROL_PollExternalButtons( void )
   {
   union REGS inregs, outregs;

   if (!CONTROL_ExternalEnabled)
      return( 0 );

   CONTROL_External->command = EXTERNAL_GetButtons;

   int386( CONTROL_External->intnum, &inregs, &outregs );

   return( CONTROL_External->buttonstate );
   }

/*
===================
=
= CONTROL_PollExternalMovement
=
===================
*/

void CONTROL_PollExternalMovement( ControlInfo *info )
   {
   union REGS inregs, outregs;

   if (!CONTROL_ExternalEnabled)
      return;

   CONTROL_External->command = EXTERNAL_GetMovement;

   int386( CONTROL_External->intnum, &inregs, &outregs );

   memcpy( info, &CONTROL_External->info, sizeof( ControlInfo ) );
   }

/*
===================
=
= CONTROL_CheckRange
=
===================
*/

void CONTROL_CheckRange( int32 which )
   {
   if ((which < 0) || (which >= CONTROL_NUM_FLAGS))
      {
      Error( "CONTROL_CheckRange : Index %d out of valid range for %d control flags.",
             which, CONTROL_NUM_FLAGS );
      }
   }

/*
===================
=
= CONTROL_SetFlag
=
===================
*/

void CONTROL_SetFlag( int32 which, boolean active )
   {
   CONTROL_CheckRange( which );

   if (CONTROL_Flags[which].toggle == INSTANT_ONOFF)
      {
      CONTROL_Flags[which].active = active;
      }
   else
      {
      if (active)
         {
         if (CONTROL_Flags[which].buttonheld == false)
            {
            CONTROL_Flags[which].active = !CONTROL_Flags[which].active;
            CONTROL_Flags[which].buttonheld = true;
            }
         }
      else
         {
         CONTROL_Flags[which].buttonheld = false;
         }
      }
   }

/*
===================
=
= CONTROL_KeyboardFunctionPressed
=
===================
*/

boolean CONTROL_KeyboardFunctionPressed( int32 which )
   {
   boolean key1, key2;

   key1 = false;
   CONTROL_CheckRange( which );
   if (CONTROL_Flags[which].used)
      {
      key1 = KB_KeyDown[ CONTROL_KeyMapping[which].key1 ] ? true : false;
      key2 = KB_KeyDown[ CONTROL_KeyMapping[which].key2 ] ? true : false;
      key1 |= key2;
      }

   return( key1 );
   }

/*
===================
=
= CONTROL_ClearKeyboardFunction
=
===================
*/

void CONTROL_ClearKeyboardFunction( int32 which )
   {
   CONTROL_CheckRange( which );
   if (CONTROL_Flags[which].used)
      {
      KB_KeyDown[ CONTROL_KeyMapping[which].key1 ] = 0;
      KB_KeyDown[ CONTROL_KeyMapping[which].key2 ] = 0;
      }
   }

/*
===================
=
= CONTROL_DefineFlag
=
===================
*/

void CONTROL_DefineFlag( int32 which, boolean toggle )
   {
   CONTROL_CheckRange( which );

   CONTROL_Flags[which].toggle = toggle;
   CONTROL_Flags[which].used = true;
   CONTROL_Flags[which].active = false;
   CONTROL_Flags[which].buttonheld = false;
   CONTROL_Flags[which].cleared = 0;
   }

/*
===================
=
= CONTROL_FlagActive
=
===================
*/

boolean CONTROL_FlagActive( int32 which )
   {
   CONTROL_CheckRange( which );
   return( CONTROL_Flags[which].used );
   }

/*
===================
=
= CONTROL_MapKey
=
===================
*/

void CONTROL_MapKey( int32 which, kb_scancode key1, kb_scancode key2 )
   {
   CONTROL_CheckRange( which );

   CONTROL_KeyMapping[which].key1 = key1;
   CONTROL_KeyMapping[which].key2 = key2;
   }

/*
===================
=
= CONTROL_MapButton
=
===================
*/

void CONTROL_MapButton
   (
   int32 whichfunction,
   int32 whichbutton,
   boolean clicked
   )
   {
   CONTROL_CheckRange( whichfunction );

   if ((whichbutton < 0) || (whichbutton >= MAXBUTTONS))
      {
      Error( "CONTROL_MapButton : button %d out of valid range for %d buttons.",
             whichbutton, MAXBUTTONS );
      }

   if (clicked)
      CONTROL_DeviceButtonMapping[whichbutton].doubleclicked = whichfunction;
   else
      CONTROL_DeviceButtonMapping[whichbutton].singleclicked = whichfunction;
   }

/*
===================
=
= CONTROL_ClearFlags
=
===================
*/

void CONTROL_ClearFlags( void )
   {
   int32 i;

   for (i=0;i<CONTROL_NUM_FLAGS;i++)
      {
      CONTROL_Flags[i].used = false;
      }
   }

/*
===================
=
= CONTROL_ClearAssignments
=
===================
*/

void CONTROL_ClearAssignments( void )
   {
   memset( CONTROL_DeviceButtonMapping, BUTTONUNDEFINED, sizeof( CONTROL_DeviceButtonMapping ) );
   memset( CONTROL_KeyMapping, KEYUNDEFINED, sizeof( CONTROL_KeyMapping ) );
   }

/*
===================
=
= CONTROL_GetDeviceButtons
=
===================
*/

void CONTROL_GetDeviceButtons( void )
   {
   int32 t;
   byte buttons;
   int32 i;

   t = GetTime();

   buttons = 0;

   if (CONTROL_MouseEnabled)
      buttons = MOUSE_GetButtons();

   if (CONTROL_JoystickEnabled)
      buttons = CONTROL_JoyButtons( CONTROL_JoystickPort );

   if (CONTROL_ExternalEnabled)
      buttons = CONTROL_PollExternalButtons();

   for (i=0;i<MAXBUTTONS;i++)
      {
      CONTROL_DeviceButtonState[i] = (buttons >> i) & 1;

      CONTROL_ButtonClickedState[i] = false;

      if (CONTROL_DeviceButtonState[i])
         {
         if (CONTROL_ButtonClicked[i] == false)
            {
            CONTROL_ButtonClicked[i] = true;

            if ((CONTROL_ButtonClickedCount[i] == 0) || (t >= CONTROL_ButtonClickedTime[i]))
               {
               CONTROL_ButtonClickedTime[i] = t + CONTROL_DoubleClickSpeed;
               CONTROL_ButtonClickedCount[i] = 1;
               }
            else
               {
               CONTROL_ButtonClickedState[i] = true;
               CONTROL_ButtonClickedTime[i] = 0;
               CONTROL_ButtonClickedCount[i] = 2;
               }
            }
         else
            {
            if (CONTROL_ButtonClickedCount[i] == 2)
               {
               CONTROL_ButtonClickedState[i] = true;
               }
            }
         }
      else
         {
         if (CONTROL_ButtonClickedCount[i] == 2)
            {
            CONTROL_ButtonClickedCount[i] = 0;
            }
         CONTROL_ButtonClicked[i] = false;
         }
      }
   }

/*
===================
=
= CONTROL_ButtonFunctionPressed
=
===================
*/

boolean CONTROL_ButtonFunctionPressed( int32 whichbutton )
   {
   boolean function;
   int32 i;

   function = false;
   CONTROL_CheckRange( whichbutton );
   if (CONTROL_Flags[whichbutton].used)
      {
      for (i=0;i<MAXBUTTONS;i++)
         {
         if (whichbutton == CONTROL_DeviceButtonMapping[i].doubleclicked)
            function |= CONTROL_ButtonClickedState[i];
         if (whichbutton == CONTROL_DeviceButtonMapping[i].singleclicked)
            function |= CONTROL_DeviceButtonState[i];
         }
      }

   if (function)
      function |= true;

   return( function );
   }

/*
===================
=
= CONTROL_GetMovementInput
=
===================
*/

void CONTROL_GetMovementInput( ControlInfo *info )
   {
   memset( info, 0, sizeof( ControlInfo ) );

   if (CONTROL_MouseEnabled)
      CONTROL_GetMouseDelta( &info->dyaw, &info->dz );

   if (CONTROL_JoystickEnabled)
      CONTROL_GetJoyDelta( CONTROL_JoystickPort, &info->dyaw, &info->dz );

   if (CONTROL_ExternalEnabled)
      CONTROL_PollExternalMovement( info );

   BOUND( info->dx );
   BOUND( info->dy );
   BOUND( info->dz );
   BOUND( info->dyaw );
   BOUND( info->dpitch );
   BOUND( info->droll );
   }

/*
===================
=
= CONTROL_GetUserInput
=
===================
*/

void CONTROL_GetUserInput( UserInput *info )
   {
   ControlInfo ci;

   CONTROL_GetButtonInput();

   CONTROL_GetMovementInput( &ci );

   if (abs(ci.dyaw) > abs(ci.dz))
      ci.dz /= 3;
   else
      ci.dyaw /= 3;

   info->dir = dir_None;

   if (CONTROL_UserInputCleared[0])
      {
      if (ci.dz <= -MINTHRESHOLD)
         {
         info->dir = dir_North;
         }
      else if (ci.dz >= MINTHRESHOLD)
         {
         info->dir = dir_South;
         }
      else if (ci.dyaw <= -MINTHRESHOLD)
         {
         info->dir = dir_West;
         }
      else if (ci.dyaw >= MINTHRESHOLD)
         {
         info->dir = dir_East;
         }
      }
   else
      {
      if (ci.dz <= -THRESHOLD)
         {
         info->dir = dir_North;
         }
      else if (ci.dz >= THRESHOLD)
         {
         info->dir = dir_South;
         }
      else if (ci.dyaw <= -THRESHOLD)
         {
         info->dir = dir_West;
         }
      else if (ci.dyaw >= THRESHOLD)
         {
         info->dir = dir_East;
         }
      }

   info->button0 = CONTROL_DeviceButtonState[0];
   info->button1 = CONTROL_DeviceButtonState[1];

   if (KB_KeyDown[sc_UpArrow] || KB_KeyDown[sc_kpad_8])
      {
      info->dir = dir_North;
      }
   else if (KB_KeyDown[sc_DownArrow] || KB_KeyDown[sc_kpad_2])
      {
      info->dir = dir_South;
      }
   else if (KB_KeyDown[sc_LeftArrow] || KB_KeyDown[sc_kpad_4])
      {
      info->dir = dir_West;
      }
   else if (KB_KeyDown[sc_RightArrow] || KB_KeyDown[sc_kpad_6])
      {
      info->dir = dir_East;
      }

   if (KB_KeyDown[sc_Space] || KB_KeyDown[sc_Enter])
      {
      info->button0 = true;
      }
   if (KB_KeyDown[sc_Escape])
      {
      info->button1 = true;
      }

   if (CONTROL_UserInputCleared[0])
      {
      if (info->dir == dir_None)
         CONTROL_UserInputCleared[0] = false;
      else
         info->dir = dir_None;
      }

   if (CONTROL_UserInputCleared[1])
      {
      if (!info->button0)
         CONTROL_UserInputCleared[1] = false;
      else
         info->button0 = false;
      }

   if (CONTROL_UserInputCleared[2])
      {
      if (!info->button1)
         CONTROL_UserInputCleared[2] = false;
      else
         info->button1 = false;
      }
   }

/*
===================
=
= CONTROL_ClearUserInput
=
===================
*/

void CONTROL_ClearUserInput( UserInput *info )
   {
   switch (info->dir)
      {
      case dir_North:
      case dir_South:
      case dir_East:
      case dir_West:
         CONTROL_UserInputCleared[0] = true;
         break;
      default:
         break;
      }
   if (info->button0)
      CONTROL_UserInputCleared[1] = true;
   if (info->button1)
      CONTROL_UserInputCleared[2] = true;
   }

/*
===================
=
= CONTROL_ClearButton
=
===================
*/

void CONTROL_ClearButton( int32 whichbutton )
   {
   CONTROL_CheckRange( whichbutton );
   BUTTONCLEAR( whichbutton );
   CONTROL_Flags[whichbutton].cleared = true;
   }

/*
===================
=
= CONTROL_GetButtonInput
=
===================
*/

void CONTROL_GetButtonInput( void )
   {
   int32 i;
   boolean val;

   ServiceEvents();

   CONTROL_GetDeviceButtons();

   CONTROL_ButtonHeldState1 = CONTROL_ButtonState1;
   CONTROL_ButtonHeldState2 = CONTROL_ButtonState2;
   CONTROL_ButtonState1 = 0;
   CONTROL_ButtonState2 = 0;

   for (i=0;i<CONTROL_NUM_FLAGS;i++)
      {
      val = CONTROL_KeyboardFunctionPressed( i );
      val |= CONTROL_ButtonFunctionPressed( i );
      CONTROL_SetFlag( i, val );
      if (CONTROL_Flags[i].cleared)
         {
         if (!CONTROL_Flags[i].active)
            CONTROL_Flags[i].cleared = false;
         }
      else
         {
         BUTTONSET( i, CONTROL_Flags[i].active );
         }
      }
   CONTROL_ButtonHeldState1 &= CONTROL_ButtonState1;
   CONTROL_ButtonHeldState2 &= CONTROL_ButtonState2;
   }

/*
===================
=
= CONTROL_WaitRelease
=
===================
*/

void CONTROL_WaitRelease( void )
   {
   UserInput info;

   do
      {
      do
         {
         CONTROL_GetUserInput( &info );
         }
      while (info.dir != dir_None);
      }
   while (info.button0 || info.button1);
   }

/*
===================
=
= CONTROL_Ack
=
===================
*/

void CONTROL_Ack( void )
   {
   boolean b1, b2;
   UserInput info, oldinfo;

   CONTROL_GetUserInput( &oldinfo );

   do
      {
      CONTROL_GetUserInput( &info );

      if (info.button0 == false)
         oldinfo.button0 = false;

      if (info.button1 == false)
         oldinfo.button1 = false;

      b1 = (oldinfo.button0 == false) && (info.button0 != false);
      b2 = (oldinfo.button1 == false) && (info.button1 != false);
      }
   while (!b1 && !b2);
   }

/*
===================
=
= CONTROL_Startup
=
===================
*/

void CONTROL_Startup
   (
   controltype which,
   int32 ( *TimeFunction )( void ),
   int32 ticspersecond
   )
   {
   boolean mouse;
   boolean joystick;
   boolean external;
   word i;

   if (CONTROL_Started == true)
      return;

   GetTime = TimeFunction;
   ticrate = ticspersecond;
   CONTROL_DoubleClickSpeed = (ticspersecond*57)/100;
   if (CONTROL_DoubleClickSpeed <= 0)
      CONTROL_DoubleClickSpeed = 1;

   mouse = false;
   joystick = false;
   external = false;
   CONTROL_GamePadPresent = false;
   switch (which)
      {
      case controltype_keyboardandmouse:
         mouse = true;
         break;
      case controltype_keyboardandgamepad:
         CONTROL_GamePadPresent = true;
         joystick = true;
         break;
      case controltype_keyboardandjoystick:
         joystick = true;
         break;
      case controltype_keyboardandexternal:
         external = true;
         break;
      }

   CONTROL_MousePresent = false;
   if (mouse)
      CONTROL_MousePresent = MOUSE_Init();

   if (!CONTROL_MousePresent)
      {
      CONTROL_MouseEnabled = false;
      }
   else
      {
      printf( "CONTROL_Startup: Mouse Present\n" );
      CONTROL_MouseEnabled = true;
      }

   for (i=0;i<MaxJoys;i++)
      {
      CONTROL_JoysPresent[i] = false;
      if (joystick)
         {
         CONTROL_JoysPresent[i] = CONTROL_StartJoy( i );
         if (CONTROL_JoysPresent[i])
            {
            CONTROL_JoystickEnabled = true;
            if ((i == 0) && CONTROL_GamePadPresent)
               {
               printf( "CONTROL_Startup: GamePad Present\n" );
               }
            else if (!CONTROL_GamePadPresent)
               {
               printf( "CONTROL_Startup: Joystick %d Present\n", i );
               }
            }
         }
      }

   if (external)
      CONTROL_ExternalStartup();

   CONTROL_ButtonState1 = 0;
   CONTROL_ButtonState2 = 0;
   CONTROL_ButtonHeldState1 = 0;
   CONTROL_ButtonHeldState2 = 0;
   memset( CONTROL_UserInputCleared, 0, sizeof( CONTROL_UserInputCleared ) );

   CONTROL_ClearFlags();

   if (CONTROL_ExternalEnabled)
      CONTROL_ExternalSetup();

   CONTROL_Started = true;
   }

/*
===================
=
= CONTROL_Shutdown
=
===================
*/

void CONTROL_Shutdown( void )
   {
   word i;

   if (!CONTROL_Started)
      return;

   for (i=0;i<MaxJoys;i++)
      CONTROL_ShutJoy( i );

   CONTROL_Started = false;
   }
