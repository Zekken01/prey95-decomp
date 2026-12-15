/*
   zone.c - Zone memory management (3D Realms MACT library, P:\LIBMACT\zone.c)
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <dos.h>
#include <i86.h>

typedef unsigned char byte;

void Error( char *error, ... );
void SoftwareError( char *error, ... );

#define MAXZONES        8
#define ZONEID          0x1a2b3c4d
#define MINFRAGMENT     64
#define PU_STATIC       1
#define PU_PURGELEVEL   100

typedef struct memblock_s
   {
   int    id;          // should be ZONEID
   short  zone;
   short  tag;         // purgelevel
   int    size;        // including the header and possibly tiny fragments
   void **user;        // NULL if a free block
   struct memblock_s *next;
   struct memblock_s *prev;
   } memblock_t;

typedef struct
   {
   int        size;      // total bytes malloced, including header
   memblock_t blocklist; // start / end cap for linked list
   memblock_t *rover;
   } memzone_t;

typedef struct  // guess (DPMI free memory info)
   {
   unsigned LargestBlockAvail;
   unsigned MaxUnlockedPage;
   unsigned LargestLockablePage;
   unsigned LinAddrSpace;
   unsigned NumFreePagesAvail;
   unsigned NumPhysicalPagesFree;
   unsigned TotalPhysicalPages;
   unsigned FreeLinAddrSpace;
   unsigned SizeOfPageFile;
   unsigned Reserved[ 3 ];
   } meminfo_t;

static memzone_t *MemoryZone[ MAXZONES ] = { NULL };
static meminfo_t  MemInfo;

void Z_FreeZone( int zonenum );
int  Z_AvailHeap( void );
void Z_DumpHeap( int lowtag, int hightag );

/*
=================
=
= Z_GetZonePtr
=
=================
*/

static memzone_t *Z_GetZonePtr
   (
   int zonenum
   )

   {
   if ( ( zonenum < 0 ) || ( zonenum >= MAXZONES ) )
      {
      Error( "Z_GetZonePtr: zonenum out of range." );
      }

   return( MemoryZone[ zonenum ] );
   }

/*
=================
=
= Z_SetZonePtr
=
=================
*/

static void Z_SetZonePtr
   (
   int zonenum,
   memzone_t *zone
   )

   {
   if ( ( zonenum < 0 ) || ( zonenum >= MAXZONES ) )
      {
      Error( "Z_SetZonePtr: zonenum out of range." );
      }

   MemoryZone[ zonenum ] = zone;
   }

/*
=================
=
= Z_ClearZone
=
=================
*/

static void Z_ClearZone
   (
   int zonenum,
   memzone_t *zone
   )

   {
   memblock_t *block;

   // set the entire zone to one free block
   block = ( memblock_t * )( ( byte * )zone + sizeof( memzone_t ) );
   zone->blocklist.tag  = PU_STATIC;
   zone->blocklist.zone = zonenum;
   zone->blocklist.prev = zone->blocklist.next = block;
   zone->blocklist.user = ( void ** )zone;
   zone->rover = block;

   block->user = NULL; // free block
   block->prev = block->next = &zone->blocklist;
   block->size = zone->size - sizeof( memzone_t );
   block->zone = zonenum;
   }

/*
=================
=
= Z_AllocateZone
=
=================
*/

static memzone_t *Z_AllocateZone
   (
   int zonenum,
   int size
   )

   {
   memzone_t *zone;

   zone = ( memzone_t * )malloc( size + sizeof( memzone_t ) );
   if ( zone == NULL )
      {
      Error( "Z_AllocateZone: Couldn't malloc %i bytes avail=%ld\n",
         size + sizeof( memzone_t ), Z_AvailHeap() );
      }

   zone->size = size;
   Z_ClearZone( zonenum, zone );

   return( zone );
   }

/*
=================
=
= Z_GetFreeZone
=
=================
*/

static int Z_GetFreeZone
   (
   void
   )

   {
   int i;
   int zonenum;

   zonenum = -1;
   for( i = 0; i < MAXZONES; i++ )
      {
      if ( Z_GetZonePtr( i ) == NULL )
         {
         zonenum = i;
         break;
         }
      }

   if ( zonenum == -1 )
      {
      Error( "Z_GetFreeZone: No inactive zones available." );
      }

   return( zonenum );
   }

/*
=================
=
= Z_Init
=
=================
*/

