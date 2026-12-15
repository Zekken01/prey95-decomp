/*
 * scriplib.c -- MACT script (ini file) library
 */

#include <stdio.h>
#include <string.h>
#include <stdarg.h>

typedef long int32;
typedef int32 boolean;

#define true  1
#define false 0

#define MAXSCRIPTFILES 20
#define MAXSTRINGLENGTH 80   // guess

#define SCRIPTSECTIONSTART ('[')
#define SCRIPTSECTIONEND   (']')
#define SCRIPTENTRYSEPARATOR ('=')
#define SCRIPTCOMMENTSTART (';')
#define SCRIPTEOL ('\n')
#define SCRIPTSTRINGSEPARATOR ('"')
#define SCRIPTDEFAULTVALUE ('~')
#define SCRIPTHEXFIRST ('0')
#define SCRIPTHEXSECOND ('x')

enum
   {
   linetype_comment,
   linetype_section,
   linetype_entry
   };

typedef struct scriptline
   {
   int32 type;
   void * ptr;
   struct scriptline *nextline;
   struct scriptline *prevline;
   } ScriptLineType;

typedef struct scriptentry
   {
   char * name;
   char * value;
   struct scriptentry *nextentry;
   struct scriptentry *preventry;
   } ScriptEntryType;

typedef struct scriptsection
   {
   char * name;
   ScriptEntryType *entries;
   ScriptLineType *lastline;
   struct scriptsection *nextsection;
   struct scriptsection *prevsection;
   } ScriptSectionType;

typedef struct
   {
   ScriptSectionType * apScript;
   ScriptSectionType * lastsection;
   ScriptLineType    * scriptlines;
   char scriptfilename[128];
   } script;

#define NewNode(type) ((type *)SafeMalloc(sizeof(type)))

#define LL_CreateNewLinkedList(rootnode,type,next,prev) \
   {                                          \
   (rootnode) = NewNode(type);                \
   (rootnode)->prev = (rootnode);             \
   (rootnode)->next = (rootnode);             \
   }

#define LL_AddNode(rootnode, newnode, next, prev) \
   {                                              \
   (newnode)->next = (rootnode);                  \
   (newnode)->prev = (rootnode)->prev;            \
   (rootnode)->prev->next = (newnode);            \
   (rootnode)->prev = (newnode);                  \
   }

#define LL_RemoveNode(node,next,prev) \
   {                                  \
   (node)->prev->next = (node)->next; \
   (node)->next->prev = (node)->prev; \
   (node)->next = (node);             \
   (node)->prev = (node);             \
   }

#define LL_New      LL_CreateNewLinkedList
#define LL_Add      LL_AddNode
#define LL_Remove   LL_RemoveNode

// util_lib / file_lib / tokenlib
void   Error (char *error, ...);
void * SafeMalloc (int32 size);
void   SafeFree (void * ptr);
boolean SafeFileExists (char * filename);
int32  LoadFile (char * filename, void **bufferptr);
int32  SafeOpenWrite (char * filename, int32 filetype);
void   SafeWrite (int32 handle, void * buffer, int32 count);
void   SafeClose (int32 handle);

int32  TOKEN_Parse (char * data, int32 length, char * name);
void   TOKEN_Reset (int32 tokenhandle);
boolean TOKEN_CommentAvailable (int32 tokenhandle, boolean crossline);
void   TOKEN_GetRaw (int32 tokenhandle);
void   TOKEN_Free (int32 tokenhandle);
extern char token[];

#define filetype_text 1   // guess

static boolean scriptlibrarycalled = false;
static script * scriptfiles[MAXSCRIPTFILES];

#define SC(s) (scriptfiles[s])

void SCRIPT_DecodeToken ( int32 scripthandle, char * str );

/*
==============
=
= SCRIPT_New
=
==============
*/

int32 SCRIPT_New( void )
   {
   int32 i;

   if (scriptlibrarycalled == false)
      {
      scriptlibrarycalled = true;
      memset( scriptfiles, 0, sizeof(scriptfiles) );
      }

   for (i=0;i<MAXSCRIPTFILES;i++)
      {
      if (SC(i) == NULL)
         {
         SC(i) = SafeMalloc( sizeof(script) );
         return i;
         }
      }
   Error( "SCRIPT_New: No free script file slots available\n" );
   return -1;
   }

