// CodeGear C++Builder
// Copyright (c) 1995, 2013 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'LiteStaticVirtual.pas' rev: 25.00 (MacOS)

#ifndef LitestaticvirtualHPP
#define LitestaticvirtualHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.Classes.hpp>	// Pascal unit
#include <Posix.Base.hpp>	// Pascal unit
#include <Posix.SysTypes.hpp>	// Pascal unit
#include <System.SysUtils.hpp>	// Pascal unit
#include <CLRClasses.hpp>	// Pascal unit
#include <CRTypes.hpp>	// Pascal unit
#include <CRFunctions.hpp>	// Pascal unit
#include <CREncryption.hpp>	// Pascal unit
#include <MemData.hpp>	// Pascal unit
#include <MemUtils.hpp>	// Pascal unit
#include <System.SyncObjs.hpp>	// Pascal unit
#include <System.DateUtils.hpp>	// Pascal unit
#include <LiteConstsVirtual.hpp>	// Pascal unit
#include <LiteCallVirtual.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Litestaticvirtual
{
//-- type declarations -------------------------------------------------------
typedef NativeUInt size_t;

typedef int errno_t;

typedef void * pSQLite3Pager;

typedef void * pSQLite3BTree;

struct tm;
typedef tm *ptm;

#pragma pack(push,1)
struct DECLSPEC_DRECORD tm
{
public:
	int tm_sec;
	int tm_min;
	int tm_hour;
	int tm_mday;
	int tm_mon;
	int tm_year;
	int tm_wday;
	int tm_yday;
	int tm_isdst;
};
#pragma pack(pop)


struct TSQLite3Backend;
typedef TSQLite3Backend *pSQLite3Backend;

struct DECLSPEC_DRECORD TSQLite3Backend
{
public:
	char *zName;
	void *pBt;
	System::Byte inTrans;
	System::Byte safety_level;
	void *pSchema;
};


typedef System::DynamicArray<pSQLite3Backend> TSQLite3BackendArray;

typedef TSQLite3BackendArray *pSQLite3BackendArray;

class DELPHICLASS TSQLiteCodec;
typedef TSQLiteCodec* *pSQLiteCodec;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TSQLiteCodec : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	int FBufferSize;
	void *FDecodeBuffer;
	void *FEncodeBuffer;
	Crencryption::TCREncryptor* FReadCipher;
	Crencryption::TCREncryptor* FWriteCipher;
	System::AnsiString FReadEncryptionKey;
	System::AnsiString FWriteEncryptionKey;
	Crencryption::TCREncryptionAlgorithm FEncryptionAlgorithm;
	void __fastcall SetBufferSize(int Value);
	void __fastcall SetReadEncryptionKey(System::AnsiString Value);
	void __fastcall SetWriteEncryptionKey(System::AnsiString Value);
	
public:
	__fastcall TSQLiteCodec(System::AnsiString ReadKey, System::AnsiString WriteKey, Crencryption::TCREncryptionAlgorithm Algorithm);
	__fastcall virtual ~TSQLiteCodec(void);
	__property Crencryption::TCREncryptionAlgorithm EncryptionAlgorithm = {read=FEncryptionAlgorithm, nodefault};
	__property System::AnsiString ReadEncryptionKey = {read=FReadEncryptionKey, write=SetReadEncryptionKey};
	__property System::AnsiString WriteEncryptionKey = {read=FWriteEncryptionKey, write=SetWriteEncryptionKey};
	__property Crencryption::TCREncryptor* ReadCipher = {read=FReadCipher};
	__property Crencryption::TCREncryptor* WriteCipher = {read=FWriteCipher};
	__property void * DecodeBuffer = {read=FDecodeBuffer};
	__property void * EncodeBuffer = {read=FEncodeBuffer};
	__property int BufferSize = {read=FBufferSize, write=SetBufferSize, nodefault};
};

#pragma pack(pop)

