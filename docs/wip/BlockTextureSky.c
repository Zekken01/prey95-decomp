void BlockTextureSky( viewer_t *viewer )
   {
   vector3  left;
   float    scale;
   int      i;
   int      x;
   int      dur;
   int      dvr;
   int      vr;
   byte    *dest;
   int      ur;
   vector3  bottomright;
   int      ul;
   int      u;
   int      v2;
   int      u1;
   int      dvl;
   int      v4;
   int      u3;
   vector3  screen;
   vector3  bottomleft;
   int      v;
   int      v3;
   vector3  right;
   int      du;
   int      vl;
   vector3  topleft;
   int      u4;
   int      row;
   int      u2;
   int      dv;
   int      dul;
   vector3  topright;
   int      y;
   int      v1;

   screen.x = -160;
   screen.y = -100;
   screen.z = viewer->viewdist;
   topleft.x = viewer->invmatrix[ 0 ].x * screen.x + viewer->invmatrix[ 0 ].y * screen.y + viewer->invmatrix[ 0 ].z * screen.z;
   topleft.y = viewer->invmatrix[ 1 ].x * screen.x + viewer->invmatrix[ 1 ].y * screen.y + viewer->invmatrix[ 1 ].z * screen.z;
   topleft.z = viewer->invmatrix[ 2 ].x * screen.x + viewer->invmatrix[ 2 ].y * screen.y + viewer->invmatrix[ 2 ].z * screen.z;
   VECTOR3_VectorAdd( &topright, &topleft, &rowinc );
   VECTOR3_VectorAdd( &bottomleft, &topleft, &colinc );
   VECTOR3_VectorAdd( &bottomright, &bottomleft, &rowinc );
   scale = 26214400.0 / sqrt( topleft.x * topleft.x + topleft.y * topleft.y + topleft.z * topleft.z );
   u1 = scale * topleft.x;
   v1 = scale * topleft.z;
   scale = 26214400.0 / sqrt( topright.x * topright.x + topright.y * topright.y + topright.z * topright.z );
   u2 = scale * topright.x;
   v2 = scale * topright.z;
   scale = 26214400.0 / sqrt( bottomleft.x * bottomleft.x + bottomleft.y * bottomleft.y + bottomleft.z * bottomleft.z );
   u3 = scale * bottomleft.x;
   v3 = scale * bottomleft.z;
   scale = 26214400.0 / sqrt( bottomright.x * bottomright.x + bottomright.y * bottomright.y + bottomright.z * bottomright.z );
   u4 = scale * bottomright.x;
   v4 = scale * bottomright.z;
   left = bottomleft;
   right = bottomright;
   printf( "\n u1 %ld v1 %ld u2 %ld v2 %ld", u1 >> 16, v1 >> 16, u2 >> 16, v2 >> 16 );
   printf( "\n u3 %ld v3 %ld u4 %ld v4 %ld", u3 >> 16, v3 >> 16, u4 >> 16, v4 >> 16 );
   dul = ( u3 - u1 ) >> 6;
   dvl = ( v3 - v1 ) >> 6;
   dur = ( u4 - u2 ) >> 6;
   dvr = ( v4 - v2 ) >> 6;
   for ( y = 0; y < 64; y += 64 )
      {
   bottomleft = left;
   bottomright = right;
      for ( x = 0; x < 1; x++ )
      {
   ul = u1;
   vl = v1;
   ur = u2;
   vr = v2;
      row = 0;
      while ( row < 64 )
      { 
      du = ( ur - ul ) >> 6;
      dv = ( vr - vl ) >> 6;
      u = ul; v = vl;
      dest = display_buffer + ylookup[ y + row ] + x * 64;
      for ( i = 0; i < 64; i++ )
         { *dest++ = skytexture[ ( ( ( v >> 16 ) << 6 ) + ( ( u >> 16 ) & 63 ) ) & 4095 ]; u += du; v += dv; }
      ul += dul;
      vl += dvl;
      ur += dur;
      vr += dvr;
      row++;
      }
   VECTOR3_VectorAdd( &topright, &topright, &rowinc );
   VECTOR3_VectorAdd( &bottomright, &bottomright, &rowinc );
      }
   VECTOR3_VectorAdd( &left, &left, &colinc );
   VECTOR3_VectorAdd( &right, &right, &colinc );
      }
   }
