#ifndef _input_h
#define _input_h

typedef struct
   {
   float x;
   float y;
   float z;
   } vector3;

typedef struct
   {
   int      pad0[ 3 ];          // 0x00 guess
   vector3  right;              // 0x0C guess
   vector3  up;                 // 0x18 guess
   vector3  normal;             // 0x24 viewnormal
   vector3  frustum[ 3 ];       // 0x30 guess
   vector3  corner;             // 0x54 guess
   vector3  origin;             // 0x60 viewpoint
   vector3  velocity;           // 0x6C guess
   float    cosfov;             // 0x78 guess
   float    sinfov;             // 0x7C guess
   float    cosedge;            // 0x80 guess
   float    fov;                // 0x84 guess (159.8)
   float    fixedfov;           // 0x88 guess (fov * 65536)
   int      pad8c[ 3 ];         // 0x8C guess
   } camera_t;                  // 0x98

typedef struct
   {
   unsigned char  id;           // 0x00
   char           pad1[ 3 ];
   int            numverts;     // 0x04
   void         **verts;        // 0x08
   vector3        normal;       // 0x0C
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   char           rest[ 0x5C - 0x18 ];
   unsigned char *texture_;     // 0x5C
   char           rest60[ 0x18 ];
   unsigned char *shademap_;    // 0x78
   int           *shaderows_;   // 0x7C
   char           rest80[ 0xB0 - 0x80 ];
#else
   char           rest[ 0xB0 - 0x18 ];
#endif
   } polygon_t;                 // 0xB0

typedef struct
   {
   int         numpolys;        // 0x00
   int         numverts;        // 0x04
   int         numnodes;        // 0x08
#ifdef PREY_PORT   /* pointer-sized members, so this agrees with the other headers on x64 */
   int         pad[ 5 ];
   void       *components_[ 3 ]; // 0x20
   void       *nodes_;     // 0x2C
#else
   int         pad[ 9 ];
#endif
   polygon_t  *polys;           // 0x30
   } world_t;

typedef struct
   {
   long dx;
   long dy;
   long dz;
   long dyaw;
   long dpitch;
   long droll;
   } ControlInfo;

extern volatile unsigned char KB_KeyDown[];
extern unsigned long CONTROL_ButtonState1;
extern vector3 UnitGravityVector;
extern unsigned char currdrawmode;
extern unsigned char *display_buffer;
extern unsigned char *Palette;

#define BUTTON( x ) ( ( CONTROL_ButtonState1 >> ( x ) ) & 1 )

int  CLI_Active( void );
void CLI_Enable( void );
void CLI_Disable( void );
void CLI_printf( char *fmt, ... );
int  SafeOpenWrite( const char *filename, int filetype );
int  SafeOpenRead( const char *filename, int filetype );
void SafeWrite( int handle, void *buffer, long count );
void SafeRead( int handle, void *buffer, long count );
void SafeClose( int handle );
int  SafeFileExists( const char *filename );
void *SafeMalloc( long size );
void SafeFree( void *ptr );
void SaveFile( char *filename, void *buffer, long count );
long SaveLBM( unsigned char *source, unsigned char *lbm, unsigned char *palette, long width, long height );
void CONTROL_GetButtonInput( void );
void CONTROL_GetMovementInput( ControlInfo *info );
void VECTOR3_ScaleVector( vector3 *c, vector3 *a, float scale );
void VECTOR3_NormalizeVector( vector3 *a );
vector3 VECTOR3_RotateVAV( vector3 *v, vector3 *axis, float cosa, float sina );
void Accelerate( camera_t *cam, vector3 *accel );
void UpdateCamera( camera_t *cam, vector3 *angles, vector3 *move );

#endif