/*
==============
=
= SCRIPT_Delete
=
==============
*/

void SCRIPT_Delete( int32 scripthandle )
   {
   if (SC(scripthandle) != NULL)
      {
      SafeFree( SC(scripthandle) );
      SC(scripthandle) = NULL;
      }
   }

/*
==============
=
= SCRIPT_Init
=
==============
*/

int32 SCRIPT_Init( char * name )
   {
   int32 h;

   h = SCRIPT_New();

   LL_New( SC(h)->apScript, ScriptSectionType, nextsection, prevsection );
   LL_New( SC(h)->scriptlines, ScriptLineType, nextline, prevline );
   SC(h)->lastsection = NULL;
   strcpy( SC(h)->scriptfilename, name );

   return h;
   }

/*
==============
=
= SCRIPT_FreeSection
=
==============
*/

void SCRIPT_FreeSection( ScriptSectionType * section )
   {
   ScriptEntryType *e, *tmp;

   e = section->entries->nextentry;
   while (e != section->entries)
      {
      tmp = e;
      e = e->nextentry;
      SafeFree( tmp->name );
      SafeFree( tmp->value );
      LL_Remove( tmp, nextentry, preventry );
      SafeFree( tmp );
      }
   SafeFree( section->entries );
   SafeFree( section->name );
   section->entries = NULL;
   }

/*
==============
=
= SCRIPT_Free
=
==============
*/

void SCRIPT_Free( int32 scripthandle )
   {
   ScriptSectionType *s, *tmps;
   ScriptLineType *l, *tmpl;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_Free not a valid scripthandle\n" );

   s = SC(scripthandle)->apScript->nextsection;
   while (s != SC(scripthandle)->apScript)
      {
      tmps = s;
      s = s->nextsection;
      SCRIPT_FreeSection( tmps );
      LL_Remove( tmps, nextsection, prevsection );
      SafeFree( tmps );
      }

   l = SC(scripthandle)->scriptlines->nextline;
   while (l != SC(scripthandle)->scriptlines)
      {
      tmpl = l;
      if (tmpl->type == linetype_comment)
         SafeFree( tmpl->ptr );
      l = l->nextline;
      LL_Remove( tmpl, nextline, prevline );
      SafeFree( tmpl );
      }
   SafeFree( SC(scripthandle)->scriptlines );
   SafeFree( SC(scripthandle)->apScript );

   SCRIPT_Delete( scripthandle );
   }

/*
==============
=
= SCRIPT_Parse
=
==============
*/

int32 SCRIPT_Parse ( char *data, int32 length, char * name )
   {
   int32 tokenhandle;
   int32 scripthandle;
   boolean done;

   tokenhandle = TOKEN_Parse( data, length, name );
   scripthandle = SCRIPT_Init( name );
   done = false;
   TOKEN_Reset( tokenhandle );
   while (!done)
      {
      if (!TOKEN_CommentAvailable( tokenhandle, true ))
         {
         done = true;
         }
      else
         {
         TOKEN_GetRaw( tokenhandle );
         SCRIPT_DecodeToken( scripthandle, token );
         }
      }
   TOKEN_Free( tokenhandle );
   return scripthandle;
   }

/*
==============
=
= SCRIPT_Load
=
==============
*/

int32 SCRIPT_Load ( char * filename )
   {
   int32 size;
   char * buffer;
   int32 handle;

   if (SafeFileExists( filename ))
      {
      size = LoadFile( filename, &buffer );
      handle = SCRIPT_Parse( buffer, size, filename );
      SafeFree( buffer );
      }
   else
      {
      handle = SCRIPT_Init( filename );
      }

   return handle;
   }

/*
==============
=
= SafeWriteString
=
==============
*/

void SafeWriteString (int32 handle, char * string)
   {
   SafeWrite( handle, string, strlen( string ) );
   }

/*
==============
=
= SCRIPT_Save
=
==============
*/

