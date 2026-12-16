//-------------------------------------------------------------------------
// clrmap.c - colour map (shading table) construction
//-------------------------------------------------------------------------
typedef unsigned char byte;
typedef long int32;
void *SafeMalloc( int32 size );
typedef struct
   {
   double r;
   double g;
   double b;
   } rgb_t;      // guess
typedef struct
   {
   double y;
   double i;
   double q;
   } yiq_t;      // guess
static byte egargb[ 16 * 3 ] =
   {
   0x00, 0x00, 0x00,  0x00, 0x00, 0xab,  0x00, 0xab, 0x00,  0x00, 0xab, 0xab,
   0xab, 0x00, 0x00,  0xab, 0x00, 0xab,  0xab, 0x57, 0x00,  0xab, 0xab, 0xab,
   0x57, 0x57, 0x57,  0x57, 0x57, 0xff,  0x57, 0xff, 0x57,  0x57, 0xff, 0xff,
   0xff, 0x57, 0x57,  0xff, 0x57, 0xff,  0xff, 0xff, 0x57,  0xff, 0xff, 0xff
   };
byte egacolor[ 16 ];
/*
=================
= RGB_TO_YIQ
=================
*/
void RGB_TO_YIQ ( rgb_t *rgb, yiq_t *yiq )
   {
   yiq->y = 0.2989 * rgb->r + 0.5866 * rgb->g + 0.1144 * rgb->b;
   yiq->i = 0.5959 * rgb->r - 0.2741 * rgb->g - 0.3218 * rgb->b;
   yiq->q = 0.2113 * rgb->r - 0.5227 * rgb->g + 0.3113 * rgb->b;
   }

/*
=================
=
= YIQ_TO_RGB
=
=================
*/

void YIQ_TO_RGB ( yiq_t *yiq, rgb_t *rgb )
   {
   rgb->r = yiq->y + 0.9562 * yiq->i + 0.6210 * yiq->q;
   rgb->g = yiq->y - 0.2717 * yiq->i - 0.6485 * yiq->q;
   rgb->b = yiq->y - 1.1053 * yiq->i + 1.7020 * yiq->q;
   }

/*
=================
=
= CMAP_BuildYIQPalette
=
=================
*/

void CMAP_BuildYIQPalette
   (
   yiq_t **yiqpal,
   byte   *palette,
   byte    start,
   byte    end
   )

   {
   int    i;
   yiq_t *yiq;
   rgb_t  rgb;
   *yiqpal = SafeMalloc( sizeof( yiq_t ) * ( end - start + 1 ) );
   palette += start * 3;
   yiq = *yiqpal;
   for ( i = start; i < end; i++, palette += 3, yiq++ )
      {
      rgb.r = palette[ 0 ] / 256.0;
      rgb.g = palette[ 1 ] / 256.0;
      rgb.b = palette[ 2 ] / 256.0;
      RGB_TO_YIQ( &rgb, yiq );
      }
   }

/*
=================
=
= CMAP_GetBestColor
=
=================
*/


byte CMAP_GetBestColor ( rgb_t *rgb, byte  *palette, int    start, int    end )
   {
   int    i;
   int    best;
   byte  *pal;
   double dr;
   double dg;
   double db;
   double dist;
   double bestdist;
   rgb_t  color;




   pal = &palette[ start * 3 ];
   bestdist = 195075.0;
   best = start;
   for ( i = start; i <= end; i++ )
      {
      color.r = pal[ 0 ] / 256.0;
      color.g = pal[ 1 ] / 256.0;
      color.b = pal[ 2 ] / 256.0;
      dr = rgb->r - color.r;
      dg = rgb->g - color.g;
      db = rgb->b - color.b;
      dist = dr * dr + dg * dg + db * db;
      if ( dist < bestdist )
         {
         bestdist = dist;
         best = i; }
      pal += 3;
      }
   return( best );
   }

/*
=================
=
= CMAP_GetBestYIQColor
=
=================
*/

byte CMAP_GetBestYIQColor ( yiq_t *yiq, yiq_t *yiqpal, int    start, int    end )
   {
   double di;
   double bestdist;
   double dist;
   double dy;
   int    i;
   double dq;
   int    best;




   bestdist = 195075.0;
   best = start;
   for ( i = start; i <= end; i++ )
      {
      dy = yiq->y - yiqpal->y;
      di = yiq->i - yiqpal->i;
      dq = yiq->q - yiqpal->q;
      dist = dy * dy + di * di + dq * dq;
      if ( dist < bestdist )
         {
         bestdist = dist;
         best = i; }
      yiqpal++;
      }
   return( best );
   }

/*
=================
=
= CMAP_BestColor
=
=================
*/

byte CMAP_BestColor
   (
   double r,
   double g,
   double b,
   byte  *palette,
   int    start,
   int    end
   )

   {
   rgb_t rgb;
   rgb.r = r;
   rgb.g = g;
   rgb.b = b;
   return( CMAP_GetBestColor( &rgb, palette, start, end ) );
   }

/*
=================
=
= CMAP_CalculateColorMap
=
=================
*/










