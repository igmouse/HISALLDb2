object AuthenticateFrm: TAuthenticateFrm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #3619#3632#3610#3610#3605#3619#3623#3592#3626#3629#3610#3626#3636#3607#3608#3636' '#3626#3635#3609#3633#3585#3591#3634#3609#3627#3621#3633#3585#3611#3619#3632#3585#3633#3609#3626#3640#3586#3616#3634#3614#3649#3627#3656#3591#3594#3634#3605#3636
  ClientHeight = 534
  ClientWidth = 944
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object sPanel2: TPanel
    Left = 0
    Top = 0
    Width = 944
    Height = 41
    Align = alTop
    BevelOuter = bvLowered
    Caption = 'sPanel2'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 2
    object Label1: TLabel
      Left = 266
      Top = 12
      Width = 125
      Height = 19
      Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609
      Transparent = True
    end
    object Label2: TLabel
      Left = 405
      Top = 50
      Width = 44
      Height = 19
      Caption = 'Token'
      Transparent = True
      Visible = False
    end
    object Label20: TLabel
      Left = 146
      Top = 50
      Width = 26
      Height = 19
      Caption = 'PID'
      Transparent = True
      Visible = False
    end
    object BtSearch: TButton
      Left = 527
      Top = 10
      Width = 146
      Height = 25
      Caption = #3605#3619#3623#3592#3626#3629#3610#3626#3636#3607#3608#3636
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Visible = False
      OnClick = BtSearchClick
    end
    object BtClear: TButton
      Left = 679
      Top = 10
      Width = 108
      Height = 25
      Caption = #3648#3588#3621#3637#3618#3586#3657#3629#3617#3641#3621
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = BtClearClick
    end
    object TxtPid: TEdit
      Left = 205
      Top = 50
      Width = 194
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Visible = False
    end
    object TxtSearchCID: TMaskEdit
      Left = 411
      Top = 9
      Width = 214
      Height = 27
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      OnKeyPress = TxtSearchCIDKeyPress
    end
    object TxtToken: TEdit
      Left = 462
      Top = 50
      Width = 194
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Visible = False
    end
    object Button3: TButton
      Left = 633
      Top = 10
      Width = 108
      Height = 25
      Caption = #3614#3636#3617#3614#3660#3619#3634#3618#3585#3634#3619
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = Button3Click
    end
  end
  object sStatusBar1: TStatusBar
    Left = 0
    Top = 515
    Width = 944
    Height = 19
    Panels = <
      item
        Width = 200
      end
      item
        Width = 150
      end
      item
        Width = 150
      end
      item
        Width = 100
      end
      item
        Width = 50
      end
      item
        Width = 50
      end>
  end
  object GroupBox1: TPanel
    Left = 0
    Top = 41
    Width = 944
    Height = 119
    Align = alTop
    BevelOuter = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label3: TLabel
      Left = 44
      Top = 25
      Width = 22
      Height = 16
      Caption = 'CID'
      Transparent = True
    end
    object Label5: TLabel
      Left = 259
      Top = 25
      Width = 74
      Height = 16
      Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
      Transparent = True
    end
    object Label7: TLabel
      Left = 43
      Top = 55
      Width = 23
      Height = 16
      Caption = #3648#3614#3624
      Transparent = True
    end
    object Label8: TLabel
      Left = 148
      Top = 55
      Width = 38
      Height = 16
      Caption = #3623#3633#3609#3648#3585#3636#3604
      Transparent = True
    end
    object Label9: TLabel
      Left = 390
      Top = 55
      Width = 48
      Height = 16
      Caption = #3648#3594#3639#3657#3629#3594#3634#3605#3636
      Transparent = True
    end
    object Label10: TLabel
      Left = 39
      Top = 85
      Width = 27
      Height = 16
      Caption = #3627#3617#3641#3656#3607#3637#3656
      Transparent = True
    end
    object Label11: TLabel
      Left = 148
      Top = 85
      Width = 33
      Height = 16
      Caption = #3605#3635#3610#3621
      Transparent = True
    end
    object Label12: TLabel
      Left = 390
      Top = 85
      Width = 36
      Height = 16
      Caption = #3629#3635#3648#3616#3629
      Transparent = True
    end
    object Label13: TLabel
      Left = 632
      Top = 85
      Width = 40
      Height = 16
      Caption = #3592#3633#3591#3627#3623#3633#3604
      Transparent = True
    end
    object TxtTitle: TEdit
      Left = 339
      Top = 22
      Width = 65
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 0
    end
    object TxtFirstname: TEdit
      Left = 410
      Top = 22
      Width = 250
      Height = 24
      ReadOnly = True
      TabOrder = 1
    end
    object TxtLastname: TEdit
      Left = 666
      Top = 22
      Width = 250
      Height = 24
      ReadOnly = True
      TabOrder = 2
    end
    object TxtSex: TEdit
      Left = 72
      Top = 52
      Width = 65
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 3
    end
    object TxtBirthdate: TEdit
      Left = 192
      Top = 52
      Width = 192
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 4
    end
    object TxtNation: TEdit
      Left = 446
      Top = 52
      Width = 141
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 5
    end
    object TxtMoo: TEdit
      Left = 72
      Top = 82
      Width = 65
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 6
    end
    object TxtAmphur: TEdit
      Left = 446
      Top = 82
      Width = 180
      Height = 24
      ReadOnly = True
      TabOrder = 7
    end
    object TxtProvince: TEdit
      Left = 678
      Top = 82
      Width = 238
      Height = 24
      ReadOnly = True
      TabOrder = 8
    end
    object TxtTumbon: TEdit
      Left = 192
      Top = 82
      Width = 192
      Height = 24
      ReadOnly = True
      TabOrder = 9
    end
    object TxtCID: TEdit
      Left = 72
      Top = 22
      Width = 163
      Height = 24
      ReadOnly = True
      TabOrder = 10
    end
  end
  object GroupBox2: TPanel
    Left = 0
    Top = 160
    Width = 944
    Height = 355
    Align = alClient
    BevelOuter = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label14: TLabel
      Left = 76
      Top = 63
      Width = 132
      Height = 16
      Caption = #3619#3627#3633#3626#3610#3633#3605#3619#3611#3619#3632#3585#3633#3609#3626#3640#3586#3616#3634#3614
      Transparent = True
    end
    object Label15: TLabel
      Left = 76
      Top = 30
      Width = 77
      Height = 16
      Caption = #3623#3633#3609#3648#3619#3636#3656#3617#3651#3594#3657#3626#3636#3607#3608#3636
      Transparent = True
    end
    object Label16: TLabel
      Left = 76
      Top = 123
      Width = 144
      Height = 16
      Caption = #3626#3636#3607#3608#3636#3627#3621#3633#3585#3651#3609#3585#3634#3619#3619#3633#3610#3610#3619#3636#3585#3634#3619
      Transparent = True
    end
    object Label18: TLabel
      Left = 76
      Top = 153
      Width = 95
      Height = 16
      Caption = #3611#3619#3632#3648#3616#3607#3626#3636#3607#3608#3636#3618#3656#3629#3618
      Transparent = True
    end
    object Label17: TLabel
      Left = 76
      Top = 183
      Width = 130
      Height = 16
      Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3607#3637#3656#3619#3633#3610#3626#3656#3591#3605#3656#3629
      Transparent = True
    end
    object Label19: TLabel
      Left = 76
      Top = 213
      Width = 117
      Height = 16
      Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3600#3617#3616#3641#3617#3636
      Transparent = True
    end
    object Label21: TLabel
      Left = 367
      Top = 30
      Width = 68
      Height = 16
      Caption = #3623#3633#3609#3627#3617#3604#3626#3636#3607#3608#3636
      Transparent = True
    end
    object Label4: TLabel
      Left = 76
      Top = 93
      Width = 110
      Height = 16
      Caption = #3592#3633#3591#3627#3623#3633#3604#3607#3637#3656#3621#3591#3607#3632#3648#3610#3637#3618#3609
      Transparent = True
    end
    object Label6: TLabel
      Left = 367
      Top = 63
      Width = 220
      Height = 16
      Caption = #3619#3627#3633#3626#3648#3588#3619#3639#3629#3586#3656#3634#3618#3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3607#3637#3656#3621#3591#3607#3632#3648#3610#3637#3618#3609
      Transparent = True
    end
    object Label23: TLabel
      Left = 76
      Top = 243
      Width = 110
      Height = 16
      Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
      Transparent = True
    end
    object Label24: TLabel
      Left = 182
      Top = 273
      Width = 38
      Height = 16
      Caption = 'model'
      Transparent = True
    end
    object Label25: TLabel
      Left = 276
      Top = 273
      Width = 221
      Height = 16
      Caption = #3592#3635#3609#3623#3609#3588#3619#3633#3657#3591#3607#3637#3656#3648#3611#3621#3637#3656#3618#3609#3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
      Transparent = True
    end
    object TxtCardid: TEdit
      Left = 226
      Top = 60
      Width = 135
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 0
    end
    object Txtstartdate: TEdit
      Left = 159
      Top = 27
      Width = 181
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 1
    end
    object Txtmaininsclcode: TEdit
      Left = 226
      Top = 120
      Width = 114
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 2
    end
    object Txtmaininsclname: TEdit
      Left = 346
      Top = 120
      Width = 415
      Height = 24
      ReadOnly = True
      TabOrder = 3
    end
    object Txtsubinscl: TEdit
      Left = 226
      Top = 150
      Width = 114
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 4
    end
    object Txtsubinsclname: TEdit
      Left = 346
      Top = 150
      Width = 415
      Height = 24
      ReadOnly = True
      TabOrder = 5
    end
    object TxtHMain: TEdit
      Left = 226
      Top = 180
      Width = 114
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 6
    end
    object TxtHName: TEdit
      Left = 346
      Top = 180
      Width = 415
      Height = 24
      ReadOnly = True
      TabOrder = 7
    end
    object TxtHSub: TEdit
      Left = 226
      Top = 210
      Width = 114
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 8
    end
    object TxtHSubname: TEdit
      Left = 346
      Top = 210
      Width = 415
      Height = 24
      ReadOnly = True
      TabOrder = 9
    end
    object TxtExpdate: TEdit
      Left = 441
      Top = 27
      Width = 180
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 10
    end
    object TxtPurchaseprovince: TEdit
      Left = 226
      Top = 90
      Width = 114
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 11
    end
    object TxtPurchaseprovince_name: TEdit
      Left = 346
      Top = 90
      Width = 415
      Height = 24
      ReadOnly = True
      TabOrder = 12
    end
    object TxtMastercup_id: TEdit
      Left = 593
      Top = 60
      Width = 168
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 13
    end
    object TxtHmain_op: TEdit
      Left = 226
      Top = 240
      Width = 114
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 14
    end
    object TxtHmain_op_name: TEdit
      Left = 346
      Top = 240
      Width = 415
      Height = 24
      ReadOnly = True
      TabOrder = 15
    end
    object TxtPaid_model: TEdit
      Left = 226
      Top = 270
      Width = 33
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 16
    end
    object TxtCount_select: TEdit
      Left = 503
      Top = 270
      Width = 33
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 17
    end
    object TxtSTATUS: TEdit
      Left = 5
      Top = 269
      Width = 28
      Height = 24
      Alignment = taCenter
      ReadOnly = True
      TabOrder = 18
      Visible = False
    end
  end
  object HTTPRIO1: THTTPRIO
    OnBeforeExecute = HTTPRIO1BeforeExecute
    WSDLLocation = ' http://ucws.nhso.go.th:80/ucwstokenp1/UCWSTokenP1?wsdl'
    Service = 'UCWSTokenP1'
    Port = 'UCWSTokenP1Port'
    HTTPWebNode.UseUTF8InHeader = True
    HTTPWebNode.InvokeOptions = [soIgnoreInvalidCerts, soAutoCheckAccessPointViaUDDI]
    HTTPWebNode.WebNodeOptions = []
    Converter.Options = [soSendMultiRefObj, soTryAllSchema, soRootRefNodesToBody, soCacheMimeResponse, soUTF8EncodeXML]
    Left = 863
    Top = 34
  end
  object ppReport1: TppReport
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4 (210 x 297 '#3617#3617'.)'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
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
    Left = 512
    Top = 72
    Version = '15.03'
    mmColumnWidth = 0
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 166952
      mmPrintPosition = 0
      object ppShape2: TppShape
        UserName = 'Shape2'
        mmHeight = 34131
        mmLeft = 4498
        mmTop = 28311
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppShape1: TppShape
        UserName = 'Shape1'
        mmHeight = 83079
        mmLeft = 4498
        mmTop = 68792
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel1: TppLabel
        UserName = 'Label1'
        Caption = #3648#3621#3586#3611#3619#3632#3592#3635#3605#3633#3623#3611#3619#3632#3594#3634#3594#3609' 13 '#3627#3621#3633#3585':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 65089
        mmTop = 31751
        mmWidth = 55298
        BandType = 0
        LayerName = Foreground
      end
      object ppIDno: TppLabel
        UserName = 'IDno'
        Caption = 'IDno'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 121445
        mmTop = 31751
        mmWidth = 9261
        BandType = 0
        LayerName = Foreground
      end
      object ppName: TppLabel
        UserName = 'Name'
        Caption = #3594#3639#3656#3629' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 7144
        mmTop = 41276
        mmWidth = 6615
        BandType = 0
        LayerName = Foreground
      end
      object ppSex: TppLabel
        UserName = 'Name1'
        Caption = #3648#3614#3624' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 83872
        mmTop = 41276
        mmWidth = 8202
        BandType = 0
        LayerName = Foreground
      end
      object ppBirth: TppLabel
        UserName = 'Name2'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 7144
        mmTop = 48949
        mmWidth = 7673
        BandType = 0
        LayerName = Foreground
      end
      object ppSts: TppLabel
        UserName = 'Sts'
        Caption = #3626#3606#3634#3609#3632' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 83872
        mmTop = 48949
        mmWidth = 12965
        BandType = 0
        LayerName = Foreground
      end
      object ppPrtNow: TppLabel
        UserName = 'PrtNow'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 7144
        mmTop = 56886
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel2: TppLabel
        UserName = 'PrtNow1'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 9868950
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 4498
        mmTop = 63236
        mmWidth = 18521
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel12: TppLabel
        UserName = 'Label12'
        Caption = #3592#3635#3609#3623#3609#3588#3619#3633#3657#3591#3607#3637#3656#3648#3611#3621#3637#3656#3618#3609#3627#3609#3656#3629#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 15080
        mmTop = 138378
        mmWidth = 65088
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel13: TppLabel
        UserName = 'Label101'
        Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 48683
        mmTop = 145258
        mmWidth = 31485
        BandType = 0
        LayerName = Foreground
      end
      object pp1: TppLabel
        UserName = 'Label3'
        Caption = #3594#3639#3656#3629' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 72232
        mmWidth = 5292
        BandType = 0
        LayerName = Foreground
      end
      object pp2: TppLabel
        UserName = 'Label2'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 79905
        mmWidth = 6350
        BandType = 0
        LayerName = Foreground
      end
      object pp3: TppLabel
        UserName = 'Label5'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 87314
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object pp4: TppLabel
        UserName = 'Label13'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 94193
        mmWidth = 14817
        BandType = 0
        LayerName = Foreground
      end
      object pp5: TppLabel
        UserName = 'Label14'
        Caption = #3594#3639#3656#3629' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 102659
        mmWidth = 5292
        BandType = 0
        LayerName = Foreground
      end
      object pp6: TppLabel
        UserName = 'Label15'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 110332
        mmWidth = 6350
        BandType = 0
        LayerName = Foreground
      end
      object pp7: TppLabel
        UserName = 'Label16'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 117741
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object pp8: TppLabel
        UserName = 'Label102'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 124620
        mmWidth = 14817
        BandType = 0
        LayerName = Foreground
      end
      object pp9: TppLabel
        UserName = 'Label17'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 131499
        mmWidth = 6350
        BandType = 0
        LayerName = Foreground
      end
      object pp10: TppLabel
        UserName = 'Label18'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 138907
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object pp11: TppLabel
        UserName = 'Label19'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 145787
        mmWidth = 14817
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel14: TppLabel
        UserName = 'Label20'
        Caption = #3586#3657#3629#3617#3641#3621#3611#3619#3632#3594#3634#3585#3619' ( '#3626#3611#3626#3594'. )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 9868950
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 4498
        mmTop = 22226
        mmWidth = 44979
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel3: TppLabel
        UserName = 'Name3'
        Caption = #3592#3657#3591#3627#3623#3633#3604#3607#3637#3656#3621#3591#3607#3632#3648#3610#3637#3618#3609#3619#3633#3585#3625#3634
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 37306
        mmTop = 71703
        mmWidth = 42862
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Caption = #3626#3636#3607#3608#3636#3585#3634#3619#3619#3633#3585#3625#3634#3614#3618#3634#3610#3634#3621
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 41539
        mmTop = 79376
        mmWidth = 38629
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel5: TppLabel
        UserName = 'PrtNow2'
        Caption = #3626#3636#3607#3608#3636#3607#3637#3656#3651#3594#3657#3648#3610#3636#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5028
        mmLeft = 58472
        mmTop = 86784
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel6: TppLabel
        UserName = 'Label6'
        Caption = #3619#3627#3633#3626#3610#3633#3605#3619#3611#3619#3632#3585#3633#3609#3626#3640#3586#3616#3634#3614
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 41539
        mmTop = 93664
        mmWidth = 38629
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3651#3594#3657#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 54239
        mmTop = 102130
        mmWidth = 25929
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        Caption = #3623#3633#3609#3627#3617#3604#3626#3636#3607#3608#3636#3618#3656#3629#3618
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 52122
        mmTop = 109803
        mmWidth = 28046
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3600#3617#3616#3641#3617#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 46566
        mmTop = 117212
        mmWidth = 33602
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3607#3637#3656#3619#3633#3610#3585#3634#3619#3626#3656#3591#3605#3656#3629
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 35718
        mmTop = 124091
        mmWidth = 44450
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        Anchors = [atLeft, atRight]
        AutoSize = False
        Caption = 'model'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 64822
        mmTop = 130969
        mmWidth = 15346
        BandType = 0
        LayerName = Foreground
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 40481
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine2: TppLine
        UserName = 'Line2'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 47361
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine3: TppLine
        UserName = 'Line3'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 55562
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine4: TppLine
        UserName = 'Line4'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 78317
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine5: TppLine
        UserName = 'Line5'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 85459
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine6: TppLine
        UserName = 'Line6'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 92868
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine7: TppLine
        UserName = 'Line7'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 100807
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine8: TppLine
        UserName = 'Line8'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 108480
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine9: TppLine
        UserName = 'Line9'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 116153
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine10: TppLine
        UserName = 'Line10'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 123030
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine11: TppLine
        UserName = 'Line101'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 130174
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine12: TppLine
        UserName = 'Line12'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 137055
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine13: TppLine
        UserName = 'Line13'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 144462
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine14: TppLine
        UserName = 'Line11'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 21960
        mmLeft = 82551
        mmTop = 40482
        mmWidth = 9790
        BandType = 0
        LayerName = Foreground
      end
      object ppLine15: TppLine
        UserName = 'Line15'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 83079
        mmLeft = 82551
        mmTop = 68792
        mmWidth = 1852
        BandType = 0
        LayerName = Foreground
      end
      object ppImage1: TppImage
        UserName = 'Image1'
        AlignHorizontal = ahCenter
        AlignVertical = avCenter
        MaintainAspectRatio = False
        Picture.Data = {
          0B54506E674772617068696389504E470D0A1A0A0000000D49484452000000E7
          000000570802000001075BF5940000413449444154789CED7D0540146BF7F726
          B17477996050828860775D1B0351C4EEC2C2404505AED8A8D818A0A8881DA0A8
          80840A082822DDDDCDD67C67667697654903DFEBFFE3BCAFDCDDD99933677ECF
          EF39CF394F0D114110422708B173F51E0B1E019F057E539732B0D23FAE68A5BF
          6CE2FC43B63B7E4EEFC84D435E7B84CDA86356F0FFBC794820FC65B1D983D74F
          9E3574B2C7931B5575D5D9DE51542AB5A0B45049465E75DE004951F1EF5783AF
          BFBA3F5CDF7C81CBEA17CE5E34615AA35E50E11136BDB625BD7086CA1C436971
          A9E8732F35AC4DF36E4531D9AC6F99C9C63DFAC1AFBD160F49BC1A0C1F54E61A
          C2A90891907FFB73FB7AE1CC063A7DBCC3FC376EBEB39D96692AA8DF7AEB9777
          3B5A6176FFA2BB5FE0D78AAA4AC71B6E27573B81DEDEEA3DBE67A7C0AF827A57
          98FB96D6665F8BB4E5B71717CC14C13298E6B8D87DED41750535B88D492FC3E7
          876E08E28BEA0D9FBE72D0FD63C1A3E030AA84ABF76198FF54F3B1AFA3434619
          597C49FFDE4F5BB7A6BE36AB289F8D30FB68F6821302A282C6180F4DCE4D9714
          975494946DA6376CC64A73DF63212308088967EFF47DCBFCF65D84A29BEFBC3A
          3E2331EE42A0E26C7DB05B465CAAB4AABCE86E9CC013CC735E736BE719542F28
          3E1E3C5251AC7B614D325CA02AD12FB7F22B4FAFC5C6A9EF4F3C64216C5DBB21
          C254E1AADA9A1E6ADAB1A9F1F02B9542152251D2BD3EE027077E0E196968D944
          2F9355DF9C8354B270735277503AB9BE758A5ECF4F8B4BEB329AFD846064404F
          20127F180DF4322003012B22FC034FA0660361F34A0B0D568C2AB81BFB2CE2F5
          24B35149B91923ED67D1990C3289C464B30BEE7C86736252BF8DDB3137FF4E8C
          E21C83429F988EEA3DE67BC175D96EB0B9AEBE36A7B47084FDAC61FA83DE44BF
          CFF5898E4C8E1DD0433F36F59B7E373D50E578E3E88185F61DD26BBC7A6C7651
          41C1DD18B4E2DE89ED6567B964ECDCB8F4EFE736384BD224229362C73B5817DD
          8DC5550544068D3519D64C6FC888CD966F8E858C24208D7A1BF16EA91E9BAD9B
          1C71FA497671BED1AAB198F696F085BFC7DF8F511687AA89E45526E07AAB6AAB
          25686270666651AEA6826AF8B7A8417AC67055755D8D384DFC5B46A29ABC8AA4
          98043CCDD7F36FB24A724D7AEA0BEAF58898B1D2EC3E0F0D5C6F54D297F1BBAC
          D3AE876ADB0CE2D55AD07267F7F9E106E68AB3F48BEEC5C9CF06874994A2896F
          9FB376F944EB267A5525FB42F55596D4CBAF8CC7AB19AFDC0C578E6123EC8F67
          9E3B7B9F0A8DFF147B2170DEA1D537779C02E719939A008FAF80EB159300BDCB
          26CCE7E80561B21B9A73F0BF588F3B49FE4E7371C78E1D413805851E6EABC836
          0D794524701A15608C8AAC62A71A8A4B23BABCBA80D73A68E86A99E56D5CC95F
          C5C15CA8C4F93E9F1B18740A85A232C7A8F04E4C5671AEBCA49C86B549D8C9C7
          DA8A6A3A0BCDAFDA1F837A44255355E71A05B8FAF4D5EA058E2126E5ABD5C195
          895743400F382FF0C7FD75F4205E48B91E46229244A842CA5606F97762DB3557
          303E69DB5C8395A3C14428930BCF6FC9884B4CB79890969FA5A9A8A6367F0098
          ABA5A8DA6DA1B9C7069709A623C944B2CA3C23885BF06BC1CBCE39B832D93394
          CD667FCB4CEAABDD1B0E2ACF355C36D1DAD17A33854C529E6B04C153C7CC2512
          9699DC221049572217B0588CD6CCFD6959737A17444A84666D1CD20A115B3737
          7CBAB19AD5408D79505EC743462E36BE79356A01FA37D2A65D73ED2F1EF4F4BF
          737AB5D3DC11FFB4FD48A03CEC6B94999E11B4933C439566F72F6C1640B56FEE
          8A41F7E156EEA193E8ACFACD435E1F7B3F72B305DEF835BA65F8306EC73C1539
          A52B5B8E29412B7C374E7176FFEF57828FDE3B1F1E1FF92D3B79BFCD965EEADD
          20AABABAE5A8D3CD13D7B79F9AB06B81C70657AB832B0AEFC682068559FD0F2F
          D979E1A9D79DDDE7A0398383F268E81B0B7A6EEFF2D87BED088492FB6CB6B467
          2E4686297AFB7ACA0FAD67569D0913C489672E0484F7F65E04CFA0686590E713
          0D35A3C027A6B2B6D262F38C2F1702F18285F6EAD8724768B44FAE3EA0BB64E8
          D9F52E730EAE805804208516ACF05E63B3064D1C985B7C37AE87ED6020F4C5E7
          DE819FDF430029602E8246D13F2280370E339FDF46DB7F84F3171736FA480811
          FD1F3746871B0257317622D85F227684C30D02E757CE07540542207181FA3B9B
          89BF45BACCED4CF93BCD4550CF3012AB7F1D69A890CD96817865FE929E402291
          2544681A8A6A9D6A282E1C73CF85CFA8639411705FC389C8DAB25B54487A95D9
          7D02F69CCA564690B5FD015B093C73DD43FFA1B3AAF1435833D18E1B16A14AAC
          1EF410FFAC6465987F277AF5A99DF7439E275D0D397CFBB4B3DD4E68E1428E3F
          C8C8CF1E696CA13AC71832CF8C82CC8CC2BC59079642CE574BAF7FF0FEC5668F
          7DD1E7FD9F7F7863337A16954C51996B94E31DA934CF488C2A9C7EF3433DBD41
          CB7AA08E8A7AD8A9A73CE49A9B0BC9F59B1F37F7B3C7936BAB262F0AF9F2A1AA
          B676ACC91022845D73F56F6E771F656409F164016A6E96E9BAC978F65CDB509F
          5E90D547B3273C958B9D03984B219321AA7C71D8BBBF8E6E655D755965797649
          9E65DF81605C724E5A4F359DDF6C6E5C6AFCCA533BA60F9EB0D56AD541EF93BB
          E76F00B4AE6F3B09E62A63E12F983B6EA7F5E93507470F185ADF502F2A2C825E
          3BC7C0D9CE6121662EC4B87958A008E96C7165D9C3B0970F435F5ED8E80A46FE
          6673E32FBF817B6829A9EB2D1EF6EDEA3B086DD3AE872B5919DCD8717AB49185
          F21CE3C23B9FC1DC81EB26E5DF896330182C368B67EED9B587A60E1E4726A341
          3D04F8B8B94595A533F62DF9EC110075233927FDB7998BF6525A1966DDFAB8E3
          B2F3F580BB51675E808B50996BCC64D1533C43C545C5C1A07BBBCFCFC6029ACA
          9AEA1EB6E693CCC678DA1FC7F528CED1877868EEA1D510C764DC8CA0098BF2D0
          AD6DA81D6E3F0B02B40E9A8B066803351618A8FC031F2E7E98D31ABA3F2D6F62
          42217D583D65219FF74430EF84463F2DBAD4B6D015A688AD367F04171E7F3F86
          80B03B682EDEEA74C87B2388D986296041C4E9A7F811B579C67426137E811A49
          22927FC4DC90919B2C03E1AE3EB11B24849544499206AAD3AE7D5E8CB0D96D9B
          9B5F5AD87FC56897A53B7AAA741FAA6FD6B6C59AD6031B180D98DBE63CE062B7
          4DB6E3AC86F5376FF1FC56CD6513D8240239AF22FE56EC5A9A900C24A5E2C2F2
          F9550978F32160EE93F05766BA460AD272F0B9AEA1FE45E4DBE983C7E3C5792F
          E429B80B3CB789CF48EAA3D5333E335157A3475A7E667715EDB4822C65190551
          21E18761FEC0690A89B4F8E8A6C5E3E62A48C8E86AF5F40B793ED5623C99486A
          DFDCF8427F3DC5B1F58CCA73E1D301571A456A90E68213A1E304D0859AAB385B
          3FCBEBD3C6737BE33312212FBFFFFE45AC4780E21CC3429F18A867901DA8CC31
          48BA16AA633328F8985F6F8D6E0AB3F5F36E458FDC3627F8D8FD297B6C5D963A
          0CB79F99ED1DA5BDC034F6C2EB6D170F2E1E3F1752239AB048F459FF1EB61678
          8ED41E1982476DB478492251DEA59D8FCCBE235028FC9E4111CB5800A7515BAD
          52AE853EFE10B0D4CD9E0DFCF389C1415D76626B2F551D6559A5CDE7F75DB53F
          0EC59D7B2B8ADFDCBE5A680FBF968DD9B38337DCEE9EC3CDCDF6FA442153F074
          A8557401AD2D8D9E818877D59C7C3F96C566B6682E089E5AE1E6CA494A2F1835
          73FDF425E074736F475348645038CDD16ED2C0510E9EAE85687286E66D98B956
          00F63F7B17392FD9859BAB6D63F6B499B9507485025DA6A8B9E1FFD0191C7455
          25FB35B06B4AAAD3D19F892415093D169B5E509DD4C45C2189D5664DCC854675
          C456ABF553ED206600A34BABCA736F7F5699A33FCA68E8EBE8E0C23BB17D960E
          171715ABA3D72B48C905B8F828CF35F8C76C8C7FE4DB3BBB2F0CEE6B829B0BE8
          1EB9772E363521A72437DB2BB2557343333CC333AFB750155B91197D5DB5654D
          F1C7E325988D7D6BB8E3E47635E3892337972412F92EE30C08712F45F8BC2DB1
          316F4504B90B97B1D94C36C2EA88AD10BE5048949FEEA3FD15F93BB3892EE90C
          E902B713A50BDC4E9416C005D75B50F5BDA03A81C9A6135AEFC5EEB840BB2044
          A2294BF65610EB41E28BAD70812CE8C2536F27EF63E0F665246477CD5F673D72
          C6AFDDF0BF2202E0220FE3F7A4948476CEADD0167690A6ED602DFE4C076D756F
          BF79B0FEDCDE64CFF7926212046ED3FB7F409A800B9FCE844DA1336B9A9E8398
          6958934942F0733DAB2A2AE7DEAF501982CE55831E34874FD9CA30DAC3FFCF0C
          23FE3111740BFCDD645C41360D79C3050339D76CA2D50F497BE02A0CD93C0302
          BD474E57C584693BAE38DFF0BF977DFB93C35517DFA067499EC14422B181415F
          756AE7B388C0AC5B9FDEC6BC9FEFBC36FF4E4C5A5EA6C5C6A9D9DE1F2914218D
          F92621C77DAB6A6A46EF98EBB9F5C448A321C2142ADC4275AE51F2B5D007A12F
          21B38A3CF35C4946C1F9F669F7475793AE84F8BC7BEC72DBFDCBA537543205B7
          07EFFB0AFCFCFEDFBB6723CFBE54969177BA79F2F273EF6F97DF42F46FB872F4
          E0BE032F6F3E422491765C3EEC1BF434F6FC6B9A88E8CF808BA56D9CCFD82071
          6781AB2CABB0E2F836BFD0175B67AD5A3C6E8E94B8A410E0822035F575DD160D
          8E3D1FA0282D0FF8422EA2B3D03CD533F47DFCC779CE6B0AEFC4A460E0E6787F
          A252A8EAF34DDE1FF7D354D2B03AB8FC5D4CF828234B3559A5232B1DD5E71A03
          B8782F174F20EB7D76E8466CCA3700F7EBA5B71432991F5CFD6E7ABC33AB6AAB
          7BDA59869D78ACA3AC0179019DC1A8A8AD7A1CEABFDBD395C166859D78C4EB63
          E2C9FF1E5C3C3552B232FC8C82ABD8383E871082BF7E987560E9E3FDD707EA19
          8ED93E0F300D3E7A9F4422955757EA2E19967AFDFDFBAF9FE63BAF29C0C0B5DC
          342DDBEB230FDC2FE9DF171FDD9C773B9A4CE2E1659CD20AB83129DF5C05C09D
          67F4E2508BE03ECA29C99FB16FC947F7E75A4AEA7826A73CD728F8A8DF7F115C
          5C94AD0CDE1DBDDF5D45B39BED601D450DCFED275565955C7DCEB83FBCFAFD6A
          88B4B8049BC556411FD84B4E4A76C399BD05E585EF8F3F0C8B8F9C7E6069D295
          E0B084C885FF6E78E3764F4C5874D0FA49B117026942227D968E5834C60AC20F
          A8C88ED7DD7CDE3E4CF20CE5C1870B0EAE814E1FCD0503574D59B863CE5A0683
          6E7FF1E083D01799373FF29F0CE0F6B2B30C3DF1A89EDE30DC7ED68AC90BE60C
          9D2A222CD44D455B65AE41F0D107FF4570510378393D1E526033F790C6493578
          DEDE98B4E367F08E70878DF193D03E016C0899F7608DFD03CD1B6284AB118B51
          DA9EC180EB4238A0E136720C23B518B0FE12B8F2E2DD6D8C2EF22C8CCEBEFF36
          CDBDED58A235E6FE6161B298DB2F1DBAF9DA978D20A7D71EA29029E3070C1313
          A50918F63D3BADACAA8CD753234E13EFABD5BBE3A6FF38B8E1336A19E5506EB6
          C6D76469EA186310269B71F9E3FC1A4609A1B1AB089FB34010C0FAE7C005459B
          3DF645257DE9ADD1FDDC3A6732B985CEF41F147C2401597D6A674C6AFC96992B
          660C9928601583C9A033D129474F225EAF3FBB5B4FA3E7ED5D6795657E2058FC
          71702366880929D8185DC0BF02B85FF39FFB271D812F86AA5347745F1F9E7E2D
          2CFBDA468B574422F9C4FBD1089BC58F6F1BE0221C7D9C7926CD1A3D82FECAD1
          0C2613AF27230D2D4EAF3D08F91EC2AD37CDC7B01BE79D60AA71878117396F36
          D52CA7E5DF3212EDC6CFDF326B39E746D86416FEAEC3C56E9B1E4704DC77BC3C
          B49F19B7579140E04C8269D9DBFC2CB8E814ADD9F86340A2FC31FB16835D87DF
          8E040D0781CC42A7CBB029042A9CC244E80283DF2D460B4C06A3D7E221D50DB5
          44EED09484A8F8F72B41505BE1D7D1DBE6C6A5C7837A489CD918941084498849
          54D5D5F45834988DB0892422DC137EB8BBFBC2700373F83870CD848CA21C3873
          A2E968CF6DC774ED86965495C1AF967D4D55E719EB6AF40C3AE68BDB30658F6D
          7842E45B375F3D8DEE1376D94425C7714A97806C9CB1D461DE7A380D03F7D57D
          C74BD0C65A6E9A0AB68D1930FC6EF043DEA3A5DFF80041EE6FF0B9E8DC0166A5
          9DC94D2911656CDA12925F95E81DB30A7E33509D3AB2FBBAF08CEB61D99E1B07
          BF06377F22742CC6DC36C14590DD9EFF5E7876D3A4A7C1D383D721D24AC94B1F
          BC61AA98082DE95A487C46624D5D9D928CBCB6B2269CFA32F2ADCDBF1B94A4E5
          633C023E7E8F01029AF6322091D0F218BD6D4E4CDAB7F31B5C7BA9EA8CDC6EA5
          A3AC15E07A5B92260EB7D0B51B525A557E67F7F936C01522934BAA2BBA296B29
          620356DA0BCC6A1A6ADFB9F9F6D1EAC5031798AB3CD790C562051DF5D3D5EC06
          E89DF6BB72D0FBC49801C36EEE70FF7D0D1A11E92D3F6292EE1E5C099BCDF28A
          5951549DDA4CBFA0B4E8162C364E4BCC498124074F7FD30AB206AD9B4C13A125
          7B8684A3C1D612B051842AD44F476FA481C5BFF7CEE1E0F202585C569EDCEEFB
          FEF9DA29B6ABA7DAF65D3A5C4448D869D1561D254D3DAD9E1002F3980BF19C1E
          0AEE7D1EB861099FDEB9DDC7876F78A26333A8AABE1A3F2E00AEB88858C2E577
          142C97BBF8DCDBE18ACB68E321BC8978AD828BF62D844EA1B304FB1678E92F82
          B0CF854DAF6755E26E019CCD5293DBE2C28AB8FFC92E8FB91BB7B9CD7E344484
          2AD912B853BFE7A4C609802B4A4BF17C6FB2667C5651DED9F5CE332D27C13565
          D5E5903E409EF6D923407DFE002051C4A9273A2A9A902FF55F3EAAACA6E2DD91
          7B5945D9D6AE1B06EA1A40F6412691586C560F5B8BEABA9A1787BDF475F480B9
          D2E292895742C07A3AA3A1DB42F30626BD39B8DA3666D5F535F871DBA39B9E84
          A3E00EE967A682824B4BB81CC40377D71597511D0117E442845535BD580091A6
          60F17FE50E2E61AA3A30B68ED084E4569ADD13D0BEE2C4B6CCC29C9BDB4FC94B
          A15532B7A460C9F12DA25461DFBD974019E45AF61EFBE3B39266584C70B2DD36
          E7F02A5971E91BDB4E8203094F88DE7EF1607C6692A2949CA3CDE699432793B1
          260EDA3D9F770F9D6FBB17951743907FD076DB70430B0AEAB4894515C56B4FEF
          7A1B130E109F5DE70CA7BBDD3D2F2D26E9B5F30C916FD2F08CFD4BEBE87567D7
          38EBA86A1CF43E15F2E583A890C8DD3D1E53F72D81F4E4B6C3393C627914EAEF
          F1F4BA492FC3038BB6347F7041E6C29FC0E45331F90F7E433FAEC09D0804734D
          BB419A0BB8DFFEEF4BD74844274A17B89D285DE076967421DB59D2856C674917
          B29D255DC876967421DB59D2856C67490BC8563794E656C5563614349D10F933
          C2BD9C242DA2AA2E6D204C116FDE699B5190BDE6944344E267483347190EF1DA
          719A44129C80F3378A409A8B7C2B7CF5E2BB73D319A7BF4510128932DFE09CA2
          787701B5E61BA6880889BC38EC8520EC888468CB7E0305BAB5FE5269822C9BCD
          3C113A96D059EE0181BB6DB2784D6CBAACA19EDE60B266BCA4A8E4FB530F08FF
          57272C7D2978E19FE4DA74680BE17B52BEF9D33F29C802A38B8AE23D9A1C2220
          4B8F6E894C8AFDECF1EA1734FFE7A409B291B9F7DEA59E11C04E5654ADB7E218
          6CD50F125FF8BABC2EFB57EE37A39F8BB6CC4081834B8E6EFE94141BF37F18D9
          A81CDFB7A982E3DE762637A44455F141BB6F05FE2F125D7FE176C88C7EFF6ACB
          980A1CC591FDEC11009F53F2D2C76E9B5FD3500B661D5FE9387FF8F4AC929C71
          3BACE32E06928824D3B513320B73178C9AE1B67C2F7CD55D32E4E226B721FDCD
          AC9C564A894B5CDA7464EFB523E79EDC28B8F399CD46A6ED5FF2E15B546FF5EE
          41C77C4F3DB872D0FB54E1DD98BA86FA219BA6E714E7B210C47AD4ACA3CB7793
          88648DF9C68716EF5C3476366ECFB64B870222DF7D3AF382C9620EDAF84F5E51
          1E1B612D9BB8E0C0A26D641209107B14FE6AC5717B844864B3D92756EF9F377C
          1AB1D9E6101D41F6A6B4A82A8E4B7C67221BE31150545ED27FC5A873EB5DA65B
          4C482FC81EB5CD6AAFF5C66916E37BDB0DF97E25588A26412012A353E226EC5A
          E0B6CC71C1A8E9BD170FBDB8C56D483F33AB832B24C550641DAFB901B285773E
          8FD9318FC164DDD9734E515A8148404EFA5D3EE87D32DB3BD278F5D8D943263B
          DA6C29ABA9E8B77CD4E2D1B30FD96D579B37E0F0E21D8BC65A35221BF536E2C4
          53DD65C3168F9DB37BFE86EABADA3E4B86EDB1D9B47CA2F5C5E7DEBBAFBABC74
          BE6DD85D2F3D3FDB62E33F0EF337ACFE6791400BD13EB24B4C6E4A71902560C8
          BA7412B2E067AFFAFB1CF23AF9FD6A30B61A8990909954515365A6673470CDC4
          99961377CC5B8777D2DBB96DC92CCA79EDEA03885FDC8C223BFBE00A69145937
          C76B47CE3EB95E7827C67CFD94994326D95BA1E3A1F0CC27FD2E61C87E8A4C8C
          35ED6D48C56633CE3CB0ACA2B6F2A5F32D8DF926CE4D917D15191474EC7E6C6A
          BC99AE311A0512892B4F6CCB2B2DF4DB7F250EDD108668D0AD0F016B2446D8CF
          549151F672384322FE12B22F3B89B39149719F3DFCC114AD05A6CA324A57B71C
          D3505093A089A13391106491DBA637D121995E1FF1C138571FF70B4FBC526E84
          B5882CEE0D52F333876E9EA92025A7A5A47277CFA5738FAF3B791F2FBEFB85FF
          BED62EEBF2CA0A5EB9DCD6986F7A78F17601643F9D7DCE3FB57DDDD93DA97919
          4F0E5CC366B620E81683C5F99BD0D927B110867BFF6791FDC4890DD80C06F3FA
          EB7B6F3EBF7F1D1DD24355C777EF25251979DF90A76BDC1DB2BDA320D405E35C
          7CDC8FDD3B5F7837AE0DCE7A3CBD71E0C67127DB6D3D54B587E80F72073FEB75
          B2E85E939D6678C8AA0B72F6E0ABC8600164D79FDD93929BF1C4E91A3077CEA1
          9539257943FA0D1A636C19F2E5637975D57F11593CEAE222CB19BEC417D7CFD8
          BF242E2D21CBFB2383C5D2983F20F4E4A31E2ADA70C9AEABAE4F225EC778F8F3
          90B53AB8524A4C9C1F59D3B513574FB6B59B3017BF0BEE67F93778E3211B8072
          B609B2DB2F1DF28F7C1779F6850067D372331E1DB8DA67D988A9E6E39CED7682
          97C06737955555783B9CFDCF214BC038FB312936D62360F0C67F1084F4FE841F
          914802CB3C03EE6CBD78300F5DB34A549D6BB4DD6ACDC6194B21C09EBE6F899A
          BCB2FBDA83BA7643316407CE469195B88CC606D0825D2BBC136BBA66E2CAC90B
          974C9C8FC78BAE3E678FFB5DCAE7EE4CC58F2CCA596BD3FD0B362F43B7A843E1
          58757267C4F7E8C8332FF8C102CE26E7A63F3EE009C5707BD7F9A1FD07E2539F
          569FDAF19F46F64362CCFBE30FDEC5842F39B6C565C9AE85A3677ECD4CB4765D
          ABA3A4F5E8C0153069D0FA494A328AD7EC4F447C8F5AF4EFC6D7FFDEE9ABDDCB
          6CEDA4490347EF9CB76EC4B6D94C162BE4D8FD85FFAE0FFEF221CBFBD39EAB47
          AE05F83C3D74B3BF8E6E4C4AFCAC03CB77CE5DB304DB868F0FD9B5796585012E
          B71C2EBB3C8D78E5B3DBA38F66CF0F0931730EADDABF68CBA231B3F94F46BD41
          5EC6E3FD9EA3B6CD29A92A7559BA5B4FA3BB928C82FDF97DA55595FF4564E1F6
          E00D1E87FB03FBA09645A77C59E8BA31BFAC904A26EFB1DEB462D20222D64173
          2FE8F1EAD30E50FBE42465A0264E1F3C1E1AB7E49CF4313BE7D6D4D52E9F649D
          5D98FFF4E36B4529B9F7271E416C0B7A5F46BE85AA5A5D5F2B264CBBB0F1DFD1
          C64304824E6BE77579E5E00D6E9108A46711AF56B9EF6AA0372848CA5DDD76DC
          A4A7BEC0C93C3FDBC0649CB87FFEC4FD2B3A2AEAEFDC7C379E752CADAEF0DEF9
          1FF4B308C237C5B071D751EE0452DE67EE2AE5A65397B94B94F1F9CEF8F6358D
          9773A6F670BE22BC1D0439B7E65AC09D8ADCCEEC65EE395C13F872FF76667AFD
          08B2E83D44A99280148D228D3F75655DBE4FDC86368C6BCD1BFC7901D701CD14
          8349871859555689BFE4F884B38119E70BF6A7E31D46BFC4D915667E342149DE
          D79321E8CEA36DDEEEBF82ECBBB8F02DE70F64166419F4E8B762920D85489A6A
          314E0035C02522219A0B29FAAFAFB6AE84A858076FF173C8A295606CCF6D7D95
          C6736A2BC2F6FDB22DB322B2BD9EB09F4496373DF88758D3B6C2E02F11DB2E38
          B1B179CC4214EABB63BEFC3116C0B2FAF4CE7BC1CF889C3511E8AD039C6F1962
          FB8377447E0659A83BDD64CDA6F5398C391B3449FA52F0DC3FF908E6CD488D0B
          945A80E027912DAFAE9CB66FB130551832A501BD0C7EF4F296047DEC8C829CC5
          6E1BA5C4247DF75E2091284DA60822486D431D019D71CF1CE7301FB2AF9B3BDC
          471A0CC6D3E28EC80F23FB3CD1954A165D63FE908C766073162A9C08190D1F6C
          8DAF4113713D6AB1B488FA3F7D9C120B5FBFCFF214789E9F43F69AFFDD03DEC7
          2B6BAA7B6BF4583B6511DC728AF9187111DA8FEA11905EB6164B272D78F12170
          B7F5A69186E62DB6603925F903568F67B259BCAD603A283FCED964175BE3EBB2
          A21A78F564B199EEE193B0AD5B918D96AF207C39153A5E4E4C7BBEA1475CDED3
          57C9C7046688B6812C82F39F40E05F62C0F98980A4E5674EDABD90DBE0135FBB
          DE569553E66C9A891F13C0856F251281B7632642E0EE7D87FE83C4CFCE6D33A4
          188147EE62EB4839ED3F426C6CD0724BF28D568F63B1D9053E9FC9583F1181BB
          9527C794DF84AC7F714DEAD06E2B70BFC362B31E7C7548AFF8882DA7405424FB
          C0FDF2AB12A86461795AB71A7A59657DBE007AAD210BFE2E362D3E3927435D41
          79A0AE11A9A90DDFB252BE6624284ACB0DD635A15028BC751FD5F53590173430
          E8167AA60AD2B2FC974054CF66B17BAAEBA0DDCA99491432A5A7AACEF7AC1436
          810D1FF04A8DFE9481EEB4D387334B1909FF160D24EDAFDDBBA77A771EB2C618
          67D3AE876715E500587A1A3D20450C8E0BAFACAD1ADA7F90044DA245707F98B3
          71054F756406E176E4557E4D290BE70EE12014921028631380BFE029C82C28FE
          A61B1AB5D66F70DDFF9EFDC503046C6D091B23EDD115FB6C46A1DB236416E698
          AE9B042D24DEE90547168E9EE5B6C211EE37F7F0AAC0E860DECE3C52E292E8B4
          7712E56B46E288ADB3E064329194E819224913979FADAF2EA71C75F6A5F642B3
          BA86FA2F17022177C2EFAE646500F14CC19D984F899FA7EC59CC46C06A20269B
          262C127FE92D4D8496575260B47A3C70A8E0F667AB832B83BE846D9BBDE6C483
          8B7406678765EB11338FAF766CDEAEFE30B2AF934FAEB5784C40436EB47605A5
          9EFF947B1B6FB836590600A4A743C7CB8BEACC373A17DB316F109514377E9735
          54C6FB7B2F99E9197F4A8C99B16F491D83FEFD72908CA494EA5C23883DF7D96C
          5EFD8F6D7651DE70FB9995B5356F8FDE8B4BF9B6EEEC6E5539A57747FD448584
          AD0E2E0F8D8FC440DFAB316F00A4494796ED1DD2CF5446424A56425A7E767F75
          3995569165B3736F47E92C1C04DCF7DE79769491C592A3F64F225ED98C9EE9B6
          7C4F7E692107599FCF1B3D1C6FBF79008F33D372D2BFCB76438EB7F6B403D03F
          F55A28952AF48B3DDF2F9F27B9684B19CFE8E7867B2B28F00B1FAD6A1B4AE1CB
          468B00C84401593951EDF9461EB1794F5E271F6F97B3E040C76C9F5B535F7313
          9ECAD002283CEFF0AAD7D1A15E3B4E8F30B4884C8C81BB0CE8A94F26A33B730D
          5C3B29A330FBFC7A97DE9A3D6AEA6AC0D5AA2BA88021C9B919E61BFF51965688
          F6F0D75930B09E413FB9FAC0BC11D309D8C328CCEEAFD62667F36F477F4A8A03
          1F63AA6B08B15746618EC99A0983FB0CB8BFEF720117D9429F980D18B283FB98
          DC77BC4CC63ABA7A2DB22CAFABCCBCF1516049F54F208B8F2920637B6EEFA73C
          0ED700FF4EBD1FCB64333A303FA1056413B3532D374F939792FD72E10D09CB19
          E73BAF7E1515ECB5C37D8CF150A81810CF5F7979E77EE8B38292423C0FF158E7
          3C6BE86401D5CA738D20E04FBF19014ED06CDD642800B89DB28C428CC72BE539
          86C0EE36388BEE34C7D714E59715F55F3EC2BCCFC007FB2EE53745F6D61B3F67
          3B8765DC9E9DDE76434AAACAB3BD3E890809FF22B258A680359D2B06FA8A0949
          E32767957FC616D9B42B2D201B14173ECB6985AAAC223EC2C8453604380BC88E
          775810958C76AA6A29A999F532FE941C0B4D13203B73E82481DAA7027E83CDCA
          BB1539C1C1E673EAD7C966A3A13A8B0A8B9AE91929A27E96E30D204AFD7AE10D
          0F59452B7D40A0F04E13640BCA8AFA2D1F69DEC7B439B2C0D9C3763B79C8EAD9
          0D2DAA2AFB7DC8620251ED5AF3C7442C6F817AF12AE9585CC1939FC8C182E222
          663A2D0364F151717ECE42C43A6DBF9DB49854E88947725232A07A8AE3E2B0F8
          C8731867B13B21F85AD0DA86FA6E36E662345AD2A520751B5308EF31F8E47185
          80AC9A9C52E4D917DA0B07E19C55E6208B28591936E76C01CAD991831A9145A3
          AED6902DAE2ACB6A17D9480C59012E2C34BA2C27AE8377177DCD7BE69F7C9407
          938EDCA0697A87B98D33C13D6C128359DFFAF230F49C16393BD369B900B2AFA3
          426EEE384D2292AD9D57AB29A8041FF7A309D310366BDAFE25A118B22FA3DE3D
          78FF62A2E9084FFBE34412F9DCE36B8ED7DD8C7AF47B71D85B7DFE003A93F1CA
          E5B661F73E60C9ABE81070DC06DDF55E3ADFEEB17030B6E8CB574FAB1711ED99
          7CBAEAF476882E8A5AE02CC71BE495161AA3C8420B168BB5607E87F9BC812E8A
          6C69B65764BBC8DE7B9B7686D89477641255499CB328ADB02689C9A2F3908213
          258514254414F1A81922D97677119CD9CF45ABE94C0E016441E6BBAC09880C02
          CE420BA6BD60209DC9048354E49400C72F19DFC3BE4501B2E34C86F55C6C0974
          33E9A92F2C241CF6351202D540D73BFDBBE97907FA6D3AB7173CF2F0FE83E9CC
          8670AC57C5C7C16398A1B993D7F1D30FAE0275260F1A95575AF4E97B2CCA0122
          01222AFE697A38B283FB0CF4E37A03369B35547F9092B4C2DDA0473F836C6271
          D0E30447A2608DE671B0F9F2BB463D1D597207FFEC4CBDA54554F88F46277F75
          B8E20C2DD88DEDA7F0931CAF1DF990F8F9808DFD405DC37A3ADDF5CE599F770F
          A824A1B0538FF65E77FB929EB0CD6AD5487D8BAAFAEAC35EA73C5FDD63B15863
          060C3BBED251515A1EDF6922BB386FE76567FFA8B7548AD074CBF1FB16D8CB49
          480329596CE44ED0A37D9E47CB6A2AC6990C3FBBEE309422447567D7BB682BA9
          F34C2FAD2AB576590FF982EB925DC555E5B6473680375833C5362937CD3F3268
          D5948553CDC7E267CE3DB4B2A2A6FAC1FE2BC2542AA18DA80B587822741C5B30
          BCFF6D2244A6AD19FCA859F733C2EB9F2634766B717AA9F97AB9B81613381B75
          E0E92ABEFD02C259D38F3D51635737B60543D31778F1925EDE524C225EFB9A38
          4104E1F574E35A785B39F0BAD679DAB071B6763205B8AAB221FF46D43274252E
          FF1B2E7E5550E3258595AC0DCE8BA2FDB9BFA11BF0BF2F82C862FF41B0E0F4B7
          4DF6C47941210973CBFAFF3F64BBE4374A17B29D255DC876967421DB257F9F74
          B1B64BFE3EE9626D97FC7DD2C5DA2EF9FBA48BB55DF2F749176BBBE4EF930EB1
          16E1F5E2A23DF9ECDFD88DFBBB0437888410D0050E4412A171CCA243FDC2F054
          7426A3AEBEBE965157505A0447A4C4242469E242542151611AF5376CE6DC25BF
          533AC4DAF4B28F094581991551D50D4504EEF28DFF18753953D18904B22C4D4D
          4BC64C4F61AC82984E8BAFE21410A0E9E1DBA7EF873C03C69BEB0DD051561717
          15AFACA9CA2D29F896959C5F5A907E23A2E3D393BBE40F485BAC05CF9A5BF9F5
          F9F78395F5857FD2A6DF21E843294BF49EDED74D948AAFE168D5E91657949EB8
          7FF16620FA4E6E735DE3CDB3561AF7EC4F2671865B2B6AAAA4C5245BBBB64BFE
          27D22A6BE1686E459C7FD291B2FA6CEE403BA159D90B2CFFE09DD36416EDFF70
          F8564E4C63AEFE59218AE05B2BF8058F7E982CA68DEBFAC0CFA1AAB2F2CF0FDF
          52E6BE94EBFF8B91E7BF4DDAF2B59139F7C232AFA11BDAB739EB90BBCEA2F13B
          A698FFEBFFAAE8D13DDD27F5DEAB2963243059A745597274F39388406559F917
          87BDFF8FBD4AEEFF98B4E56BA3737C433380B555ADD30E73C244C2743D1775E9
          FE1053F271156123ACB8BCC7E199D7E9ECFA4EB0BC2382B27662EF5D5A32A61D
          49CB70D62AC9CABF3CEC2DE06BE1398BCA4BE23393AA6B2A0924A2A6A25A6FF5
          EE425461EE8F9C45DAF5F406F820242484D77340A0ACAA1CF23C229128232E25
          8C9DCFABE1F50D0DE535156C0491959411C17E62301995B5950D0C868890888C
          84146E73654D65757D2D81C85694542453788B04D172ABAAADAEAE47DFE3202E
          2A862E66455513ABE1605D35D8A42CAB44E42EDB820C9ACD62C6A57ECF29CD83
          2BA5C5A5FA69F592129724111BA7D4D5D4D556D5D6C0D992626262C22D2C8DAD
          A8A9ACA9AF2393C8D2E292C2542AC2C97791DA86866F9989F96545089B2D252E
          A5DF4D4F82264E6C448FC8BB05AE27252723352FA38141171612D251D1D451D6
          14D86BB0DDA26ACBD746B5CF5A0E8276265ED85E5F4D0E12D0B9E301EF523DEA
          98E5ED99D14982B376B7968C490759FB1463ED0B94B59C69F8A1F19FD69FD99B
          5B9C2F2F2DABA7D1534341B581D9109F9198969FD540A7DB8C9AB563FE1A087C
          A1187679BABE890EB5EC37F0D6AEB35412B9B4B2FCFC33AF902F1F982C0604C7
          D9C5F940DF5186962E4B776A2AA8019F5E4505AD75DF5D5A5DE6BBF792453F53
          481C9373D3775D76098A0B9B3C78ECB9358728D88C52C76B47AEFAFBD4D3E91F
          DD1F6B296AD099CCDB6F1E3A799DA8ACAB50915192919411A250817C53CDC72C
          9B684D21534FFA5D72F539C36031336E7E10151629AE2C3DE17BD9FBCD7D36C2
          EEA5D60D1E814C22A515647E494B841A62D8A3DFC955077A6B7487B6E8AAFFED
          3D9EFF8A8B8839CC5B3F7FD474DEAB2D79B2EDD2A19BAFEE013E9EF6A7FA69F7
          860AB9FFE631DFE0A7C2C2C27D357AE9A86851C8E4A49CF4F8F4841A7AED9801
          C3F75A6FEAA1A245C2763E2BAC2839FDE0EAAD377EB50D755A4A6A6089928C42
          4575253C72524E1A9C3073E8A4ADB356A9CA2BA1DBB4B45752BF87B54B30D636
          3F1E5FE01F94EAF12B6FD0FB35F961D6F24508286B1F8505AC38B955584878F5
          64DB75D3ECC005F2B40071775C3E1C9E10D55355E78DDB5DF016E79F7AFDEB73
          A6A6A1EE81E3E5C17D4D1AE7DF2204168115111FBDD9635F6A41C6B4C1134FAF
          7112A60A05A0ACDD5552557EDFF192655F53282D28C29D579C8363C3A7988F39
          B7CE19EFB800D65E7EE9D3C068F8E4FE0C7CFCB38F6FE0486651EE9EF99B564E
          B1A1E05E8A6F62303F6BABEB6AF75E777BF0FEB941B73E57B71C559153E65905
          6C1EBD7D5E6E49EE603DD313ABF66B2AA95DF3BFBB1B652DCD61DE3AEB513329
          CDFAFB70D62ACB287A6E3D01EE161E27E4EB87EEAADA60BF82B43C89C0D96523
          AB38D7C6656D4256CA348B71FB6CEC9564E4F34A0B379EDD1BFC25425D410DCC
          E8ABDD9BEBE3D12BCA6B2A273A2C48C9CB986A3ED671C16635796562B337580B
          4867B3360063ED5FE36B79ACC57D6D706C84D5E1956C16CBBCAFE921DB6D7DB4
          7A9388BCF68EC0DD1581B3CAE05B66F2E6F3FBA392E24C7AF57FB8CF938AAE1D
          C666B663F09557963BDF71BFEE7F4F4E4AEE83FB6331615A00EE6BABCA7CF958
          EB70057C6DF89441A35B632DB06DDDD9BD6F3F878A8B88EEB1D96C356C0A1E5D
          B4C85AF0B54D7B299BCC645FE0B2E655F4FBBEDABD8E2CDB6DD4BD1FB0169A0B
          60EDAE79EBDB656D3F1D0C0A8437B11D0B93F06D5B6AAB41CFBDA0C7C63DF4DD
          D71ED4545427F27694E40046E45E833059AC537E978EDFBF50CFA08F361CEA64
          BB15AA01A9D525E4DCC7E8F2B53C11C8C638D15E7DEDE90757FC3F056517E756
          D654B10908C461FDB57507EA1A99F63280E8167FD1331EE239DD3C71F1B937FA
          6AFB8DFF8E1F388244400B1E2F823A7A3DF0E984DF6516F0E946044D84D69AAF
          0D8A0DFFA7755F4B2092A0617D1313EA7AE76C7A7E2644909234091289A8DFAD
          CFD975CE102D9CE2B236F3660B2B5AF9C5DA65DDABE82068EBFFC558EB89FA5A
          5709344268DFD762AC6DD9235661ACBD0BACEDA9EFBEE610BAF0065BB80A0137
          3CE087EFD11F13A363D3BE6717E543DC2F459384A0ABA8B224B7A46094816517
          6B091D642D6F954E8BD91881BB0407C5BDAEB6B4B22CA724EF43C267DFF7CF12
          B35221C19A6131DE75D91E612A19B29384CCE4052E6BA13C86180CBCBECD5D54
          08F782A8E0AC3DE977594C9416E311C0F5B51D64ED6DC85D70D6C6A6266CBDE4
          F439E5EB903EA6705FC86604761239F983AC85F61A7CAD21E66B77A3BE566C57
          ABAC3D780363EDB5AD27DB66AD03C6DA0198AFD552D2A8ACAD3AF5E0CACD57BE
          557535134C874F311BADA9A40E7AE424652021037C569DDAE917FA62787F7327
          DB6D5DACFDF16CEC03BA68F7F9612FF0B590D1C7A625D4D1EB6822227D357B0B
          617B1C209C4563A09B7DFCFEE5530F2ED7D4573B2DDABE14322174E53E61C7A5
          43D703EE409C77D8CE61A2C97012B7EC8BCA4B9CBC4FDE79F7C8B07B5FBF7D97
          458544B8114239162198B4C1DA2BFE77EAE9F5386B9F44BCDA77FD685671DEA9
          554EB3874D6EBED33F540C08AFE9286B3F749CB5B8AFDDD3665CBBFDD2A11B68
          3686EEB2D8415F7B7ACD416D05B5637E978EF99E9713973EB3EED0E0BEA69466
          79DEAA533B50D6EA0F765AD4E56B7FAA0F018B10BCC0D7B2D9C8BCC36BDFC486
          C84848EF9ABB6EF6D029E8025C6E5F4E6965F901AFE377839F30184C9FDD1EC3
          F407E11B38A4E7670DD93C9DCEA45B0D99E2BC6427B4E0E083592CD6F34F6FB7
          5ED80F1C3DB26C8FF5C8E9643239202A78FD99DDE06B7D1CCE0D331844269092
          72D3765C7109898B186F3AEAC2261768EE41A3C355976B01F7E84C3442D05054
          8F4EFA627FF1C0D78CC4E1FAE667D61D862899FB2A77F47953F3321D6F1C7D15
          1504A18BBFCB2D61AAE08A617E11F0B589592993F72EAAADAF9B6E31C1D16693
          2268C683788C2129B9194B8F6FFB96F9DDA87B7F2F87D3B212B2AD018AB3F60E
          1AD7F6775F7B484B51DD2BF03EC4EB6C846D3F6BC5E2F1F3A4C4248804DEDBDD
          5107B0BACBD7F21BF083ACDDF234E215783828C26106E6B663668989885D7F7D
          EFF8DDF3A5D5E57252B23A4A9A32E2D22C02B3A0B438A320ABBABE76701FD303
          8BEC2134E44F7B37A11B7C3C00A7D55D5547822656DF505F585E9A599823292E
          BE69DA329B3133A1154697B197161EF03A09093E305B5F470FE2E3B4BCCC94BC
          4C70720D74867E375D255985B2AAF2F88CC4AABAEAC563E7392DDE8AF218DDDB
          28F7D8BD0B3E418FA914720F551D256939319A784D5D757E69714A5E3A24670B
          C758AD98642D2F25DBF6535BBBAC7D151D8CC6B54B771BF6E80BBE33BFA4089C
          E2DDA0471432555B4543514A1E6CABA8A9CC2EC987E715A108AF9FBED466D44C
          2971893634F37C2D4408A7D7425CAB06E1CDB30FAFDD7C2F24E7A451C914880D
          A425A484A8D49106168BC7CE9195945E7BDAC12FECC5B0FE5DBE1633A043712D
          6FBC9AC86DFD099C6F04CE3437F433B88AD28AB2BCD242111161052959697129
          AE027E8C1BBB1538DF7987893C37DD387888277C0C0623B32807FCB1AABC0A10
          1A3D838840E6975F56284C15818845188213C165F11CC5750D0D451525155595
          3292926AF22A2422CFF322EDF61F21DCB5F5F8E9B8E3E3D9574F07CDC5C5E5E5
          AA728AB21232542A950B4B3BD2DAAE0D08171B228606C2399988DF9BBB66BF3D
          C2E2CAFF146BF937AAE03D1422441697A369895024887CBB09E067B0580D5915
          31E81E6C3F2F3F948D716EDD485A81DF89CD2F11D4D9EAE67F7C0FDDD2B57C3C
          E4F6A3B5720702A17117D21636F6109817D2C2C528B04C707EE89E72249288B0
          28570F9B7711B12D054D6C465A3391FB5F3E55FCF5F957A7A6FCCF7C2D9948EE
          AB3CC9426BB12855B2B90508C2F64F72FB56F0F2D7A643FE5884F0FF81202979
          193B2E1D0EF91AC164B1A05821E0593565E1DAA98BF1913081EDBEDB5284FD69
          91DF08A149A17506F27FD2D736AA11268B59E99F9617D3C22A5F639F33D68C20
          D9E5712F920E55D38BB94EB0B536A75DF91FB01669626DAB0EF37F249CC27E14
          EABFF7BA5B5E6901C2F39818052114093AF6404B490D8B2C5B359BCD66857F8B
          DC79C535212B1902274E6CC17717F867D2CBC079F10EFDEE7A1D99E2FCA3F227
          7D2DFA76413251D84065AAB996AD10599463018FB508524BAFF894ED1D5BF084
          C1AEC3AFF8B5A6E48FB216230092575A94559C035F68C2A2EAF2CA10FE762C54
          FB3382B3945852559A94934667D02BAA2B1373D3EA1B1AD41594D5E55585A842
          A6BDF445D011B536D200E47B768A6FC8D38A2A74CC057F6E08AFA35262219B64
          B1D109801A0AAA53CCC6D88E9BA3A5A8D6198FDFF9AC4DF3A86156E051BF9CA8
          D6D06EABB4A58D49440A371D691C112CAC4E7DF27D5F453DEFFD85822EB68568
          A8BD8D1BFF246B992CE699479EA71E5CA9ACE5200681E3DC61539C6CB78BD3C4
          09FFB1A9BA00A6EDBF1B02A282C54569622234C8FC64C5659E1FBE89EE53CB21
          5A47ED2DAE2C73B97DDA2BD00F2266F8EABA748FF5C86950013ACFF83FC1DA5A
          663954C03EB22347F6DC244CA1F14F1BE7CEC86E08CDB81A957397B31B1C1131
          509936A2DB5A7CFA4F58C6B58FD9B798085D49ACD73CC3B3786A1C97F7F475EA
          0984CD6E4E6E7E037E9DB59C4E05EC5D2FFC93545A3C136F299F7D7CB3E4D816
          26AB85EDFDC69B8C7059B253555689D864404B30A86807F066AF39419A7EC439
          873446578D07F94F9CB6DF2E22215A53414D49463E262D1EA2826707BD7435BA
          F3CD13E8106AB925F9BBAEBA3EFFF88689EE6848BCEF78D1A2CF40DE881D5749
          0BCFD56EEED89AFC09D69249D4F1BD1CD4A5F5F9A66637BAD8CCF2CF8169274B
          6A33F8F6C744F414C70CD25C847F8FCEB90F31030BA1CB89EAFCA3B71F67EDF7
          A2C0B02C4F36BBED6CED6758DBB8CDA240B4D65E72CDEB8BA8A8AD7E15158CBD
          9384EF47EC4255594583EEFD6822227CEF4722F0BD7980D042FF43CBF7E2B292
          776B3E92E2B36A396F3CE7EAE6BD218127D0BEA7E7677D4D4F6430E9AA72CA06
          DDFA341D4B433855B631E96A3957C3590B7515E25DF8EAEB78C9A28F093E68C7
          53815FC4578B1AD3156287AB074F3A7FCE57FA3912425295EA8B10484D9C09C2
          AE615496D767D5322AD0A97C84C6E65E7071446B96A30EF0B7450878D9E61415
          9C7F7A23F0734849753983C10070C00351C8147151B1817A03564CB2EEA7D993
          3B48DBF83415D555B7DEF8F9BD7F915D9C0F0C60617C8562131612D2D7D15D34
          6ECE68434B8E03E332A0AAB6CAEBB59F6FF0D3DCD2020693C142731A22954CA6
          898859F435DD327BA516D65273BB92E1033BAFA4F0C2D31BAFA343CAAA2B5804
          444258ECEC7A67E35EFA58E684586C985A5E53094FA122A3E8B468EB20BD0190
          2799AD9F5C47AF87DBF554ED7E79E3BF723272022FB858E8BA213239165B774D
          F473BCDC4BBD1B6E676651CE8D57BEF04455B5D54C160341FB7C48542A555341
          75E53FB6134D8663A3CD8D2F01C1581BC842590BBEF6924137BD1B01BE5703EE
          D6D657C373E969F63EB5DA49884AF57C79FB6EF013808BC162011B2814AABCA4
          8CF5A859B663668B0AB7358CD7ACEC3BDBD7A67BF4921F3154672585847753F3
          FC03C26037C417BC0CCFBA5ECB28C5B304DE851AD246BA8AA3F1EF2925A16965
          116C842929AC6CA6B900E31F31ABFC7342D1ABF6161877B0BF96D0406FB81978
          DFEDDEB9928A32382244A1AACAA36F2290A24942B1E514E7E714E7D5331AE027
          3281747683F3D4C1E3B1517824A330DBFAF09AA4BC746CEF5C82ACA4AC86BC8A
          8A9C129BCDCE29C9CB2CCC81CB112C375F3565D1C619CBC5844520EA5D756A27
          E68CD1177728C0258AAA2AB24A55B535198559B9252889E1466A0A2A97371F37
          447370627975E594DD8BBEE7A662B58804252D23290D1F14A5E5374C5F3AB8EF
          00A0546FBBA12555A8F1EA722AC757ED1FD67F1070A8BBEDE0BA06742189AE46
          CF7B7BCE2BCAC80BE030658FED87EFD1F85BCBDEBAF94278909A97BEF5E2C1B0
          6F516C34FA226829A8692AAA898A88E6951626E7A4A1758040006B775B6F9C6A
          3E4E884A01857C1102EA7D80B5167A260C1663A3C7BE87A12F982C164D485443
          4125A330074C52965390979403D00BCA8BE1FF78282C2B2E756295D3589321DC
          6915EDB898CEF7B569E720AE9514521CD77BB7BA645FEC9E7813C3F155E575B9
          81A9A7D3CB3EF045678881EAB4113A6B48D8DB7BC221AECD41E35A651A37AE45
          0831F94F02534FFE96B816A0BC15E8B7F7FAD1AABA6AF82A4993705AB46DEEF0
          29244E1B87761E7F4888DE79E5F0D78C24404B8A26EEB5F38C696F8306067DB6
          D3B288EF31F876CFD3CCC73ADAD8AB2A2872377E264427C76D38EB98909D0227
          6829A81E5ABC638CF150BB635B5E7C7A837282485C306A86C39CF572D2B224AC
          918402BEFDEEA1F3AD5385E5508D117D1DBD93ABF6F7D5EEEDF3F691FD85FD74
          8CCD332C26EE5DB049851319732023A2BB950F03D6C2553FC35A8CA06F8FFAF6
          50D1DC78FE805FC833B816CEB3B75ABD71C65221326754ECC5A7B7CB8FDBD737
          D041C73003F3438BB6F550D781CAC31721A0C5814E06EA634A2291D69DDD732F
          E83193852A87A0C86AE8E4B5FF2C565750C543DE9ABABA7D37DCBCDF3CA4B318
          640271EAE07127563B89F0CD926B433ADDD7BEC3B231008B44A4F4579E64A9BD
          5C882C8CFB4BEC14CEED534B421E25ECC79A2AB4B116A548D28464F10780CBEB
          B01E5F0A5148524815BF8ECEA8AE6216FF960801E765E8D74FF6170FA4E56542
          314CB71C7F60A1BD9CA41CB78D46D20BB27679BABC8E7A0F6E494254DC6383CB
          28E321BCE172EE6B01395F405B4E498177A0DFEDB70FF28A0B99D86EFFCA320A
          FB166C9E6E39018A53203EE6BEEB135500399C95D3CAF7F19FE046E222B4ADB3
          572E9F6403373AEA7BF184EF796858413DA4E7543245514601DCB69498A4A3CD
          9671C643F5960E2BAD4267DFABC929FF106B23BE47617DAE44F0B57A9A3DB80F
          45E4338C23F965451072D4D6D7C12F83FB9838DBEDECADD983DCC8DAC60881C7
          DABB418FD92C96A890C8B2490BB6CE5E85752C3406B5179F7A1DF53D5F56550E
          5FA03E5FDE7CB4ED496A3CF9C3FDB5046571BDE1DDD6AA48F04F37E128AF6E28
          7E95722CADEC03823D7C47AC6F4F3ACADAE0B8F09D575CB0054C6C28F5E7D89C
          2FFE0B80B50E5781B521289944C5CF036B8D2C81DF504E095929E0511E86F9E7
          141770C79F39F98AA88848038381772670593BB1DD17EBAD3CB9FD51983F036B
          6DD74CB1DD3D7F3D994C8E498E77B97306ECC4D64E9264C42581AFC030394919
          FBD92B81A37A4B87FF1C6BF923843E9A3DDBE85E2D282B1AB47E4A4D7D0D2066
          DEC7D4D96E07C6F2465FCBE246084D59CB961493D83E67CDE2B1560273142F3E
          F73E76D7A304652D32DA78E8D52DC79ABFD6A245F90DAC455FDADEC1B131EC8E
          64127580DAECC1DA7644CE904C63C70283D5F0B5E04578E6F51A46197722C79F
          1865781717EE70D92529370DCA4F554EE965D395E508CEDA2BCEAFA3DF233CD6
          1A5B4256B1CE7D17A4472CACD46525A4C79B0EB7EC6B06A19BACB834FADA2284
          B0F8E8E6880470668812D7D762ACE55B53C649B01BE31C1BD7F5AFA282402795
          42D9386DE9E619CB02A283971CB347F94A2058F635DDB7686B5FAD5E14126F79
          2D7AA12EF6DE280216211CC3580B197D3794B5E8788D1ECADA0BADF95A2CD022
          4284D02E6BC1D7D6D4D722A8AF1DD88CB52DFB5A168B2585B2766D6BAC2DC658
          3BE60FB3B6C3BEB6C94F34AAF4ECFE2765691AFCAB88F00F75F472DFAF5B8B6A
          52096DE75AED4B47591B04BEF6B273622EBA58545D4EE9792BAC0D44598B88D1
          C4CEAF77196D3CE47198FFDE6B47F24A8BC0F2BE5ABAFF2EDB6DD2AB3FF6389C
          FE82F2EA8A854736857F8B04D682AF75C4583B71D782CF295FD9D8DB4DEC67AD
          DC387DA910B5314F8D4B8D5FEBBE1B0D85817FF22A07166E9D683AF266A0EF8E
          2B87194CD4675B8F9CBE6BEE3A79947F8D9DC7744643DFE5A3E076089A3FA91E
          5DB96F683F337E5FABA7D1C367F779B081FF1D28206376CC8F4BFB8A757A103B
          E26BB108A156C0D7E6006B3D5D9F7F68D9D762AC95FC43BE16C1581B96E5D9C0
          AC6E377C3451B3EAA9308C4C12E68784CEAEFD92F7F45B6120D6B125E03551FF
          4225D37AC90FEB29374C8C2A47E4C653787F1E9BCD7CF6FD70795DD6CFCE43E0
          3C14B68BC71E4D99011D676D735F4BC058BB13632D1A21D0C481B510D766E467
          2D39B6E56B4622DE33AAABDE7D86E5047C251938247151316D658DB5EEBB2212
          A271D6E211C2A3F097EBDC774326076AA5681276E3E74E1A380ADA503A831193
          FAD5E3E9CD2FE909A0508822643B66F61E9B4DC254E1C2B2A209BB166417A35B
          1950A9D4599693A60D1EAF09690D99D2406F48CECB38FBC83332391692210A89
          0249CF8E79EBC0B5035D866D9D919C938E17F14CCB89CB26CC57965306284AAB
          CA20BF74F1712FAB2EE7C633C0DA7B7A1DF2B5688420E86B3D5D9F7D08C4B3BA
          C3763B0DBAF701977FF8D6A97B214FB8AC6DD9D71EBDEB01810D9BC01E633CEC
          F7F8DACFB90FDF675E6D004FD91E6B053ACA31C58D3FB64438C10EFC164E2010
          7F791E02415448628ADE013549FD0EB0168D10E021D46495F01538FC27A4E763
          716D345F5C8B656380F8CD57F7DC1F7A965757F28F5741707964F91EE31EFD6D
          DD36E111828A8C02E4FED32D265248E4DCD27CF787D76EBFF5ABAAABE53E2C9F
          1009167D4C7758AD31D535C4DE818CFEDA40A73F0CF53FFFD4F36B46129B5364
          BC110A8E80875B3F63E9205D631161613CB94BCE4D77F5717FFEF10D1DF3D3BC
          057004B43E8BD88C9A919297F6362E02631B71BBD5EA0D339636DF068127186B
          A7D436A0FB8698EBA1BE56972F4278CE896B51DA8F34187C74C57EA815F78251
          5F2BD9BAAFC5598B4708577E076B91F2BA9C27DFF617D626B7C7DAFFAC205A32
          03A6F775C1A61DB5958DE1D25ED5E47185C85F0790260A1ADFEBCD3D44E48D64
          F1351AB812FE99B28D7CE2EA69620EC2F75F5EA3446CF2134F95C055BCE9D68D
          760A18C3D742724C6EB91F910F01811B73870D894D01E1DC8C73FF1614366A41
          B81BB8123AE0A8DA8810D0E3B5F4B2372927138B835BB0F1BF288D100891458D
          54A79B6B2E2293F0FADD86CD1D9A67CDFBD6E264F0669D598DD27444102706AF
          CBACE9DDF0622412F8D84924F05FCEE3209FA508F7095A6BDC9B574BFE89F0FC
          BF74A4020B58C23D5FB01A13B95926D7D036873B792F1F6C09DEE6D2565C4BE0
          F6E3D4D1ABF2ABBF2697BCCFAD8A6F6054A1C7FF63BCE541292624AF2165DC4D
          66A0A2442F219228F1072A7097FC35D2B5C37D97FC7DD2C5DA2EF9FBA48BB55D
          F2F7C9FF031D46FCF35408ADD40000000049454E44AE426082}
        mmHeight = 20373
        mmLeft = 132292
        mmTop = 3704
        mmWidth = 60590
        BandType = 0
        LayerName = Foreground
      end
    end
    object ppDetailBand1: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppFooterBand1: TppFooterBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 0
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
  object cds_temp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 299
    Top = 98
  end
end
