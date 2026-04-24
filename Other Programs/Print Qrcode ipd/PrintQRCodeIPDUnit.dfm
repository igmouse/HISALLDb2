object FPrintQRCodeIPD: TFPrintQRCodeIPD
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Print QRCode IPD'
  ClientHeight = 139
  ClientWidth = 433
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 433
    Height = 139
    Align = alClient
    TabOrder = 0
    object Label3: TLabel
      Left = 49
      Top = 44
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Type :'
      Visible = False
    end
    object Label4: TLabel
      Left = 189
      Top = 44
      Width = 25
      Height = 16
      Alignment = taRightJustify
      Caption = 'AN :'
    end
    object Label1: TLabel
      Left = 32
      Top = 74
      Width = 54
      Height = 16
      Alignment = taRightJustify
      Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' :'
    end
    object Label2: TLabel
      Left = 167
      Top = 11
      Width = 47
      Height = 16
      Alignment = taRightJustify
      Caption = 'Printer :'
      Visible = False
    end
    object b_ok: TcxButton
      Left = 156
      Top = 109
      Width = 75
      Height = 25
      Caption = #3588#3657#3609#3627#3634
      TabOrder = 0
      Visible = False
      OnClick = b_okClick
    end
    object b_cancel: TcxButton
      Left = 318
      Top = 109
      Width = 75
      Height = 25
      Caption = #3618#3585#3648#3621#3636#3585
      ModalResult = 2
      TabOrder = 1
    end
    object cb_checkalltype: TcxCheckBox
      Left = 46
      Top = 8
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591' 13 Type'
      TabOrder = 2
      Transparent = True
      Visible = False
      OnClick = cb_checkalltypeClick
      Width = 133
    end
    object e_an: TcxTextEdit
      Left = 224
      Top = 41
      TabStop = False
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 3
      OnKeyPress = e_anKeyPress
      Width = 169
    end
    object cb_type: TcxComboBox
      Left = 96
      Top = 41
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '001'
        '002'
        '003'
        '004'
        '005'
        '006'
        '007'
        '008'
        '009'
        '010'
        '011'
        '012'
        '013')
      TabOrder = 4
      Text = '001'
      Visible = False
      Width = 83
    end
    object cxButton1: TcxButton
      Left = 237
      Top = 109
      Width = 75
      Height = 25
      Caption = 'Print'
      TabOrder = 5
      OnClick = cxButton1Click
    end
    object ed_ptname: TcxTextEdit
      Left = 96
      Top = 71
      TabStop = False
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 6
      Width = 297
    end
    object Combobox1: TcxComboBox
      Left = 224
      Top = 8
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '')
      TabOrder = 7
      Visible = False
      Width = 169
    end
    object cxButton2: TcxButton
      Left = 11
      Top = 109
      Width = 75
      Height = 25
      Caption = 'Design'
      TabOrder = 8
      OnClick = cxButton2Click
    end
  end
  object ppReport1: TppReport
    PrinterSetup.BinName = 'Manual feed'
    PrinterSetup.Collation = False
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Custom'
    PrinterSetup.PrinterName = 'ZDesigner GC420t (EPL)'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 0
    PrinterSetup.mmMarginLeft = 0
    PrinterSetup.mmMarginRight = 0
    PrinterSetup.mmMarginTop = 0
    PrinterSetup.mmPaperHeight = 20000
    PrinterSetup.mmPaperWidth = 50000
    PrinterSetup.PaperSize = 256
    Template.FileName = 
      'C:\Projects\HIS\KNT NEW D14\Release EXE\KNT REPORTS\QRcodeIpd.rt' +
      'm'
    Units = utMillimeters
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
    Left = 392
    Top = 8
    Version = '15.03'
    mmColumnWidth = 54000
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 18785
      mmPrintPosition = 0
      object pp2DBarCode1: Tpp2DBarCode
        UserName = 'TwoDBarCode1'
        AlignBarcode = ahLeft
        AutoSize = False
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        MaxiCodeSettings.BarHeight = 8
        MaxiCodeSettings.CarrierPostalCode = '000000000'
        MaxiCodeSettings.HorPixelsPerMM = 4.000000000000000000
        MaxiCodeSettings.VerPixelsPerMM = 4.000000000000000000
        PDF417Settings.BarHeight = 8
        QRCodeSettings.ModuleSize = 2
        QRCodeSettings.QuietZone = 3
        DataMatrixSettings.QuietZone = 4
        BarCodeType = bcQRCode
        Data = '012016000125001'
        PrintHumanReadable = False
        mmHeight = 13758
        mmLeft = 3704
        mmTop = 792
        mmWidth = 13758
        BandType = 0
        LayerName = Foreground
      end
      object ppQRCode: TppLabel
        UserName = 'QRCode'
        Caption = '012016000125001'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3705
        mmLeft = 4497
        mmTop = 14815
        mmWidth = 27781
        BandType = 0
        LayerName = Foreground
      end
      object ppPTname: TppLabel
        UserName = 'PTname'
        Caption = '012016000125001'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3704
        mmLeft = 19314
        mmTop = 1586
        mmWidth = 27781
        BandType = 0
        LayerName = Foreground
      end
      object ppAN: TppLabel
        UserName = 'PTname1'
        Caption = '012016000125001'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3704
        mmLeft = 19315
        mmTop = 6083
        mmWidth = 27781
        BandType = 0
        LayerName = Foreground
      end
      object ppType: TppLabel
        UserName = 'Type'
        Caption = '012016000125001'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3704
        mmLeft = 19311
        mmTop = 10586
        mmWidth = 27781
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
  object ds_searchhn: TDataSource
    DataSet = cds_searchhn
    Left = 274
    Top = 65533
  end
  object cds_searchhn: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 355
    Top = 65530
  end
  object ppDesigner1: TppDesigner
    Caption = 'ReportBuilder'
    DataSettings.SessionType = 'BDESession'
    DataSettings.AllowEditSQL = False
    DataSettings.GuidCollationType = gcString
    DataSettings.IsCaseSensitive = True
    DataSettings.SQLType = sqBDELocal
    Position = poScreenCenter
    Report = ppReport1
    IniStorageType = 'IniFile'
    IniStorageName = '($LocalAppData)\RBuilder\RBuilder.ini'
    WindowHeight = 400
    WindowLeft = 100
    WindowTop = 50
    WindowWidth = 600
    Left = 8
    Top = 40
  end
  object MainMenu1: TMainMenu
    Left = 216
    Top = 65528
    object P1: TMenuItem
      Caption = 'Print'
      object Printer1: TMenuItem
        Caption = 'Printer'
        Checked = True
      end
      object Design1: TMenuItem
        Caption = 'Design'
      end
    end
  end
end
