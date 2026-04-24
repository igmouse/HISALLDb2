object dm_master: Tdm_master
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 625
  Width = 785
  object socket_conn: TSocketConnection
    ServerGUID = '{C2664E25-1EAB-4BB9-861D-66616FBFCE35}'
    ServerName = 'AppRegisterationXCBDEServIII7.Data'
    Host = '172.16.16.27'
    Port = 5555
    Left = 32
    Top = 10
  end
  object cds_utility: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 99
    Top = 10
  end
  object cds_pfx: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from pbm_pfx'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 29
    Top = 60
  end
  object cds_reli: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 98
    Top = 60
  end
  object cds_nation: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 169
    Top = 59
  end
  object cds_occp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 247
    Top = 58
  end
  object cds_race: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 29
    Top = 122
  end
  object cds_street: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 96
    Top = 121
  end
  object cds_prov: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 169
    Top = 121
  end
  object cds_ampr: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 248
    Top = 122
  end
  object cds_dist: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 28
    Top = 184
  end
  object cds_pay: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 93
    Top = 183
  end
  object cds_ar_code: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 169
    Top = 182
  end
  object cds_dep: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 248
    Top = 185
  end
  object cds_getdata: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 169
    Top = 7
  end
  object cds_cmp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 30
    Top = 242
  end
  object ds_cmp: TDataSource
    DataSet = cds_cmp
    Left = 40
    Top = 252
  end
  object ds_dep: TDataSource
    DataSet = cds_dep
    Left = 257
    Top = 196
  end
  object ds_pfx: TDataSource
    DataSet = cds_pfx
    Left = 46
    Top = 74
  end
  object ds_reli: TDataSource
    DataSet = cds_reli
    Left = 112
    Top = 73
  end
  object ds_nation: TDataSource
    DataSet = cds_nation
    Left = 177
    Top = 72
  end
  object ds_occp: TDataSource
    DataSet = cds_occp
    Left = 254
    Top = 71
  end
  object ds_race: TDataSource
    DataSet = cds_race
    Left = 40
    Top = 133
  end
  object ds_street: TDataSource
    DataSet = cds_street
    Left = 105
    Top = 134
  end
  object ds_prov: TDataSource
    DataSet = cds_prov
    Left = 185
    Top = 134
  end
  object ds_ampr: TDataSource
    DataSet = cds_ampr
    Left = 257
    Top = 134
  end
  object ds_dist: TDataSource
    DataSet = cds_dist
    Left = 39
    Top = 197
  end
  object ds_pay: TDataSource
    DataSet = cds_pay
    Left = 105
    Top = 194
  end
  object ds_ar_code: TDataSource
    DataSet = cds_ar_code
    Left = 182
    Top = 194
  end
  object cds_ctry: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 97
    Top = 244
  end
  object ds_ctry: TDataSource
    DataSet = cds_ctry
    Left = 107
    Top = 254
  end
  object cds_fn_code: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 169
    Top = 249
  end
  object ds_fn_code: TDataSource
    DataSet = cds_fn_code
    Left = 179
    Top = 260
  end
  object cds_lab_code: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 323
    Top = 61
  end
  object cds_xray_code: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 322
    Top = 122
  end
  object cds_service_code: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 324
    Top = 188
  end
  object ds_service_code: TDataSource
    DataSet = cds_service_code
    Left = 333
    Top = 199
  end
  object ds_lab_code: TDataSource
    DataSet = cds_lab_code
    Left = 330
    Top = 74
  end
  object ds_xray_code: TDataSource
    DataSet = cds_xray_code
    Left = 333
    Top = 132
  end
  object ds_df_code: TDataSource
    DataSet = cds_df_code
    Left = 257
    Top = 260
  end
  object cds_df_code: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 250
    Top = 252
  end
  object siLangDispatcher1: TsiLangDispatcher
    ActiveLanguage = 1
    NumOfLanguages = 2
    LangNames.Strings = (
      'Thai'
      'English')
    Language = 'Thai'
    Left = 249
    Top = 7
  end
  object cds_dr: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 404
    Top = 57
  end
  object ds_dr: TDataSource
    DataSet = cds_dr
    Left = 411
    Top = 72
  end
  object cds_package: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 411
    Top = 121
  end
  object ds_package: TDataSource
    DataSet = cds_package
    Left = 418
    Top = 136
  end
  object cds_emp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 327
    Top = 248
  end
  object ds_emp: TDataSource
    DataSet = cds_emp
    Left = 336
    Top = 259
  end
  object cds_fnm_document_type: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = socket_conn
    Left = 423
    Top = 191
  end
  object ds_fnm_document_type: TDataSource
    DataSet = cds_fnm_document_type
    Left = 432
    Top = 205
  end
  object cds_paydes: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 397
    Top = 249
  end
  object ds_paydes: TDataSource
    DataSet = cds_paydes
    Left = 406
    Top = 260
  end
  object cds_expend_grp1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 489
    Top = 58
  end
  object ds_expend_grp1: TDataSource
    DataSet = cds_expend_grp1
    Left = 498
    Top = 69
  end
  object cds_user: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 468
    Top = 249
  end
  object ds_user: TDataSource
    DataSet = cds_user
    Left = 479
    Top = 259
  end
  object cds_fnm_tranfer: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 31
    Top = 310
  end
  object ds_fnm_tranfer: TDataSource
    DataSet = cds_fnm_tranfer
    Left = 40
    Top = 321
  end
  object cds_fnm_paydes: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 123
    Top = 311
  end
  object ds_fnm_paydes: TDataSource
    DataSet = cds_fnm_paydes
    Left = 132
    Top = 322
  end
  object cds_pbm_icd10: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'PB_ICD10_DES;PB_ICD10_CD'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 206
    Top = 312
  end
  object ds_pbm_icd10: TDataSource
    DataSet = cds_pbm_icd10
    Left = 215
    Top = 323
  end
  object cds_pbm_icd9: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 288
    Top = 310
  end
  object ds_pbm_icd9: TDataSource
    DataSet = cds_pbm_icd9
    Left = 321
    Top = 305
  end
  object ClientDataSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 58
    Top = 441
  end
  object DataSource1: TDataSource
    DataSet = ClientDataSet1
    Left = 76
    Top = 456
  end
  object DataSource2: TDataSource
    DataSet = ClientDataSet2
    Left = 65
    Top = 501
  end
  object ppDBPipeline2: TppDBPipeline
    DataSource = DataSource2
    UserName = 'DBPipeline2'
    Left = 148
    Top = 503
  end
  object ppDBPipeline1: TppDBPipeline
    DataSource = DataSource1
    UserName = 'DBPipeline1'
    Left = 146
    Top = 444
  end
  object ppReport1: TppReport
    AutoStop = False
    DataPipeline = ppDBPipeline1
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Microsoft Print to PDF'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 42000
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    Units = utMillimeters
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Printer'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    LanguageID = 'Default'
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    ShowCancelDialog = False
    ShowPrintDialog = False
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    Left = 216
    Top = 443
    Version = '15.03'
    mmColumnWidth = 197300
    DataPipelineName = 'ppDBPipeline1'
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 13229
      mmPrintPosition = 0
    end
    object ppDetailBand1: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 13229
      mmPrintPosition = 0
    end
    object ppFooterBand1: TppFooterBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 13229
      mmPrintPosition = 0
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object ppDesigner1: TppDesigner
    Caption = 'ReportBuilder'
    DataSettings.SessionType = 'BDESession'
    DataSettings.AllowEditSQL = False
    DataSettings.DatabaseType = dtParadox
    DataSettings.GuidCollationType = gcString
    DataSettings.IsCaseSensitive = True
    DataSettings.SQLType = sqBDELocal
    Position = poScreenCenter
    Report = ppReport1
    IniStorageType = 'IniFile'
    IniStorageName = '($WINSYS)\RBuilder.ini'
    WindowHeight = 400
    WindowLeft = 100
    WindowTop = 50
    WindowWidth = 600
    Left = 292
    Top = 442
  end
  object ClientDataSet2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 47
    Top = 495
  end
  object cds_opm_chief: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 379
    Top = 309
  end
  object ds_opm_chief: TDataSource
    DataSet = cds_opm_chief
    Left = 388
    Top = 320
  end
  object DataSource3: TDataSource
    DataSet = ClientDataSet3
    Left = 238
    Top = 506
  end
  object ClientDataSet3: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 219
    Top = 498
  end
  object ClientDataSet4: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 310
    Top = 501
  end
  object cds_procedure: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = socket_conn
    Left = 384
    Top = 442
  end
  object cds_datatimeserver: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_procedure'
    RemoteServer = socket_conn
    Left = 475
    Top = 443
  end
  object DataSetProvider1: TDataSetProvider
    Left = 401
    Top = 501
  end
  object cds_phm_drug: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 540
    Top = 252
  end
  object cd_phm_drug: TDataSource
    DataSet = cds_phm_drug
    Left = 550
    Top = 263
  end
  object cds_hosital: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 461
    Top = 309
  end
  object ds_hosital: TDataSource
    DataSet = cds_hosital
    Left = 470
    Top = 320
  end
  object sob_balance: TSimpleObjectBroker
    Left = 327
    Top = 12
  end
  object cds_def_reg: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 541
    Top = 312
  end
  object ds_def_reg: TDataSource
    DataSet = cds_def_reg
    Left = 550
    Top = 323
  end
  object cds_insurance: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 29
    Top = 375
  end
  object ds_insurance: TDataSource
    DataSet = cds_insurance
    Left = 37
    Top = 386
  end
  object cds_def_pay: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 118
    Top = 377
  end
  object ds_def_pay: TDataSource
    DataSet = cds_def_pay
    Left = 127
    Top = 388
  end
  object cds_type: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 489
    Top = 121
  end
  object ds_type: TDataSource
    DataSet = cds_type
    Left = 496
    Top = 136
  end
  object cds_sts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 566
    Top = 121
  end
  object ds_sts: TDataSource
    DataSet = cds_sts
    Left = 597
    Top = 144
  end
  object cds_pro: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = socket_conn
    Left = 473
    Top = 12
  end
  object cds_specify_sts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 212
    Top = 380
  end
  object ds_specify_sts: TDataSource
    DataSet = cds_specify_sts
    Left = 222
    Top = 391
  end
  object cds_assign_sts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 308
    Top = 380
  end
  object ds_assign_sts: TDataSource
    DataSet = cds_assign_sts
    Left = 318
    Top = 391
  end
  object cds_BCCHARTOFACCOUNT: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 592
    Top = 414
  end
  object ds_BCCHARTOFACCOUNT: TDataSource
    DataSet = cds_BCCHARTOFACCOUNT
    Left = 602
    Top = 423
  end
  object cds_temp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 651
    Top = 194
  end
  object cds_insure: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = socket_conn
    Left = 541
    Top = 539
  end
  object ds_insure: TDataSource
    DataSet = cds_insure
    Left = 613
    Top = 540
  end
end
