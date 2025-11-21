

PACKAGE sqlite

XLIBRARY libsqlite3.so

\ main routines
FUNCTION: sqlite3_open			( zfilename *db -- i )
FUNCTION: sqlite3_prepare		( db zSQL n *stmt *ztail -- i )
FUNCTION: sqlite3_exec			( db zSQL cb a *err -- i )	\ int (*cb)(void*,int,char**,char**)
FUNCTION: sqlite3_step			( stmt -- i )
FUNCTION: sqlite3_finalize		( stmt -- i )
FUNCTION: sqlite3_close			( db -- i ) 

\ memory routines
FUNCTION: sqlite3_malloc		( i -- a )
FUNCTION: sqlite3_malloc64		( i -- a )
FUNCTION: sqlite3_realloc		( a i -- a )
FUNCTION: sqlite3_realloc64		( a i -- a )
FUNCTION: sqlite3_free			( a -- )
FUNCTION: sqlite3_msize			( a -- i )

\ fetching values from rows
FUNCTION: sqlite3_column_blob		( stmt i -- a )
FUNCTION: sqlite3_column_double		( stmt i -- d ) 
FUNCTION: sqlite3_column_int		( stmt i -- i )
FUNCTION: sqlite3_column_int64		( stmt i -- i i )
FUNCTION: sqlite3_column_text		( stmt i -- a )
FUNCTION: sqlite3_column_text16		( stmt i -- a )
FUNCTION: sqlite3_column_value		( stmt i -- a )
FUNCTION: sqlite3_column_bytes		( stmt i -- i )
FUNCTION: sqlite3_column_bytes16	( stmt i -- i )
FUNCTION: sqlite3_column_type		( stmt i -- i )
FUNCTION: sqlite3_column_name		( stmt i -- a )

\ binding functions for prepared statements
FUNCTION: sqlite3_bind_blob		( stmt i a i cb -- i )
FUNCTION: sqlite3_bind_blob64		( stmt i a i cb -- i )
FUNCTION: sqlite3_bind_double		( stmt i d -- i )
FUNCTION: sqlite3_bind_int		( stmt i i -- i )
FUNCTION: sqlite3_bind_int64		( stmt i i -- i )
FUNCTION: sqlite3_bind_null		( stmt i -- i )
FUNCTION: sqlite3_bind_text		( stmt z i cb -- i )
FUNCTION: sqlite3_bind_text16		( stmt i a i cb -- i )
FUNCTION: sqlite3_bind_text64		( stmt i a i cb i -- i )
FUNCTION: sqlite3_bind_value		( stmt i a -- i )
FUNCTION: sqlite3_bind_pointer		( stmt i a a cb -- i )
FUNCTION: sqlite3_bind_zeroblob		( stmt i i -- i )
FUNCTION: sqlite3_bind_zeroblob64	( stmt i i -- i ) 




END-PACKAGE