void CMAP_CalculateColorMap ( byte  *colormap, byte  *palette, byte   numshades, rgb_t *rgb, byte   intensity, byte   start, byte   end, byte   palstart, byte   palend, int    direction )
   {
   int    i;
   int    j;
   int    level;
   int    step;
   byte  *pal;
   double dr;
   double dg;
   double db;
   rgb_t  color;









   if ( direction == 1 )
      {
      level = numshades;
      step = -1;
      }
   else
      {
      level = 1;
      step = 1;
      }
   for ( i = 0; i < numshades; i++ )
      {
      pal = &palette[ start * 3 ];
      for ( j = start; j <= end; j++, pal += 3, colormap++ )
         {


         color.r = pal[ 0 ] / 256.0;
         color.g = pal[ 1 ] / 256.0;
         color.b = pal[ 2 ] / 256.0;
         dr = rgb->r - color.r;
         dr = dr * intensity / 255.0;
         dg = rgb->g - color.g;
         dg = dg * intensity / 255.0;
         db = rgb->b - color.b;
         db = db * intensity / 255.0;
         color.r += dr * ( numshades - level ) / ( numshades - 1 );
         color.g += dg * ( numshades - level ) / ( numshades - 1 );
         color.b += db * ( numshades - level ) / ( numshades - 1 );
         *colormap = CMAP_GetBestColor( &color, palette, palstart, palend );
         }
      level += step;
      }
   }

/*
=================
=
= CMAP_BuildColorMap
=
=================
*/









void CMAP_BuildColorMap
   (
   byte  **colormap,
   byte   *palette,
   byte    numshades,
   byte    numlight,
   byte    lightintensity,
   byte    darkintensity,
   rgb_t  *lightcolor,
   rgb_t  *darkcolor,
   byte    start,
   byte    end,
   byte    palstart,
   byte    palend,
   int     direction
   )
   {
   *colormap = SafeMalloc( numshades * ( end - start + 1 ) );
   if ( direction == 1 )
      {
      CMAP_CalculateColorMap( *colormap, palette, numshades - numlight, darkcolor,
         darkintensity, start, end, palstart, palend, !direction );











      CMAP_CalculateColorMap( *colormap + ( numshades - numlight ) * ( end - start + 1 ),
         palette, numlight, lightcolor, lightintensity, start, end, palstart, palend, direction );
      }











   else
      {
      CMAP_CalculateColorMap( *colormap, palette, numlight, lightcolor,
         lightintensity, start, end, palstart, palend, direction );











      CMAP_CalculateColorMap( *colormap + numlight * ( end - start + 1 ),
         palette, numshades - numlight, darkcolor, darkintensity, start, end, palstart, palend, !direction );
      }











   }
/*
=================
= CMAP_BuildMonochromeMap
=================
*/
void CMAP_BuildMonochromeMap
   (
   byte **colormap,
   byte  *palette,
   byte   red,
   byte   green,
   byte   blue,
   byte   start,
   byte   end,
   byte   palstart,
   byte   palend
   )
   {
   byte  *map;
   double r;
   double g;
   byte  *pal;
   double b;
   int    i;
   double gi;      // guess: gi/bi/ri are per-channel temps; with intensity their
   double bi;      // guess: stack slots fill the exe's frame (declaration order sets
   double ri;      // guess: the slot order)
   double intensity;
   rgb_t  color;
   *colormap = SafeMalloc( 1 + end - start );
   pal = palette;
   pal += 3 * start;
   for ( i = start; i <= end; i++ )
      {
      r = pal[ 0 ];
      g = pal[ 1 ];
      b = pal[ 2 ];
      ri = r / 256.0;
      gi = g / 256.0;
      bi = b / 256.0;
      intensity = ri * 0.299 + gi * 0.587 + bi * 0.114;
      map = &( *colormap )[ i - start ];
      r = red * intensity;
      g = green * intensity;
      b = blue * intensity;
      pal += 3;
      color.r = r;
      color.g = g;
      color.b = b;
      *map = CMAP_GetBestColor( &color, palette, palstart, palend );
      }
   }
/*
=================
= CMAP_GetIntensity
=================
*/
byte CMAP_GetIntensity ( byte  color, byte  target, byte *palette, int   numshades ) {
   int    g1;
   int    best;
   double g;
   int    b2;
   double r;
   double bestdist;
   int    r1;
   double b;
   int    offset;
   int    r2;
   double dist;
   double shade; double gf; int    i; int    b1; int    g2;
   r1 = palette[ color * 3 + 0 ];
   g1 = palette[ color * 3 + 1 ];
   b1 = palette[ color * 3 + 2 ];

   offset = 3 * target; r2 = palette[ offset + 0 ];
   g2 = palette[ target * 3 + 1 ];
   b2 = palette[ target * 3 + 2 ];

   best = 0;
   bestdist = 195075.0;
   for ( i = 0; i < numshades; i++ )
      {



      r = ( double )r1 * ( numshades - i ) / ( numshades - 1 );
      gf = ( double )g1; g = gf * ( numshades - i ) / ( numshades - 1 );
      b = shade = ( double )b1 * ( numshades - i ) / ( numshades - 1 );
      dist = ( r2 - r ) * ( r2 - r ) + ( g2 - g ) * ( g2 - g ) + ( b2 - b ) * ( b2 - b );
      if ( dist < bestdist )
         {
         bestdist = dist;
         best = i;
         }
      }
   return( best );
   }

/*
=================
=
= CMAP_FindEGAColors
=
=================
*/

void CMAP_FindEGAColors ( byte *palette )
   {
   int i;

   for ( i = 0; i < 16; i++ ) {
      egacolor[ i ] = CMAP_BestColor( egargb[ i * 3 + 0 ] / 256.0,
         egargb[ i * 3 + 1 ] / 256.0, egargb[ i * 3 + 2 ] / 256.0, palette, 0, 255 );
      }






   }
