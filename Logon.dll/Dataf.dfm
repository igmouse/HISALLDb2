object dm: Tdm
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 207
  Top = 85
  Height = 293
  Width = 356
  object SocketConnection: TSocketConnection
    ServerGUID = '{ED9261E1-6A0F-47E7-934F-8AC3B8651596}'
    ServerName = 'AppFinanceSDXCServ.Data'
    Host = '127.0.0.1'
    Port = 5555
    Left = 56
    Top = 32
  end
  object scm_user: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection
    Left = 168
    Top = 32
  end
  object dscm_user: TDataSource
    DataSet = scm_user
    Left = 240
    Top = 32
  end
  object pbm_cmp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection
    Left = 168
    Top = 88
  end
  object dpbm_cmp: TDataSource
    DataSet = pbm_cmp
    Left = 240
    Top = 88
  end
  object scm_update_list: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection
    Left = 168
    Top = 144
  end
end
