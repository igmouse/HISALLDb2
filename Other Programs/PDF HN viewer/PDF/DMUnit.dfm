object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 499
  Width = 696
  object socket_conn: TSocketConnection
    ServerName = 'AppRegHybitLoadBalanceBDEServerV4.Data'
    Host = '192.168.200.8'
    Port = 8888
    Left = 88
    Top = 40
  end
  object cds_cmp: TClientDataSet
    Aggregates = <>
    CommandText = 
      'select op_hn from opm_pt_local where pb_cmp_cd='#39'1'#39' and op_hn_loc' +
      'al='#39'2006040999'#39
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 152
    Top = 56
  end
  object ds_cmp: TDataSource
    DataSet = cds_cmp
    Left = 200
    Top = 56
  end
end
