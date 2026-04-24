object data: Tdata
  OldCreateOrder = False
  OnCreate = RemoteDataModuleCreate
  OnDestroy = RemoteDataModuleDestroy
  Left = 187
  Top = 185
  Height = 523
  Width = 491
  object dsp_getdatetime: TDataSetProvider
    Options = [poAutoRefresh]
    OnDataRequest = dsp_getdatetimeDataRequest
    Left = 414
    Top = 78
  end
  object dsp_genno: TDataSetProvider
    DataSet = sdq_genno
    OnDataRequest = dsp_gennoDataRequest
    Left = 412
    Top = 149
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
    Left = 129
    Top = 217
  end
  object ds_sdetail2: TDataSource
    DataSet = sdq_detail2
    Left = 129
    Top = 272
  end
  object ds_sdetail3: TDataSource
    DataSet = sdq_detail3
    Left = 128
    Top = 331
  end
  object sd_database: TDatabase
    AliasName = 'HIS'
    DatabaseName = 'HIS_LINK'
    LoginPrompt = False
    Params.Strings = (
      'user name='
      'password=')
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
  object dsp_driver: TDataSetProvider
    OnDataRequest = dsp_driverDataRequest
    Left = 412
    Top = 216
  end
  object sdq_genno: TStoredProc
    DatabaseName = 'HIS_LINK'
    StoredProcName = 'GENARATE'
    Left = 312
    Top = 152
    ParamData = <
      item
        DataType = ftString
        Name = 'IN_COMPANY'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'IN_PB_RUN_CD'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'OUT_NO'
        ParamType = ptOutput
      end>
  end
end
