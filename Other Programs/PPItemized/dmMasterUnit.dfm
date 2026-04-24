object dmMaster: TdmMaster
  OldCreateOrder = False
  OnDestroy = DataModuleDestroy
  Height = 240
  Width = 436
  object socket_conn: TSocketConnection
    ServerGUID = '{C2664E25-1EAB-4BB9-861D-66616FBFCE35}'
    ServerName = 'AppRegisterationXCBDEServIII7.Data'
    Port = 5555
    Left = 32
    Top = 10
  end
  object cds_datatimeserver: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_procedure'
    RemoteServer = socket_conn
    Left = 126
    Top = 7
  end
  object cds_pro: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = socket_conn
    Left = 230
    Top = 55
  end
end
