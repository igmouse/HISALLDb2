object data: Tdata
  OldCreateOrder = False
  Left = 278
  Top = 234
  Height = 289
  Width = 530
  object Database1: TDatabase
    AliasName = 'BCSQLHIS2006'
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
  object dbx_genno: TQuery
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
  object dbx_sqlcmd: TQuery
    DatabaseName = 'HISLINKSQL'
    SessionName = 'Default'
    Left = 144
    Top = 40
  end
  object sqlcmd: TDataSetProvider
    DataSet = dbx_sqlcmd
    Options = [poAllowCommandText]
    OnDataRequest = sqlcmdDataRequest
    Left = 240
    Top = 40
  end
  object genno: TDataSetProvider
    DataSet = dbx_genno
    OnDataRequest = gennoDataRequest
    Left = 240
    Top = 88
  end
  object systemdate: TDataSetProvider
    OnDataRequest = systemdateDataRequest
    Left = 240
    Top = 136
  end
end