int Z_Init
   (
   int size
   )

   {
   int zonenum;

   zonenum = Z_GetFreeZone();
   Z_SetZonePtr( zonenum, Z_AllocateZone( zonenum, size ) );

   return( zonenum );
   }

/*
=================
=
= Z_ShutDownZone
=
=================
*/

void Z_ShutDownZone
   (
   int zonenum
   )

   {
   if ( Z_GetZonePtr( zonenum ) != NULL )
      {
      Z_FreeZone( zonenum );
      free( Z_GetZonePtr( zonenum ) );
      Z_SetZonePtr( zonenum, NULL );
      }
   }

/*
=================
=
= Z_ShutDown
=
=================
*/

void Z_ShutDown
   (
   void
   )

   {
   int i;

   for( i = 0; i < MAXZONES; i++ )
      {
      if ( Z_GetZonePtr( i ) != NULL )
         {
         Z_FreeZone( i );
         free( Z_GetZonePtr( i ) );
         Z_SetZonePtr( i, NULL );
         }
      }
   }

/*
=================
=
= Z_GetSize
=
=================
*/

int Z_GetSize
   (
   void *ptr
   )

   {
   memblock_t *block;

   block = ( memblock_t * )( ( byte * )ptr - sizeof( memblock_t ) );

   if ( Z_GetZonePtr( block->zone ) == NULL )
      {
      Error( "Z_GetSize: Received pointer to inactive zone %d.", block->zone );
      }

   return( block->size - sizeof( memblock_t ) );
   }

/*
=================
=
= Z_Free
=
=================
*/

void Z_Free
   (
   void *ptr
   )

   {
   memblock_t *block;
   memblock_t *other;
   memzone_t  *zone;

   block = ( memblock_t * )( ( byte * )ptr - sizeof( memblock_t ) );

   zone = Z_GetZonePtr( block->zone );
   if ( zone == NULL )
      {
      Error( "Z_Free: Tried to free a pointer with inactive zone %d.", block->zone );
      }

   if ( !block->user )
      {
      Error( "Z_Free: freed a freed pointer" );
      }

   if ( block->user > ( void ** )0x100 )
      {
      // smaller values are not pointers
      *block->user = 0;  // clear the user's mark
      }

   block->user = NULL;  // mark as free

   // NOTE: the volatile casts reproduce the read-modify-write 'add [mem],reg'
   // the original binary has here; no plainer source found yet.
   other = block->prev;
   if ( !other->user )
      {
      // merge with previous free block
      ( ( volatile memblock_t * )other )->size += block->size;
      other->next = block->next;
      other->next->prev = other;
      if ( block == zone->rover )
         {
         zone->rover = other;
         }
      block = other;
      }

   other = block->next;
   if ( !other->user )
      {
      // merge the next free block onto the end
      ( ( volatile memblock_t * )block )->size += other->size;
      block->next = other->next;
      block->next->prev = block;
      if ( other == zone->rover )
         {
         zone->rover = block;
         }
      }
   }

/*
=================
=
= Z_FreeTags
=
=================
*/

void Z_FreeTags
   (
   int zonenum,
   int lowtag,
   int hightag
   )

   {
   memblock_t *block;
   memblock_t *next;
   memzone_t  *zone;

   zone = Z_GetZonePtr( zonenum );
   if ( zone == NULL )
      {
      return;
      }

   for( block = zone->blocklist.next; block != &zone->blocklist;
      block = next )
      {
      // get link before freeing
      next = block->next;

      // free block?
      if ( !block->user )
         {
         continue;
         }

      if ( ( block->tag >= lowtag ) && ( block->tag <= hightag ) )
         {
         Z_Free( ( byte * )block + sizeof( memblock_t ) );
         }
      }
   }

/*
=================
=
= Z_FreeZone
=
=================
*/

void Z_FreeZone
   (
   int zonenum
   )

   {
   memblock_t *block;
   memblock_t *next;
   memzone_t  *zone;

   zone = Z_GetZonePtr( zonenum );
   if ( zone == NULL )
      {
      Error( "Z_FreeZone: Tried to free inactive Zone %d.", zonenum );
      }

   for( block = zone->blocklist.next; block != &zone->blocklist;
      block = next )
      {
      // get link before freeing
      next = block->next;

      // free block?
      if ( !block->user )
         {
         continue;
         }

      Z_Free( ( byte * )block + sizeof( memblock_t ) );
      }

   Z_ClearZone( zonenum, zone );
   }

/*
=================
=
= Z_Malloc
=
=================
*/