void SCRIPT_Save (int32 scripthandle, char * filename)
   {
   ScriptLineType *head;
   ScriptLineType *line;
   int32 handle;
   char buf[160];
   char *name;

   name = filename;
   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_Save not a valid scripthandle\n" );

   handle = SafeOpenWrite( name, filetype_text );

   head = SC(scripthandle)->scriptlines;
   line = head;
   while ((line = line->nextline) != SC(scripthandle)->scriptlines)
      {
      switch (line->type)
         {
         case linetype_comment:
            sprintf( buf, "%c%s%c", SCRIPTCOMMENTSTART, (char *)line->ptr, SCRIPTEOL );
            break;
         case linetype_section:
            sprintf( buf, "%c%s%c%c", SCRIPTSECTIONSTART,
               ((ScriptSectionType *)line->ptr)->name, SCRIPTSECTIONEND, SCRIPTEOL );
            break;
         case linetype_entry:
            sprintf( buf, "%s %c %s%c",
               ((ScriptEntryType *)line->ptr)->name, SCRIPTENTRYSEPARATOR,
               ((ScriptEntryType *)line->ptr)->value, SCRIPTEOL );
            break;
         default:
            continue;
         }
      SafeWriteString( handle, buf );
      }
   SafeClose( handle );
   }

/*
==============
=
= SCRIPT_AddLine
=
==============
*/

ScriptLineType * SCRIPT_AddLine ( ScriptLineType * root, int32 type, void * ptr )
   {
   ScriptLineType *tmp;

   tmp = SafeMalloc( sizeof(ScriptLineType) );
   tmp->type = type;
   tmp->ptr = ptr;
   LL_Add( root, tmp, nextline, prevline );
   return tmp;
   }

/*
==============
=
= SCRIPT_SectionExists
=
==============
*/

ScriptSectionType * SCRIPT_SectionExists ( int32 scripthandle, char * sectionname )
   {
   ScriptSectionType *s;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_SectionExists not a valid scripthandle\n" );

   s = SC(scripthandle)->apScript->nextsection;
   while (s != SC(scripthandle)->apScript)
      {
      if (!strcmpi( sectionname, s->name ))
         return s;
      s = s->nextsection;
      }
   return NULL;
   }

/*
==============
=
= SCRIPT_PutSection
=
==============
*/

ScriptSectionType * SCRIPT_PutSection ( int32 scripthandle, char * sectionname )
   {
   ScriptSectionType *s;
   int32 length;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_AddSection not a valid scripthandle\n" );

   if (SCRIPT_SectionExists( scripthandle, sectionname ) == NULL)
      {
      s = SafeMalloc( sizeof(ScriptSectionType) );
      LL_Add( SC(scripthandle)->apScript, s, nextsection, prevsection );
      length = strlen( sectionname ) + 1;
      s->name = SafeMalloc( length );
      memcpy( s->name, sectionname, length );
      s->lastline = SCRIPT_AddLine( SC(scripthandle)->scriptlines, linetype_section, s );
      LL_New( s->entries, ScriptEntryType, nextentry, preventry );
      }
   return( SC(scripthandle)->lastsection = SCRIPT_SectionExists( scripthandle, sectionname ) );
   }

/*
==============
=
= SCRIPT_EntryExists
=
==============
*/

ScriptEntryType * SCRIPT_EntryExists ( ScriptSectionType * section, char * entryname )
   {
   ScriptEntryType *e;

   for (e = section->entries->nextentry;
        e != section->entries;
        e = e->nextentry)
      {
      if (!strcmpi( entryname, e->name ))
         return e;
      }
   return NULL;
   }

/*
==============
=
= SCRIPT_PutRaw
=
==============
*/

void SCRIPT_PutRaw
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   char * raw
   )
   {
   ScriptSectionType *s;
   ScriptEntryType *e;
   boolean exists;
   int32 length;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_AddEntry not a valid scripthandle\n" );

   s = SCRIPT_SectionExists( scripthandle, sectionname );
   if (s == NULL)
      {
      SCRIPT_PutSection( scripthandle, sectionname );
      s = SCRIPT_SectionExists( scripthandle, sectionname );
      }

   exists = (SCRIPT_EntryExists( s, entryname ) != NULL);
   if (!exists)
      {
      e = SafeMalloc( sizeof(ScriptEntryType) );
      LL_Add( s->entries, e, nextentry, preventry );
      e->name = NULL;
      e->value = NULL;
      }
   else
      {
      e = SCRIPT_EntryExists( s, entryname );
      }

   if (e->name == NULL)
      {
      length = strlen( entryname ) + 1;
      e->name = SafeMalloc( length );
      memcpy( e->name, entryname, length );
      }
   if (e->value != NULL)
      SafeFree( e->value );
   length = strlen( raw ) + 1;
   e->value = SafeMalloc( length );
   memcpy( e->value, raw, length );

   if (!exists)
      s->lastline = SCRIPT_AddLine( s->lastline->nextline, linetype_entry, e );
   }

