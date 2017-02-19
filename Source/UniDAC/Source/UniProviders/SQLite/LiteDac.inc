
//////////////////////////////////////////////////
//  SQLite Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I Dac.inc}

{$DEFINE UNIDACPRO}

{$IFNDEF NOSTATIC}
  {$IFDEF STD}
    {$IFNDEF LITE}
      {$DEFINE NOSTATIC}
    {$ENDIF}
  {$ENDIF}

  {$IFDEF FPC}
    {$DEFINE NOSTATIC}
  {$ENDIF}

  {$IFNDEF NOSTATIC}
    {$IFDEF IOS}
      {$IFNDEF CPUARM}
        {$DEFINE NOSTATIC}
      {$ENDIF}
    {$ENDIF}
  {$ENDIF}
{$ENDIF}

{$IFNDEF NOSTATIC}
  {$IFNDEF MSWINDOWS}
    {$DEFINE CUSTOM_VFS}
  {$ENDIF}
  {$IFDEF WIN_VFS}
    {$DEFINE CUSTOM_VFS}
  {$ENDIF}

  {$IFDEF CUSTOM_VFS}
    {$IFDEF ANDROID}
      {$DEFINE MOBILE_VFS}
      {$DEFINE ANDROID_VFS}
    {$ELSE}
      {$IFDEF IOS}
        {$IFDEF CPUARM}
          {$DEFINE MOBILE_VFS}
          {$DEFINE IOS_VFS}
        {$ELSE}
          {$DEFINE NOSTATIC}
        {$ENDIF}
      {$ELSE}
        {$IFDEF MACOS}
          {$DEFINE OSX32_VFS}
        {$ELSE}
          {$IFNDEF WIN_VFS}
            {$DEFINE NOSTATIC}
          {$ENDIF}
        {$ENDIF}
      {$ENDIF}
    {$ENDIF}
  {$ENDIF}
{$ENDIF}

{$IFNDEF NOSTATIC}
  {$DEFINE CODEC}
{$ENDIF}


{$IFDEF NOIMPLEMENT}
  {$UNDEF NOIMPLEMENT}
{$ENDIF}  

{$IFDEF VER20P}
  {$IFDEF MSWINDOWS}
    {$DEFINE NOIMPLEMENT}
  {$ENDIF}
{$ENDIF}
