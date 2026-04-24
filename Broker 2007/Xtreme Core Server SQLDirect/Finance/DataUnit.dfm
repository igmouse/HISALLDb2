object Data: TData
  OldCreateOrder = False
  OnCreate = RemoteDataModuleCreate
  OnDestroy = RemoteDataModuleDestroy
  Left = 350
  Top = 276
  Height = 376
  Width = 460
  object dsp_getdatetime: TDataSetProvider
    Options = [poAutoRefresh]
    OnDataRequest = dsp_getdatetimeDataRequest
    Left = 366
    Top = 123
  end
  object dsp_genno: TDataSetProvider
    OnDataRequest = dsp_gennoDataRequest
    Left = 365
    Top = 180
  end
  object dsp_cmd: TDataSetProvider
    Options = [poAllowCommandText]
    OnDataRequest = dsp_cmdDataRequest
    Left = 280
    Top = 20
  end
  object dsp_nest: TDataSetProvider
    OnDataRequest = dsp_nestDataRequest
    Left = 280
    Top = 71
  end
  object ds_shead1: TDataSource
    Left = 108
    Top = 77
  end
  object ds_sdetail1: TDataSource
    Left = 106
    Top = 131
  end
  object ds_sdetail2: TDataSource
    Left = 107
    Top = 186
  end
  object ds_sdetail3: TDataSource
    Left = 105
    Top = 246
  end
  object dsp_procedure: TDataSetProvider
    OnDataRequest = dsp_procedureDataRequest
    Left = 367
    Top = 232
  end
end