/*
==============
=
= SCRIPT_DecodeToken
=
==============
*/

void SCRIPT_DecodeToken ( int32 scripthandle, char * str )
   {
   char *ptr;
   char *start;
   char *value;
   char *comment;
   int32 length;
   ScriptLineType *line;

   if (*str == SCRIPTSECTIONSTART)
      {
      ptr = str+1;
      start = ptr;
      while (*ptr != SCRIPTSECTIONEND)
         {
         if (*ptr == 0)
            Error( "No matching bracket found for section %s in file %s\n",
                   start, SC(scripthandle)->scriptfilename );
         ptr++;
         }
      *ptr = 0;
      SCRIPT_PutSection( scripthandle, start );
      }
   else if (*str == SCRIPTCOMMENTSTART)
      {
      ptr = str+1;
      start = ptr;
      while (*ptr >= ' ')
         ptr++;
      length = ptr - start + 1;
      comment = SafeMalloc( length );
      memset( comment, 0, length );
      if (length > 1)
         memcpy( comment, start, length-1 );
      if (SC(scripthandle)->lastsection != NULL)
         {
         line = SCRIPT_AddLine( SC(scripthandle)->lastsection->lastline->nextline,
                                linetype_comment, comment );
         SC(scripthandle)->lastsection->lastline = line;
         }
      }
   else
      {
      start = str;
      while ((*str > ' ') && (*str != SCRIPTENTRYSEPARATOR))
         str++;
      if (*str == SCRIPTENTRYSEPARATOR)
         {
         *str = 0;
         while (*str <= ' ')
            str++;
         }
      else
         {
         *str = 0;
         for (str++; *str <= ' '; str++)
            ;
         if (*str != SCRIPTENTRYSEPARATOR)
            Error( "No entry separator found for %s in %s\n",
                   SC(scripthandle)->lastsection->name, SC(scripthandle)->scriptfilename );
         for (str++; *str <= ' '; str++)
            ;
         }
      value = str;
      while (*str >= ' ')
         str++;
      *str = 0;
      SCRIPT_PutRaw( scripthandle, SC(scripthandle)->lastsection->name, start, value );
      }
   }

/*
==============
=
= SCRIPT_NumberSections
=
==============
*/

int32 SCRIPT_NumberSections( int32 scripthandle )
   {
   ScriptSectionType *s;
   int32 numsections;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_NumberSections not a valid scripthandle\n" );

   s = SC(scripthandle)->apScript->nextsection;
   numsections = 0;
   while (s != SC(scripthandle)->apScript)
      {
      numsections++;
      s = s->nextsection;
      }
   return numsections;   }

/*
==============
=
= SCRIPT_Section
=
==============
*/

char * SCRIPT_Section( int32 scripthandle, int32 which )
   {
   ScriptSectionType *s;
   int32 i;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_Section not a valid scripthandle\n" );

   s = SC(scripthandle)->apScript->nextsection;
   i = 0;
   while ((s != SC(scripthandle)->apScript) && (i != which))
      {
      i++;
      s = s->nextsection;
      }
   if (s == SC(scripthandle)->apScript)
      Error( "There are only %ld sections, section %ld could not be found\n",
             SCRIPT_NumberSections( scripthandle ), which );
   return s->name;
   }

/*
==============
=
= SCRIPT_NumberEntries
=
==============
*/

int32 SCRIPT_NumberEntries( int32 scripthandle, char * sectionname )
   {
   ScriptSectionType *s;
   ScriptEntryType *e;
   int32 numentries;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_NumberEntries not a valid scripthandle\n" );

   numentries = 0;
   s = SCRIPT_SectionExists( scripthandle, sectionname );
   if (s != NULL)
      {
      for (e = s->entries->nextentry; e != s->entries; e = e->nextentry, numentries++)
         ;
      }
   return numentries;
   }

