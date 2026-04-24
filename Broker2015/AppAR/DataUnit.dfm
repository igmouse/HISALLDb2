object Data: TData
  OldCreateOrder = False
  OnCreate = RemoteDataModuleCreate
  OnDestroy = RemoteDataModuleDestroy
  Height = 233
  Width = 527
  object uConnection: TUniConnection
    Left = 96
    Top = 112
  end
  object SQLServer: TSQLServerUniProvider
    Left = 96
    Top = 48
  end
  object uCommandQuery: TUniQuery
    Connection = uConnection
    Left = 200
    Top = 49
  end
  object dspCommandQuery: TDataSetProvider
    DataSet = uCommandQuery
    Options = [poAllowCommandText, poUseQuoteChar]
    Left = 294
    Top = 50
  end
end
