object Data: TData
  OldCreateOrder = False
  OnCreate = RemoteDataModuleCreate
  OnDestroy = RemoteDataModuleDestroy
  Left = 208
  Top = 147
  Height = 486
  Width = 515
  object dsp_getdatetime: TDataSetProvider
    DataSet = sdq_getdatetime
    Options = [poAutoRefresh]
    OnDataRequest = dsp_getdatetimeDataRequest
    Left = 414
    Top = 78
  end
  object dsp_genno: TDataSetProvider
    DataSet = sdq_genno
    OnDataRequest = dsp_gennoDataRequest
    Left = 412
    Top = 146
  end
  object dsp_cmd: TDataSetProvider
    DataSet = sdq_cmd
    Options = [poAllowCommandText]
    OnDataRequest = dsp_cmdDataRequest
    Left = 130
    Top = 85
  end
  object dsp_nest: TDataSetProvider
    DataSet = sdq_head1
    OnDataRequest = dsp_nestDataRequest
    Left = 224
    Top = 151
  end
  object ds_shead1: TDataSource
    DataSet = sdq_head1
    Left = 131
    Top = 150
  end
  object ds_sdetail1: TDataSource
    DataSet = sdq_detail1
    Left = 131
    Top = 220
  end
  object ds_sdetail2: TDataSource
    DataSet = sdq_detail2
    Left = 132
    Top = 275
  end
  object ds_sdetail3: TDataSource
    DataSet = sdq_detail3
    Left = 133
    Top = 326
  end
  object sd_database: TDatabase
    AliasName = 'HIS'
    DatabaseName = 'HIS_LINK'
    KeepConnection = False
    LoginPrompt = False
    Params.Strings = (
      '=')
    SessionName = 'Default'
    Left = 40
    Top = 24
  end
  object sdq_head1: TQuery
    DatabaseName = 'HIS_LINK'
    Left = 40
    Top = 152
  end
  object sdq_detail1: TQuery
    DatabaseName = 'HIS_LINK'
    DataSource = ds_shead1
    Left = 40
    Top = 216
  end
  object sdq_detail2: TQuery
    DatabaseName = 'HIS_LINK'
    DataSource = ds_sdetail1
    Left = 40
    Top = 272
  end
  object sdq_detail3: TQuery
    DatabaseName = 'HIS_LINK'
    DataSource = ds_sdetail2
    Left = 40
    Top = 328
  end
  object sdq_detail4: TQuery
    DatabaseName = 'HIS_LINK'
    DataSource = ds_sdetail3
    Left = 40
    Top = 384
  end
  object sdq_cmd: TQuery
    DatabaseName = 'HIS_LINK'
    Left = 40
    Top = 88
  end
  object sdq_getdatetime: TQuery
    DatabaseName = 'HIS_LINK'
    Left = 312
    Top = 80
  end
  object sdq_genno: TQuery
    DatabaseName = 'HIS_LINK'
    Left = 312
    Top = 144
  end
  object getprimary: TTable
    DatabaseName = 'HIS_LINK'
    Left = 312
    Top = 208
  end
end
