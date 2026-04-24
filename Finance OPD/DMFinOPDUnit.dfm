object dm_finopd: Tdm_finopd
  OldCreateOrder = False
  Height = 219
  Width = 454
  object cds_report_d: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <>
    IndexFieldNames = 'fn_doc_no'
    MasterFields = 'fn_doc_no'
    MasterSource = ds_report
    PacketRecords = 0
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    StoreDefs = True
    Left = 26
    Top = 107
  end
  object pl_report_d: TppDBPipeline
    DataSource = ds_report_d
    UserName = 'pl_report_d'
    Left = 174
    Top = 107
    MasterDataPipelineName = 'ppl_report'
  end
  object rp_report: TppReport
    AutoStop = False
    DataPipeline = ppl_report
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297127
    PrinterSetup.mmPaperWidth = 210079
    PrinterSetup.PaperSize = 9
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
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
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    Left = 255
    Top = 5
    Version = '15.03'
    mmColumnWidth = 0
    DataPipelineName = 'ppl_report'
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 37835
      mmPrintPosition = 0
      object ppLabel1: TppLabel
        UserName = 'Label1'
        Border.Weight = 1.000000000000000000
        Caption = #3648#3621#3586#3607#3637#3656
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 3175
        mmTop = 17727
        mmWidth = 6985
        BandType = 0
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'ar'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6731
        mmLeft = 95250
        mmTop = 17727
        mmWidth = 2540
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label2'
        Border.Weight = 1.000000000000000000
        Caption = #3623#3633#3609#3607#3637#3656#3629#3629#3585#3651#3610#3618#3634
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 3175
        mmTop = 24077
        mmWidth = 18909
        BandType = 0
      end
      object ppDBText3: TppDBText
        UserName = 'DBText3'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'op_vt_date'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6731
        mmLeft = 23019
        mmTop = 24077
        mmWidth = 14478
        BandType = 0
      end
      object ppDBText4: TppDBText
        UserName = 'DBText4'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'op_vt_time'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6731
        mmLeft = 43656
        mmTop = 23813
        mmWidth = 14732
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        Border.Weight = 1.000000000000000000
        Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 95250
        mmTop = 24077
        mmWidth = 13758
        BandType = 0
      end
      object ppDBText5: TppDBText
        UserName = 'DBText5'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'op_asgn_no'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6731
        mmLeft = 110331
        mmTop = 24077
        mmWidth = 15875
        BandType = 0
      end
      object ppDBText6: TppDBText
        UserName = 'DBText6'
        Border.Weight = 1.000000000000000000
        DataField = 'op_vt_no'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6615
        mmLeft = 135202
        mmTop = 24077
        mmWidth = 17198
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Border.Weight = 1.000000000000000000
        Caption = 'VN'
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 129382
        mmTop = 24077
        mmWidth = 4657
        BandType = 0
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        Border.Weight = 1.000000000000000000
        Caption = #3585#3634#3619#3651#3594#3657#3626#3636#3607#3608#3636#3660
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 95250
        mmTop = 30427
        mmWidth = 14817
        BandType = 0
      end
      object ppDBText7: TppDBText
        UserName = 'DBText7'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'fn_pay_des'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6731
        mmLeft = 110861
        mmTop = 30427
        mmWidth = 15113
        BandType = 0
      end
      object ppDBText8: TppDBText
        UserName = 'DBText8'
        Border.Weight = 1.000000000000000000
        DataField = 'pb_cmp_des'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 18
        Font.Style = [fsBold]
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 8731
        mmLeft = 529
        mmTop = 1323
        mmWidth = 202671
        BandType = 0
      end
      object ppDBText9: TppDBText
        UserName = 'DBText9'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'pt_name'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6879
        mmLeft = 9525
        mmTop = 30427
        mmWidth = 43127
        BandType = 0
      end
      object ppDBText10: TppDBText
        UserName = 'DBText10'
        Border.Weight = 1.000000000000000000
        DataField = 'pb_cmp_addr'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6879
        mmLeft = 529
        mmTop = 9260
        mmWidth = 202671
        BandType = 0
      end
      object ppDBText11: TppDBText
        UserName = 'dbt_fn_doc_no1'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'fn_doc_no'
        DataPipeline = ppl_report
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppl_report'
        mmHeight = 6615
        mmLeft = 10583
        mmTop = 17727
        mmWidth = 14023
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 5027
      mmPrintPosition = 0
      object ppSubReport1: TppSubReport
        UserName = 'SubReport1'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        TraverseAllData = False
        mmHeight = 5027
        mmLeft = 0
        mmTop = 0
        mmWidth = 197379
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmMinHeight = 0
        object ppChildReport1: TppChildReport
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'A4'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.SaveDeviceSettings = False
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 297127
          PrinterSetup.mmPaperWidth = 210079
          PrinterSetup.PaperSize = 9
          Version = '15.03'
          mmColumnWidth = 0
          object ppDesignLayers1: TppDesignLayers
            object ppDesignLayer1: TppDesignLayer
              UserName = 'Foreground'
              LayerType = ltBanded
              Index = 0
            end
          end
        end
      end
    end
    object ppFooterBand1: TppFooterBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 28310
      mmPrintPosition = 0
      object ppLabel9: TppLabel
        UserName = 'Label9'
        Border.Weight = 1.000000000000000000
        Caption = #3618#3629#3604#3619#3623#3617' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 79904
        mmTop = 1323
        mmWidth = 12700
        BandType = 8
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        Border.Weight = 1.000000000000000000
        Caption = '( '#3648#3592#3657#3634#3627#3609#3657#3634#3607#3637#3656#3619#3633#3610#3648#3591#3636#3609' )'
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6879
        mmLeft = 20108
        mmTop = 16669
        mmWidth = 24871
        BandType = 8
      end
      object ppLine3: TppLine
        UserName = 'Line3'
        Border.Weight = 1.000000000000000000
        Weight = 0.750000000000000000
        mmHeight = 1058
        mmLeft = 4233
        mmTop = 15346
        mmWidth = 57679
        BandType = 8
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        Border.Weight = 1.000000000000000000
        Caption = '( '#3648#3592#3657#3634#3627#3609#3657#3634#3607#3637#3656#3619#3633#3610#3648#3591#3636#3609' )'
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6879
        mmLeft = 134144
        mmTop = 16669
        mmWidth = 24871
        BandType = 8
      end
      object ppLine4: TppLine
        UserName = 'Line4'
        Border.Weight = 1.000000000000000000
        Weight = 0.750000000000000000
        mmHeight = 1058
        mmLeft = 118004
        mmTop = 15346
        mmWidth = 57679
        BandType = 8
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        OnGetText = ppLabel7GetText
        Border.Weight = 1.000000000000000000
        Caption = 'Label7'
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 94456
        mmTop = 1323
        mmWidth = 8996
        BandType = 8
      end
      object ppDBText12: TppDBText
        UserName = 'DBText12'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'fn_pay_amt'
        DataPipeline = pl_report_d
        DisplayFormat = '#,##0.00'
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'pl_report_d'
        mmHeight = 6615
        mmLeft = 144727
        mmTop = 5821
        mmWidth = 15610
        BandType = 8
      end
      object ppDBText17: TppDBText
        UserName = 'DBText17'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'fn_desthi'
        DataPipeline = pl_report_d
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'pl_report_d'
        mmHeight = 6615
        mmLeft = 33073
        mmTop = 5821
        mmWidth = 12171
        BandType = 8
      end
      object ppDBText18: TppDBText
        UserName = 'DBText18'
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'fn_cd_des'
        DataPipeline = pl_report_d
        Font.Charset = THAI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Angsana New'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'pl_report_d'
        mmHeight = 6615
        mmLeft = 16933
        mmTop = 5821
        mmWidth = 13494
        BandType = 8
      end
    end
    object ppPageStyle1: TppPageStyle
      Background.Brush.Style = bsClear
      EndPage = 0
      SinglePage = 0
      StartPage = 0
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppDesignLayers2: TppDesignLayers
      object ppDesignLayer3: TppDesignLayer
        UserName = 'PageLayer1'
        LayerType = ltPage
        Index = 0
      end
      object ppDesignLayer2: TppDesignLayer
        UserName = 'Foreground1'
        LayerType = ltBanded
        Index = 1
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object al_finopd: TActionList
    Left = 356
    Top = 7
    object at_opddocprint: TAction
      Caption = 'at_opddocprint'
    end
  end
  object ds_report_d: TDataSource
    DataSet = cds_report_d
    Left = 93
    Top = 105
  end
  object cds_report_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 25
    Top = 56
  end
  object ds_report_h: TDataSource
    DataSet = cds_report_h
    Left = 94
    Top = 57
  end
  object pl_report_h: TppDBPipeline
    DataSource = ds_report_h
    UserName = 'pl_report_d1'
    Left = 173
    Top = 55
  end
  object cds_report: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'fn_doc_no'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 26
    Top = 4
  end
  object ds_report: TDataSource
    DataSet = cds_report
    Left = 95
    Top = 5
  end
  object ppl_report: TppDBPipeline
    DataSource = ds_report
    UserName = 'l_report'
    Left = 175
    Top = 6
  end
end
