// guess: macro name; the line table shows one source line per transformed vector
#define TransformVector( m, v, out ) \
   ( out ).x = ( m )[ 0 ][ 0 ] * ( v ).x + ( m )[ 0 ][ 1 ] * ( v ).y + ( m )[ 0 ][ 2 ] * ( v ).z; \
   ( out ).y = ( m )[ 1 ][ 0 ] * ( v ).x + ( m )[ 1 ][ 1 ] * ( v ).y + ( m )[ 1 ][ 2 ] * ( v ).z; \
   ( out ).z = ( m )[ 2 ][ 0 ] * ( v ).x + ( m )[ 2 ][ 1 ] * ( v ).y + ( m )[ 2 ][ 2 ] * ( v ).z;
#define VectorSubtract( a, b, c ) ( c ).x = ( a ).x - ( b ).x; ( c ).y = ( a ).y - ( b ).y; ( c ).z = ( a ).z - ( b ).z;

void TexturePrep( polygon_t *p, view_t *view )
   {
   vector3 u;
   float   f;
   vector3 normal;
   float   e;
   vector3 d;
   float   b;
   float   g;
   vector3 v;
   float   h;
   float   a;
   float   c;
   vector3 o;

   if ( _miplevel < 0 )
      _miplevel = 0;
   _texture = ( byte * )p->texture + p->texture->mipoffsets[ _miplevel ];
   _leftshift = 6 - _miplevel;
   _rightshift = 16 + _miplevel;
   _maxu = 63 >> _miplevel;
   _maxv = 63 >> _miplevel;
   RASTER_srcptr = _texture;
   RASTER_vlookup = p->vlookup;
   RASTER_colormap = ( byte * )colormap;
   RASTER_shademap = _shademap;
   RASTER_vshift = _leftshift;
   RASTER_shadeshift = 4 - _miplevel;
   RASTER_fracshift = _rightshift;
   RASTER_vand = _maxv;
   RASTER_uand = _maxv;
   RASTER_DrawBlockPrep();
   _vnodes = ( ( _currpoly->lightheight - 2 ) << 20 ) + 1;
   _unodes = ( ( _currpoly->lightwidth - 2 ) << 20 ) + 1;

   VectorSubtract( p->origin, view->origin, d );
   TransformVector( view->matrix, d, o );
   TransformVector( view->matrix, p->uvec, u );
   TransformVector( view->matrix, p->vvec, v );

   VECTOR3_CrossProduct( &normal, &u, &v );

   c = normal.z * view->dist * 65536;

   a = o.z * v.y - o.y * v.z;
   b = o.x * v.z - v.x * o.z;
   e = ( o.y * v.x - o.x * v.y ) * view->dist * 65536;

   f = o.y * u.z - o.z * u.y;
   g = o.z * u.x - o.x * u.z;
   h = ( o.x * u.y - o.y * u.x ) * view->dist * 65536;

   dwdx = normal.x;
   dwdy = normal.y;

   _fixed_dwdx = dwdx * 16777216;

   dudx = a * 65536;
   dudy = b * 65536;
   dudc = e * 65536;

   dvdx = f * 65536;
   dvdy = g * 65536;
   dvdc = h * 65536;

   dwdc = c - ( dwdx * _xoff + dwdy * _yoff );
   dudc -= dudx * _xoff + dudy * _yoff;
   dvdc -= dvdx * _xoff + dvdy * _yoff;

   ustep = dudx * 524288;
   vstep = dvdx * 524288;
   wstep = dwdx * 524288;
   }