/*
==============
=
= SCRIPT_Entry
=
==============
*/

char * SCRIPT_Entry( int32 scripthandle, char * sectionname, int32 which )
   {
   ScriptSectionType *s;
   ScriptEntryType *e;
   int32 i;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_Entry not a valid scripthandle\n" );

   i = 0;
   s = SCRIPT_SectionExists( scripthandle, sectionname );
   e = s->entries->nextentry;
   while ((e != s->entries) && (i != which))
      {
      e = e->nextentry;
      i++;
      }
   if (e == s->entries)
      Error( "There are only %ld entries in section %s, entry %ld could not be found\n",
             SCRIPT_NumberEntries( scripthandle, sectionname ), sectionname, which );
   return e->name;
   }

/*
==============
=
= SCRIPT_GetRaw
=
==============
*/

char * SCRIPT_GetRaw( int32 scripthandle, char * sectionname, char * entryname )
   {
   ScriptSectionType *s;
   ScriptEntryType *e;
   char *raw;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_GetRaw not a valid scripthandle\n" );

   s = SCRIPT_SectionExists( scripthandle, sectionname );
   raw = NULL;
   if (s != NULL)
      {
      e = SCRIPT_EntryExists( s, entryname );
      if (e != NULL)
         raw = e->value;
      }
   return raw;
   }

/*
==============
=
= SCRIPT_GetString
=
==============
*/

void SCRIPT_GetString
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   char * dest
   )
   {
   char *raw;
   char *ptr;
   char *start;

   raw = SCRIPT_GetRaw( scripthandle, sectionname, entryname );
   if (raw == NULL)
      return;

   ptr = raw;
   if (*ptr != SCRIPTSTRINGSEPARATOR)
      Error( "SCRIPT_GetString: no %c found\n", SCRIPTSTRINGSEPARATOR );
   ptr++;
   start = ptr;
   while (*ptr != SCRIPTSTRINGSEPARATOR)
      {
      ptr++;
      if ((ptr - start) > MAXSTRINGLENGTH)
         Error( "SCRIPT_GetString: no %c found at end of string %s",
                SCRIPTSTRINGSEPARATOR, start );
      }
   memcpy( dest, start, ptr - start );
   dest[ptr - start] = 0;
   }

/*
==============
=
= SCRIPT_GetDoubleString
=
==============
*/

void SCRIPT_GetDoubleString
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   char * dest1,
   char * dest2
   )
   {
   char *start;
   char *raw;
   char *ptr;

   raw = SCRIPT_GetRaw( scripthandle, sectionname, entryname );
   if (raw == NULL)
      return;

   ptr = raw;
   if (*ptr != SCRIPTSTRINGSEPARATOR)
      Error( "SCRIPT_GetDoubleString: no %c found\n", SCRIPTSTRINGSEPARATOR );
   ptr++;
   start = ptr;
   while (*ptr != SCRIPTSTRINGSEPARATOR)
      {
      ptr++;
      if ((ptr - start) > MAXSTRINGLENGTH)
         Error( "SCRIPT_GetDoubleString: no %c found at end of string %s",
                SCRIPTSTRINGSEPARATOR, start );
      }
   memcpy( dest1, start, ptr - start );
   dest1[ptr - start] = 0;
   ptr++;
   while (*ptr != SCRIPTSTRINGSEPARATOR)
      {
      ptr++;
      if ((ptr - start) > MAXSTRINGLENGTH)
         Error( "SCRIPT_GetDoubleString: no %c found at start of string2 %s",
                SCRIPTSTRINGSEPARATOR, start );
      }
   ptr++;
   start = ptr;
   while (*ptr != SCRIPTSTRINGSEPARATOR)
      {
      ptr++;
      if ((ptr - start) > MAXSTRINGLENGTH)
         Error( "SCRIPT_GetDoubleString: no %c found at end of string2 %s",
                SCRIPTSTRINGSEPARATOR, start );
      }
   memcpy( dest2, start, ptr - start );
   dest2[ptr - start] = 0;
   }

/*
==============
=
= SCRIPT_GetNumber
=
==============
*/

