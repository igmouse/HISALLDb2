object Data: TData
  OldCreateOrder = False
  OnCreate = RemoteDataModuleCreate
  OnDestroy = RemoteDataModuleDestroy
  Left = 301
  Top = 173
  Height = 450
  Width = 655
  object dsp_getdatetime: TDataSetProvider
    DataSet = sdq_getdatetime
    Options = [poAutoRefresh]
    OnDataRequest = dsp_getdatetimeDataRequest
    Left = 368
    Top = 154
  end
  object dsp_genno: TDataSetProvider
    DataSet = sp_genno
    OnDataRequest = dsp_gennoDataRequest
    Left = 368
    Top = 208
  end
  object dsp_cmd: TDataSetProvider
    DataSet = sdq_cmd
    Options = [poAllowCommandText]
    OnDataRequest = dsp_cmdDataRequest
    Left = 279
    Top = 43
  end
  object dsp_nest: TDataSetProvider
    DataSet = sdq_head1
    OnDataRequest = dsp_nestDataRequest
    Left = 278
    Top = 103
  end
  object ds_shead1: TDataSource
    DataSet = sdq_head1
    Left = 113
    Top = 101
  end
  object ds_sdetail1: TDataSource
    DataSet = sdq_detail1
    Left = 112
    Top = 156
  end
  object ds_sdetail2: TDataSource
    DataSet = sdq_detail2
    Left = 111
    Top = 212
  end
  object ds_sdetail3: TDataSource
    DataSet = sdq_detail3
    Left = 110
    Top = 273
  end
  object sd_database: TDatabase
    AliasName = 'HIS'
    DatabaseName = 'DB2_HIS'
    LoginPrompt = False
    Params.Strings = (
      'USER Name=db2admin'
      'Password=admin')
    SessionName = 'Session1_1'
    Left = 31
    Top = 103
  end
  object sdq_cmd: TQuery
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 198
    Top = 41
  end
  object sdq_head1: TQuery
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 196
    Top = 101
  end
  object sdq_detail1: TQuery
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 195
    Top = 154
  end
  object sdq_detail2: TQuery
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 195
    Top = 213
  end
  object sdq_detail3: TQuery
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 195
    Top = 270
  end
  object sdq_detail4: TQuery
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 195
    Top = 328
  end
  object sdq_getdatetime: TQuery
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 278
    Top = 155
  end
  object Session1: TSession
    AutoSessionName = True
    Left = 66
    Top = 44
  end
  object sp_genno: TStoredProc
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    StoredProcName = 'GENARATE'
    Left = 278
    Top = 216
    ParamData = <
      item
        DataType = ftString
        Name = 'OUT_NO'
        ParamType = ptOutput
        Value = 'YYYnn'
      end
      item
        DataType = ftString
        Name = 'IN_COMPANY'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftString
        Name = 'IN_PB_RUN_CD'
        ParamType = ptInput
        Value = 'HIS'
      end>
  end
  object dsp_procedure: TDataSetProvider
    DataSet = sp_procedure
    OnDataRequest = dsp_procedureDataRequest
    Left = 367
    Top = 270
  end
  object sp_procedure: TStoredProc
    DatabaseName = 'DB2_HIS'
    SessionName = 'Session1_1'
    Left = 281
    Top = 269
  end
end