typedef int __cdecl (*qsort_callback)(void * p1, void * p2);

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE int _fltused;
static const System::Int8 EINVAL = System::Int8(0x16);
static const System::Int8 SQLITE_FILE_HEADER_SIZE_OLD = System::Int8(0x10);
static const System::Int8 SQLITE_FILE_HEADER_SIZE = System::Int8(0x64);
extern DELPHI_PACKAGE System::Word __turbofloat;
extern DELPHI_PACKAGE System::Syncobjs::TCriticalSection* SQLiteCodecSection;
extern DELPHI_PACKAGE Litecallvirtual::sqlite3_vfs sqlite3VfsRec;
extern DELPHI_PACKAGE Litecallvirtual::sqlite3_io_methods sqlite3IOMethodsRec;
extern DELPHI_PACKAGE int __fastcall NoStaticEncryption(void);
extern DELPHI_PACKAGE void __fastcall DoInitStaticFunction(Litecallvirtual::TSQLite3API* const API);
extern DELPHI_PACKAGE int __cdecl sqlite3_key(void * pSQLite, char * key, int size);
extern DELPHI_PACKAGE int __cdecl sqlite3_key_v2(void * pSQLite, char * dbName, char * key, int size);
extern DELPHI_PACKAGE int __cdecl sqlite3_rekey(void * pSQLite, char * newkey, int size);
extern DELPHI_PACKAGE int __cdecl sqlite3_rekey_v2(void * pSQLite, char * dbName, char * newkey, int size);
extern DELPHI_PACKAGE void __cdecl sqlite3_activate_see(char * zPassPhrase);
extern DELPHI_PACKAGE int __cdecl sqlite3CustomPragma(void * pSQLite, int nDb, char * Left, char * Right);
extern DELPHI_PACKAGE int __cdecl sqlite3CodecAttach(void * pSQLite, int nDb, char * key, int size, Liteconstsvirtual::TLiteEncryptionAlgorithm Algorithm = (Liteconstsvirtual::TLiteEncryptionAlgorithm)(0x7));
extern DELPHI_PACKAGE void __cdecl sqlite3CodecGetKey(void * pSQLite, int nDb, void * &key, void * &size);
extern DELPHI_PACKAGE void __fastcall Sqlite3CodecSetKey(void * pSQLite, int nDb, char * key, bool is_read, Liteconstsvirtual::TLiteEncryptionAlgorithm Algorithm = (Liteconstsvirtual::TLiteEncryptionAlgorithm)(0x7));
extern DELPHI_PACKAGE __int64 __cdecl _ftol(void);
extern DELPHI_PACKAGE unsigned __int64 __cdecl _ftoul(void);
extern DELPHI_PACKAGE void * __cdecl malloc(NativeUInt size);
extern DELPHI_PACKAGE void * __cdecl realloc(void * pmem, NativeUInt size);
extern DELPHI_PACKAGE void __cdecl memcpy(void * dest, const void * source, NativeUInt size);
extern DELPHI_PACKAGE void __cdecl free(void * pmem);
extern DELPHI_PACKAGE void * __cdecl memset(void * pmem, int value, NativeUInt size);
extern DELPHI_PACKAGE void __cdecl memmove(void * dest, const void * source, NativeUInt size);
extern DELPHI_PACKAGE int __cdecl memcmp(void * p1, void * p2, NativeUInt size);
extern DELPHI_PACKAGE int __cdecl strlen(void * pstr);
extern DELPHI_PACKAGE void __fastcall _lldiv(void);
extern DELPHI_PACKAGE void __fastcall _lludiv(void);
extern DELPHI_PACKAGE void __fastcall _llmod(void);
extern DELPHI_PACKAGE void __fastcall _llmul(void);
extern DELPHI_PACKAGE void __fastcall _llumod(void);
extern DELPHI_PACKAGE void __fastcall _llshl(void);
extern DELPHI_PACKAGE void __fastcall _llshr(void);
extern DELPHI_PACKAGE void __fastcall _llushr(void);
extern DELPHI_PACKAGE int __cdecl strncmp(System::PByte p1, System::PByte p2, NativeUInt size);
extern DELPHI_PACKAGE int __cdecl strcmp(System::PByte p1, System::PByte p2);
extern DELPHI_PACKAGE ptm __cdecl localtime(void * timer);
extern DELPHI_PACKAGE void __cdecl qsort(System::PByte base, NativeUInt num, NativeUInt width, qsort_callback compare);
extern DELPHI_PACKAGE System::UnicodeString __fastcall GetWorkingDir(void);
extern DELPHI_PACKAGE void * __cdecl sqlite3_malloc(int n);
extern DELPHI_PACKAGE void __cdecl sqlite3_randomness(int cnt, void * Buf);
extern DELPHI_PACKAGE int __cdecl sqlite3_enable_shared_cache(int Value);
extern DELPHI_PACKAGE void * __cdecl sqlite3_backup_init(void * pDest, char * zDestName, void * pSource, char * zSourceName);
extern DELPHI_PACKAGE int __cdecl sqlite3_backup_step(void * p, int nPage);
extern DELPHI_PACKAGE int __cdecl sqlite3_backup_finish(void * p);
extern DELPHI_PACKAGE int __cdecl sqlite3_backup_remaining(void * p);
extern DELPHI_PACKAGE int __cdecl sqlite3_backup_pagecount(void * p);
extern DELPHI_PACKAGE int __cdecl sqlite3_finalize(void * pStmt);
extern DELPHI_PACKAGE int __cdecl sqlite3_reset(void * pStmt);
extern DELPHI_PACKAGE void * __cdecl sqlite3_value_blob(void * pValue);
extern DELPHI_PACKAGE int __cdecl sqlite3_value_bytes(void * pValue);
extern DELPHI_PACKAGE int __cdecl sqlite3_value_bytes16(void * pValue);
extern DELPHI_PACKAGE double __cdecl sqlite3_value_double(void * pValue);
extern DELPHI_PACKAGE int __cdecl sqlite3_value_int(void * pValue);
extern DELPHI_PACKAGE __int64 __cdecl sqlite3_value_int64(void * pValue);
extern DELPHI_PACKAGE void * __cdecl sqlite3_value_text(void * pValue);
extern DELPHI_PACKAGE void * __cdecl sqlite3_value_text16(void * pValue);
extern DELPHI_PACKAGE int __cdecl sqlite3_value_type(void * pValue);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_blob(void * pContext, void * pBlob, int Size, void * pDestrType);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_double(void * pContext, double Value);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_error(void * pContext, void * pMsg, int Size);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_error16(void * pContext, void * pMsg, int Size);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_int(void * pContext, int Value);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_int64(void * pContext, __int64 Value);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_null(void * pContext);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_text(void * pContext, void * pStr, int Size, void * pDestrType);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_text16(void * pContext, void * pStr, int Size, void * pDestrType);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_text16be(void * pContext, void * pStr, int Size, void * pDestrType);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_text16le(void * pContext, void * pStr, int Size, void * pDestrType);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_value(void * pContext, void * Value);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_zeroblob(void * pContext, int Size);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_error_code(void * pContext, int ErrorCode);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_error_toobig(void * pContext);
extern DELPHI_PACKAGE void __cdecl sqlite3_result_error_nomem(void * pContext);
extern DELPHI_PACKAGE int __cdecl sqlite3_step(void * pStmt);
extern DELPHI_PACKAGE void * __cdecl sqlite3_user_data(void * pContext);
extern DELPHI_PACKAGE int __cdecl sqlite3_column_count(void * pStmt);
extern DELPHI_PACKAGE void * __cdecl sqlite3_column_blob(void * pStmt, int iCol);
extern DELPHI_PACKAGE int __cdecl sqlite3_column_bytes(void * pStmt, int iCol);
extern DELPHI_PACKAGE double __cdecl sqlite3_column_double(void * pStmt, int iCol);
extern DELPHI_PACKAGE int __cdecl sqlite3_column_int(void * pStmt, int iCol);
extern DELPHI_PACKAGE __int64 __cdecl sqlite3_column_int64(void * pStmt, int iCol);
extern DELPHI_PACKAGE char * __cdecl sqlite3_column_text(void * pStmt, int iCol);
extern DELPHI_PACKAGE int __cdecl sqlite3_column_type(void * pStmt, int iCol);
extern DELPHI_PACKAGE char * __cdecl sqlite3_column_name(void * pStmt, int iCol);
extern DELPHI_PACKAGE char * __cdecl sqlite3_column_decltype(void * pStmt, int iCol);
extern DELPHI_PACKAGE char * __cdecl sqlite3_column_database_name(void * pStmt, int iCol);
extern DELPHI_PACKAGE char * __cdecl sqlite3_column_table_name(void * pStmt, int iCol);
extern DELPHI_PACKAGE char * __cdecl sqlite3_column_origin_name(void * pStmt, int iCol);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_blob(void * pStmt, int index, void * value, int size, void * destr);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_double(void * pStmt, int index, double value);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_int(void * pStmt, int index, int value);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_int64(void * pStmt, int index, __int64 value);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_null(void * pStmt, int index);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_text(void * pStmt, int index, char * value, int size, void * destr);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_zeroblob(void * pStmt, int index, int size);
extern DELPHI_PACKAGE int __cdecl sqlite3_bind_parameter_count(void * pStmt);
extern DELPHI_PACKAGE char * __cdecl sqlite3_bind_parameter_name(void * pStmt, int Index);
extern DELPHI_PACKAGE int __cdecl sqlite3_enable_load_extension(void * pSQLite, int OnOff);
extern DELPHI_PACKAGE int __cdecl sqlite3_prepare_v2(void * db, char * zSql, int nByte, /* out */ void * &ppStmt, /* out */ void * &pzTail);
extern DELPHI_PACKAGE int __cdecl sqlite3_create_module(void * pSQLite, void * zName, void * p, void * pClientData);
extern DELPHI_PACKAGE int __cdecl sqlite3_create_module_v2(void * pSQLite, void * zName, void * p, void * pClientData, void * xDestroy);
extern DELPHI_PACKAGE int __cdecl sqlite3_declare_vtab(void * pSQLite, const void * zCreateTable);
extern DELPHI_PACKAGE int __cdecl sqlite3_vtab_config(void * pSQLite, int op, int flag);
extern DELPHI_PACKAGE char * __cdecl sqlite3_libversion(void);
extern DELPHI_PACKAGE int __cdecl sqlite3_libversion_number(void);
extern DELPHI_PACKAGE int __cdecl sqlite3_initialize(void);
extern DELPHI_PACKAGE int __cdecl sqlite3_shutdown(void);
extern DELPHI_PACKAGE int __cdecl sqlite3_db_release_memory(void * pDb);
extern DELPHI_PACKAGE __int64 __cdecl sqlite3_last_insert_rowid(void * pDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_changes(void * pDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_close(void * pDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_busy_handler(void * pSQLite, void * func, void * userData);
extern DELPHI_PACKAGE int __cdecl sqlite3_busy_timeout(void * pSQLite, int MilliSeconds);
extern DELPHI_PACKAGE int __cdecl sqlite3_create_function(void * pSQLite, char * zFunctionName, int nArg, int eTextRep, void * pApp, void * xFunc, void * xStep, void * xFinal);
extern DELPHI_PACKAGE int __cdecl sqlite3_create_function16(void * pSQLite, System::WideChar * zFunctionName, int nArg, int eTextRep, void * pApp, void * xFunc, void * xStep, void * xFinal);
extern DELPHI_PACKAGE int __cdecl sqlite3_overload_function(void * pSQLite, char * zFunctionName, int nArg);
extern DELPHI_PACKAGE char * __cdecl sqlite3_errmsg(void * pDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_errcode(void * pDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_extended_errcode(void * pDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_limit(void * pDb, int id, int newVal);
extern DELPHI_PACKAGE int __cdecl sqlite3_open(char * filename, /* out */ void * &ppDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_open_v2(char * filename, /* out */ void * &ppDb, int flags, char * zVfs);
extern DELPHI_PACKAGE int __cdecl sqlite3_open16(System::WideChar * filename, /* out */ void * &ppDb);
extern DELPHI_PACKAGE int __cdecl sqlite3_create_collation(void * pSQLite, char * zName, int eTextRep, void * userData, void * func);
extern DELPHI_PACKAGE int __cdecl sqlite3_create_collation16(void * pSQLite, System::WideChar * zName, int eTextRep, void * userData, void * func);
extern DELPHI_PACKAGE int __cdecl sqlite3_table_column_metadata(void * pDb, void * zDbName, void * zTableName, void * zColumnName, /* out */ void * &pzDataType, /* out */ void * &pzCollSeq, /* out */ int &pNotNull, /* out */ int &pPrimaryKey, /* out */ int &pAutoinc);
extern DELPHI_PACKAGE int __cdecl sqlite3_extended_result_codes(void * pDb, int onoff);
extern DELPHI_PACKAGE char * __cdecl sqlite3_uri_parameter(char * zFilename, char * zParam);
extern DELPHI_PACKAGE int __cdecl sqlite3_db_readonly(void * pDb, char * zDbName);
extern DELPHI_PACKAGE pSQLite3Backend __cdecl lite_sqlite3GetBackend(void * pSQLite, int nDb);
extern DELPHI_PACKAGE void * __cdecl lite_sqlite3GetBtreePager(void * pBTree);
extern DELPHI_PACKAGE int __cdecl lite_sqlite3BtreeGetPageSize(void * pBTree);
extern DELPHI_PACKAGE int __cdecl lite_sqlite3BtreeBeginTrans(void * pBTree, int wrflag);
extern DELPHI_PACKAGE void * __cdecl lite_sqlite3PagerGetCodec(void * pPager);
extern DELPHI_PACKAGE void __cdecl lite_sqlite3PagerSetCodec(void * pPager, void * xCodec, void * xCodecSizeChng, void * xCodecFree, void * pCodec);
extern DELPHI_PACKAGE void __cdecl lite_sqlite3PagerPagecount(void * pPager, System::PInteger pnPage);
extern DELPHI_PACKAGE int __cdecl lite_sqlite3PagerIsMjPgno(void * pPager, unsigned pgno);
extern DELPHI_PACKAGE int __cdecl lite_sqlite3PagerGet(void * pPager, unsigned pgno, void * ppPage);
extern DELPHI_PACKAGE int __cdecl lite_sqlite3PagerWrite(void * pDbPage);
extern DELPHI_PACKAGE void __cdecl lite_sqlite3PagerUnref(void * pPg);
extern DELPHI_PACKAGE int __cdecl lite_sqlite3BtreeCommit(void * pBTree);
extern DELPHI_PACKAGE int __cdecl lite_sqlite3BtreeRollback(void * pBTree, int tripCode);
extern DELPHI_PACKAGE void __cdecl sqlite3InitVfsFunctions(Litecallvirtual::psqlite3_vfs structVfs);
}	/* namespace Litestaticvirtual */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_LITESTATICVIRTUAL)
using namespace Litestaticvirtual;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// LitestaticvirtualHPP
