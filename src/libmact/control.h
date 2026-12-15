#ifndef _control_h
#define _control_h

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

#endif
