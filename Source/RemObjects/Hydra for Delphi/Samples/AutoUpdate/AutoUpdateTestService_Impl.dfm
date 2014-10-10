object AutoUpdateTestService: TAutoUpdateTestService
  OldCreateOrder = True
  FileSearchInfo = <
    item
      SearchMask = '$APPLICATION\Update.1\ApplicationDir\*.*'
      Recursive = True
      TargetClientDirectory = '$APPLICATION'
    end
    item
      SearchMask = '$APPLICATION\Update.1\WindowsDirUpdates\*.*'
      Recursive = False
      TargetClientDirectory = '$WINDOWS'
    end>
  UpdateComparisonMethod = ucmCompareTime
  OnVerifyUpdateStatus = HYAutoUpdateServiceVerifyUpdateStatus
  Left = 71
  Top = 77
  Height = 300
  Width = 300
end
