{##############################################################################}
{# NexusDB: nxmmDefine.inc %NXDBVERSION%                                      #}
{# NexusDB Memory Manager: nxmmDefine.inc %MMVERSION%                         #}
{# Copyright (c) NexusDB Pty. Ltd. %COPYRIGHT%                                #}
{# All rights reserved.                                                       #}
{##############################################################################}
{# NexusDB: Compiler options/directives include file                          #}
{##############################################################################}

{$I nxDefine.inc}


{$IFNDEF COMPAT}
  {.$DEFINE NX_MM_USE_SAFEMM}
  {.$DEFINE NX_MM_USE_FASTMM4}
{$ENDIF}

{$IFDEF NX_MM_USE_SAFEMM}
  //...
{$ELSE}
  {$IFDEF NX_MM_USE_FASTMM4}
    {$define FullDebugMode}
    {$define CheckHeapForCorruption}
    {$I nxmmFastMM4Options.inc}
  {$ELSE} {uses the NexusMM3 memory pool}
    {$DEFINE NX_DEBUG_MM_ADDR_CHECK}
    {$DEFINE NX_MM_USE_MAPPED_MEMORY}
    {$DEFINE NX_MM_KEEP_BASIC_STATS}
  {$ENDIF}
{$ENDIF}

{$DEFINE NX_MM_USE_VIRTUALALLOC_FOR_INITIAL_ALLOCATION}

{$IFDEF NXMMDLL}
  {.$DEFINE NX_MM_SUPPORT_AWE}
{$ENDIF NXMMDLL}

{$D+}