boolean SCRIPT_GetNumber
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   int32 * number
   )
   {
   char *raw;

   raw = SCRIPT_GetRaw( scripthandle, sectionname, entryname );
   if (raw != NULL)
      {
      if (raw[0] == SCRIPTDEFAULTVALUE)
         return true;
      if ((raw[0] == SCRIPTHEXFIRST) && (raw[1] == SCRIPTHEXSECOND))
         sscanf( raw+2, "%lx", number );
      else
         sscanf( raw, "%ld", number );
      }
   return false;
   }

/*
==============
=
= SCRIPT_GetDouble
=
==============
*/

void SCRIPT_GetDouble
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   double * number
   )
   {
   char *raw;

   raw = SCRIPT_GetRaw( scripthandle, sectionname, entryname );
   if (raw != NULL)
      {
      if (raw[0] != SCRIPTDEFAULTVALUE)
         sscanf( raw, "%lf", number );
      }
   }

/*
==============
=
= SCRIPT_PutComment
=
==============
*/

void SCRIPT_PutComment( int32 scripthandle, char * sectionname, char * comment )
   {
   ScriptSectionType *s;
   char *str;

   if (SC(scripthandle) == NULL)
      Error( "SCRIPT_ not a valid scripthandle\n" );

   s = SCRIPT_SectionExists( scripthandle, sectionname );
   if (s == NULL)
      {
      SCRIPT_PutSection( scripthandle, sectionname );
      s = SCRIPT_SectionExists( scripthandle, sectionname );
      }
   str = SafeMalloc( strlen( comment ) + 1 );
   strcpy( str, comment );
   s->lastline = SCRIPT_AddLine( s->lastline->nextline, linetype_comment, str );
   }

/*
==============
=
= SCRIPT_PutEOL
=
==============
*/

void SCRIPT_PutEOL( int32 scripthandle, char * sectionname )
   {
   SCRIPT_PutComment( scripthandle, sectionname, " " );
   }

/*
==============
=
= SCRIPT_PutMultiComment
=
==============
*/

void SCRIPT_PutMultiComment
   (
   int32 scripthandle,
   char * sectionname,
   char * comment,
   ...
   )
   {
   va_list argptr;
   char buf[200];

   va_start( argptr, comment );
   vsprintf( buf, comment, argptr );
   va_end( argptr );
   SCRIPT_PutComment( scripthandle, sectionname, buf );
   }

/*
==============
=
= SCRIPT_PutString
=
==============
*/

void SCRIPT_PutString
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   char * string
   )
   {
   char raw[80];

   sprintf( raw, "%c%s%c", SCRIPTSTRINGSEPARATOR, string, SCRIPTSTRINGSEPARATOR );
   SCRIPT_PutRaw( scripthandle, sectionname, entryname, raw );
   }

/*
==============
=
= SCRIPT_PutDoubleString
=
==============
*/

void SCRIPT_PutDoubleString
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   char * string1,
   char * string2
   )
   {
   char raw[80];

   sprintf( raw, "%c%s%c %c%s%c",
            SCRIPTSTRINGSEPARATOR, string1, SCRIPTSTRINGSEPARATOR,
            SCRIPTSTRINGSEPARATOR, string2, SCRIPTSTRINGSEPARATOR );
   SCRIPT_PutRaw( scripthandle, sectionname, entryname, raw );
   }

/*
==============
=
= SCRIPT_PutNumber
=
==============
*/

void SCRIPT_PutNumber
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   int32 number,
   boolean hexadecimal,
   boolean defaultvalue
   )
   {
   char raw[80];

   if (defaultvalue)
      sprintf( raw, "%c", SCRIPTDEFAULTVALUE );
   else if (hexadecimal)
      sprintf( raw, "%c%c%lx", SCRIPTHEXFIRST, SCRIPTHEXSECOND, number );
   else
      sprintf( raw, "%ld", number );

   SCRIPT_PutRaw( scripthandle, sectionname, entryname, raw );
   }

/*
==============
=
= SCRIPT_PutDouble
=
==============
*/

void SCRIPT_PutDouble
   (
   int32 scripthandle,
   char * sectionname,
   char * entryname,
   double number,
   boolean defaultvalue
   )
   {
   char raw[80];

   if (defaultvalue)
      sprintf( raw, "%c", SCRIPTDEFAULTVALUE );
   else
      sprintf( raw, "%f", number );

   SCRIPT_PutRaw( scripthandle, sectionname, entryname, raw );
   }