void *Z_Malloc
   (
   int size,
   int tag,
   int zonenum,
   void *user
   )

   {
   memzone_t  *zone;
   memblock_t *base;
   memblock_t *newblock;
   memblock_t *last;
   memblock_t *rover;
   memblock_t *start;
   int         extra;

   zone = Z_GetZonePtr( zonenum );
   if ( zone == NULL )
      {
      Error( "Z_Malloc: Tried to allocate %i bytes from inactive zone %d.",
         size, zonenum );
      }

   size += sizeof( memblock_t );   // account for size of block header

   // if there is a free block behind the rover, back up over it
   base = zone->rover;
   if ( !base->prev->user )
      {
      base = base->prev;
      }

   rover = base;
   start = base->prev;
   last = NULL;

   do
      {
      if ( last == start )
         {
         // scaned all the way around the list
         Z_DumpHeap( 0, 200 );
         Error( "Z_Malloc: failed on allocation of %i bytes", size );
         }

      last = rover;

      if ( rover->user )
         {
         if ( rover->tag < PU_PURGELEVEL )
            {
            // hit a block that can't be purged, so move base past it
            base = rover->next;
            rover = base;
            }
         else
            {
            // free the rover block (adding the size to base)
            base = base->prev;  // the rover can be the base block
            Z_Free( ( byte * )rover + sizeof( memblock_t ) );
            base = base->next;
            rover = base->next;
            }
         }
      else
         {
         rover = rover->next;
         }
      }
   while( base->user || ( base->size < size ) );

   // found a block big enough
   extra = base->size - size;
   if ( extra > MINFRAGMENT )
      {
      // there will be a free fragment after the allocated block
      newblock = ( memblock_t * )( ( byte * )base + size );
      newblock->user = NULL;    // free block
      newblock->tag = 0;
      newblock->size = extra;
      newblock->prev = base;
      newblock->zone = zonenum;
      newblock->next = base->next;
      newblock->next->prev = newblock;
      base->next = newblock;
      base->size = size;
      }

   if ( user )
      {
      // mark as an in use block
      base->user = user;
      *( void ** )user = ( void * )( ( byte * )base + sizeof( memblock_t ) );
      }
   else
      {
      if ( tag >= PU_PURGELEVEL )
         {
         Error( "Z_Malloc: an owner is required for purgable blocks" );
         }

      // mark as in use, but unowned
      base->user = ( void ** )2;
      }

   base->tag = tag;

   // next allocation will start looking here
   zone->rover = base->next;

   base->id = ZONEID;

   return( ( void * )( ( byte * )base + sizeof( memblock_t ) ) );
   }

/*
=================
=
= Z_Realloc
=
=================
*/

void Z_Realloc
   (
   void **ptr,
   int newsize
   )

   {
   memblock_t *block;
   void       *newptr;
   void      **owner;
   int         oldsize;
   int         tag;
   int         zonenum;

   block = ( memblock_t * )( ( byte * )*ptr - sizeof( memblock_t ) );
   zonenum = block->zone;

   if ( Z_GetZonePtr( zonenum ) == NULL )
      {
      Error( "Z_Realloc: Tried to reallocate pointer to inactive zone %d.",
         block->zone );
      }

   oldsize = block->size;
   tag = block->tag;
   owner = block->user;
   if ( owner != ptr )
      {
      owner = NULL;
      }

   newptr = Z_Malloc( newsize, tag, zonenum, owner );
   memcpy( newptr, *ptr, oldsize );
   Z_Free( *ptr );
   *ptr = newptr;
   }

/*
=================
=
= Z_ZoneUsed
=
=================
*/

int Z_ZoneUsed
   (
   int zonenum
   )

   {
   memblock_t *block;
   memzone_t  *zone;
   int         heapsize;

   zone = Z_GetZonePtr( zonenum );
   if ( zone == NULL )
      {
      Error( "Z_ZoneUsed: Zone %d not active.", zonenum );
      }

   heapsize = 0;
   for( block = zone->blocklist.next; ; block = block->next )
      {
      if ( ( block->tag > 0 ) && ( block->user > 0 ) )
         {
         heapsize += block->size;
         }

      if ( block->next == &zone->blocklist )
         {
         break;
         }
      }

   return( heapsize );
   }

/*
=================
=
= Z_ZoneFree
=
=================
*/

