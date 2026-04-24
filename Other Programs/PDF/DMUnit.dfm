object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 186
  Width = 293
  object socket_conn: TSocketConnection
    ServerName = 'AppRegHybitLoadBalanceBDEServerV4.Data'
    Host = '192.168.200.8'
    Port = 8888
    Left = 88
    Top = 40
  end
end
