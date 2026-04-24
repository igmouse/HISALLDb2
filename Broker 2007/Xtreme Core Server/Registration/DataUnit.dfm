object Data: TData
  OldCreateOrder = False
  OnCreate = RemoteDataModuleCreate
  OnDestroy = RemoteDataModuleDestroy
  Left = 511
  Top = 91
  Height = 418
  Width = 500
  object dsp_getdatetime: TDataSetProvider
    DataSet = sdq_getdatetime
    Options = [poAutoRefresh]
    OnDataRequest = dsp_getdatetimeDataRequest
    Left = 367
    Top = 150
  end
  object dsp_genno: TDataSetProvider
    DataSet = sp_genno
    OnDataRequest = dsp_gennoDataRequest
    Left = 371
    Top = 207
  end
  object dsp_cmd: TDataSetProvider
    DataSet = sdq_cmd
    Options = [poAllowCommandText]
    OnDataRequest = dsp_cmdDataRequest
    Left = 277
    Top = 46
  end
  object dsp_nest: TDataSetProvider
    DataSet = sdq_head1
    OnDataRequest = dsp_nestDataRequest
    Left = 279
    Top = 98
  end
  object ds_shead1: TDataSource
    Left = 109
    Top = 102
  end
  object ds_sdetail1: TDataSource
    Left = 107
    Top = 156
  end
  object ds_sdetail2: TDataSource
    Left = 108
    Top = 211
  end
  object ds_sdetail3: TDataSource
    Left = 106
    Top = 271
  end
  object sd_database: TSDDatabase
    DatabaseName = 'DB2'
    IdleTimeOut = 0
    Params.Strings = (
      'user name=db2admin'
      'password=admin')
    RemoteDatabase = 'HIS'
    ServerType = stDB2
    SessionName = 'SDSession1_4'
    Left = 28
    Top = 105
  end
  object sdq_cmd: TSDQuery
    DatabaseName = 'db2'
    SessionName = 'SDSession1_4'
    Left = 188
    Top = 44
  end
  object sdq_head1: TSDQuery
    DatabaseName = 'db2'
    SessionName = 'SDSession1_4'
    Left = 189
    Top = 96
  end
  object sdq_detail1: TSDQuery
    DatabaseName = 'db2'
    SessionName = 'SDSession1_4'
    Left = 189
    Top = 143
  end
  object sdq_detail2: TSDQuery
    DatabaseName = 'db2'
    SessionName = 'SDSession1_4'
    Left = 190
    Top = 196
  end
  object sdq_detail3: TSDQuery
    DatabaseName = 'db2'
    SessionName = 'SDSession1_4'
    Left = 190
    Top = 250
  end
  object sdq_detail4: TSDQuery
    DatabaseName = 'db2'
    SessionName = 'SDSession1_4'
    Left = 192
    Top = 302
  end
  object sdq_getdatetime: TSDQuery
    DatabaseName = 'db2'
    SessionName = 'SDSession1_4'
    Left = 281
    Top = 150
  end
  object SDSession1: TSDSession
    AutoSessionName = True
    Left = 71
    Top = 40
  end
  object sp_genno: TSDStoredProc
    DatabaseName = 'DB2'
    SessionName = 'SDSession1_4'
    StoredProcName = 'GENARATE'
    Left = 284
    Top = 205
  end
end