int Z_ZoneFree
   (
   int zonenum
   )

   {
   memblock_t *block;
   memzone_t  *zone;
   int         heapsize;

   zone = Z_GetZonePtr( zonenum );
   if ( zone == NULL )
      {
      Error( "Z_ZoneUsed: Zone %d not active.", zonenum );
      }

   heapsize = 0;
   for( block = zone->blocklist.next; ; block = block->next )
      {
      if ( ( !block->user ) && ( block->size > heapsize ) )
         {
         heapsize = block->size;
         }

      if ( block->next == &zone->blocklist )
         {
         break;
         }
      }

   return( heapsize );
   }

/*
=================
=
= Z_ZoneSize
=
=================
*/

int Z_ZoneSize
   (
   int zonenum
   )

   {
   memzone_t *zone;

   zone = Z_GetZonePtr( zonenum );
   if ( zone == NULL )
      {
      Error( "Z_ZoneSize: Zone %d not active.", zonenum );
      }

   return( zone->size );
   }

/*
=================
=
= Z_ChangeTag
=
=================
*/

void Z_ChangeTag
   (
   void *ptr,
   int tag
   )

   {
   memblock_t *block;

   block = ( memblock_t * )( ( byte * )ptr - sizeof( memblock_t ) );

   if ( Z_GetZonePtr( block->zone ) == NULL )
      {
      Error( "Z_ChangeTag: Received pointer to inactive zone %d.", block->zone );
      }

   block->tag = tag;
   }

/*
=================
=
= Z_AvailHeap
=
=================
*/

int Z_AvailHeap
   (
   void
   )

   {
   union  REGS  regs;
   struct SREGS sregs;

   memset( &sregs, 0, sizeof( sregs ) );
   regs.x.eax = 0x500;
   sregs.es = FP_SEG( &MemInfo );
   regs.x.edi = FP_OFF( &MemInfo );
   int386x( 0x31, &regs, &regs, &sregs );

   return( MemInfo.LargestBlockAvail );
   }

/*
=================
=
= Z_DumpHeap
=
=================
*/

void Z_DumpHeap
   (
   int lowtag,
   int hightag
   )

   {
   memblock_t *block;
   memzone_t  *zone;
   long        totalsize;
   int         i;

   for( i = 0; i < MAXZONES; i++ )
      {
      zone = Z_GetZonePtr( i );
      if ( zone == NULL )
         {
         SoftwareError( "ZONE %d not active.\n", i );
         }
      else
         {
         SoftwareError( "ZONE %d\n", i );
         SoftwareError( "zone size: %i  location: %p\n", zone->size, zone );
         SoftwareError( "tag range: %i to %i\n", lowtag, hightag );

         totalsize = 0;

         for( block = zone->blocklist.next; ; block = block->next )
            {
            if ( ( block->tag >= lowtag ) && ( block->tag <= hightag ) )
               {
               SoftwareError( "block:%p    size:%7i    user:%p    tag:%3i\n",
                  block, block->size, block->user, block->tag );
               totalsize += block->size;
               }

            if ( block->next == &zone->blocklist )
               {
               break;  // all blocks have been hit
               }

            if ( ( byte * )block + block->size != ( byte * )block->next )
               {
               SoftwareError( "ERROR: block size does not touch the next block\n" );
               }

            if ( block->next->prev != block )
               {
               SoftwareError( "ERROR: next block doesn't have proper back link\n" );
               }

            if ( !block->user && !block->next->user )
               {
               SoftwareError( "ERROR: two consecutive free blocks\n" );
               }
            }
         SoftwareError( "Total Size of blocks = %ld\n", totalsize );
         }
      }
   }

/*
=================
=
= Z_CheckHeap
=
=================
*/

void Z_CheckHeap
   (
   void
   )

   {
   memblock_t *block;
   memzone_t  *zone;
   int         i;

   for( i = 0; i < MAXZONES; i++ )
      {
      zone = Z_GetZonePtr( i );
      if ( zone == NULL )
         {
         continue;
         }

      for( block = zone->blocklist.next; block->next != &zone->blocklist;
         block = block->next )
         {
         if ( ( byte * )block + block->size != ( byte * )block->next )
            {
            Error( "Z_CheckHeap: block size does not touch the next block\n" );
            }

         if ( block->next->prev != block )
            {
            Error( "Z_CheckHeap: next block doesn't have proper back link\n" );
            }

         if ( !block->user && !block->next->user )
            {
            Error( "Z_CheckHeap: two consecutive free blocks\n" );
            }

         if ( ( block->tag > 0 ) && ( block->user > 0 ) &&
            ( block->id != ZONEID ) )
            {
            Error( "Z_CheckHeap: Corrupted pretag\n" );
            }
         }
      }
   }
