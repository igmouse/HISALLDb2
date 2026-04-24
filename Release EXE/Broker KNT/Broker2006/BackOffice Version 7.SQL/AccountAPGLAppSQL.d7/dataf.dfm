object data: Tdata
  OldCreateOrder = False
  Left = 265
  Top = 270
  Height = 426
  Width = 676
  object Database1: TDatabase
    AliasName = 'BC5_APGLSQL'
    DatabaseName = 'HISLINKSQL'
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=sa'
      'PASSWORD=')
    SessionName = 'Default'
    BeforeConnect = Database1BeforeConnect
    Left = 48
    Top = 40
  end
  object dbx_sqlcmd: TQuery
    AutoRefresh = True
    DatabaseName = 'HISLINKSQL'
    SessionName = 'Default'
    Left = 144
    Top = 40
  end
  object dbx_genno: TQuery
    AutoRefresh = True
    DatabaseName = 'HISLINKSQL'
    SessionName = 'Default'
    SQL.Strings = (
      'select * from pbm_ctrl')
    Left = 144
    Top = 88
    object dbx_gennoPB_VT_CD: TStringField
      FieldName = 'PB_VT_CD'
      Origin = 'HISLINKDB2.pbm_ctrl.PB_VT_CD'
      FixedChar = True
      Size = 2
    end
    object dbx_gennoPB_RUN_CD: TStringField
      FieldName = 'PB_RUN_CD'
      Origin = 'HISLINKDB2.pbm_ctrl.PB_RUN_CD'
      FixedChar = True
      Size = 6
    end
    object dbx_gennoPB_RUN_DES: TStringField
      FieldName = 'PB_RUN_DES'
      Origin = 'HISLINKDB2.pbm_ctrl.PB_RUN_DES'
      Size = 30
    end
    object dbx_gennoPB_RUN_NO: TIntegerField
      FieldName = 'PB_RUN_NO'
      Origin = 'HISLINKDB2.pbm_ctrl.PB_RUN_NO'
    end
    object dbx_gennoPB_RUN_YR: TSmallintField
      FieldName = 'PB_RUN_YR'
      Origin = 'HISLINKDB2.pbm_ctrl.PB_RUN_YR'
    end
    object dbx_gennoPB_RUN_DATE: TDateTimeField
      FieldName = 'PB_RUN_DATE'
      Origin = 'HISLINKDB2.pbm_ctrl.PB_RUN_DATE'
    end
    object dbx_gennoPB_UPDATE_STS: TStringField
      FieldName = 'PB_UPDATE_STS'
      Origin = 'HISLINKDB2.pbm_ctrl.PB_UPDATE_STS'
      FixedChar = True
      Size = 1
    end
  end
  object sqlcmd: TDataSetProvider
    DataSet = dbx_sqlcmd
    Options = [poAllowCommandText]
    OnDataRequest = sqlcmdDataRequest
    Left = 240
    Top = 40
  end
  object systemdate: TDataSetProvider
    OnDataRequest = systemdateDataRequest
    Left = 240
    Top = 136
  end
  object dbx_genno1: TSDQuery
    DatabaseName = 'hiscislink'
    SQL.Strings = (
      'select * from pbm_ctrl')
    Left = 328
    Top = 96
    object dbx_genno1PB_VT_CD: TStringField
      FieldName = 'PB_VT_CD'
      Required = True
      Size = 2
    end
    object dbx_genno1PB_RUN_CD: TStringField
      FieldName = 'PB_RUN_CD'
      Required = True
      Size = 6
    end
    object dbx_genno1PB_RUN_DES: TStringField
      FieldName = 'PB_RUN_DES'
      Required = True
      Size = 30
    end
    object dbx_genno1PB_RUN_NO: TIntegerField
      FieldName = 'PB_RUN_NO'
    end
    object dbx_genno1PB_RUN_YR: TSmallintField
      FieldName = 'PB_RUN_YR'
    end
    object dbx_genno1PB_RUN_DATE: TDateTimeField
      FieldName = 'PB_RUN_DATE'
    end
    object dbx_genno1PB_UPDATE_STS: TStringField
      FieldName = 'PB_UPDATE_STS'
      Size = 1
    end
  end
  object dbx_sqlcmd1: TSDQuery
    DatabaseName = 'hiscislink'
    Left = 328
    Top = 40
  end
  object SDDatabase1: TSDDatabase
    LoginPrompt = False
    DatabaseName = 'HISCISLINK'
    IdleTimeOut = 0
    Params.Strings = (
      'USER NAME=sa'
      'PASSWORD=')
    RemoteDatabase = 'BC5_APGLSQL'
    ServerType = stODBC
    SessionName = 'Default'
    BeforeConnect = SDDatabase1BeforeConnect
    Left = 440
    Top = 40
  end
  object Gendb: TDataSetProvider
    Left = 240
    Top = 184
  end
end
