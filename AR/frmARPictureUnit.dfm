object frmARPicture: TfrmARPicture
  Left = 0
  Top = 0
  Caption = 'XXXXX'
  ClientHeight = 423
  ClientWidth = 611
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object g_ar_picture: TcxGrid
    Left = 0
    Top = 0
    Width = 611
    Height = 313
    Align = alClient
    TabOrder = 0
    object g_ar_pictureDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object g_ar_pictureDBTableView1Column1: TcxGridDBColumn
      end
    end
    object g_ar_pictureDBCardView1: TcxGridDBCardView
      Navigator.Buttons.CustomButtons = <>
      OnCellDblClick = g_ar_pictureDBCardView1CellDblClick
      DataController.DataSource = ds_pictures
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.RowFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CardAutoWidth = True
      OptionsView.CardIndent = 7
      OptionsView.CardWidth = 250
      OptionsView.CellAutoHeight = True
      RowLayout = rlVertical
      object g_ar_pictureDBCardView1Row1: TcxGridDBCardViewRow
        Caption = #3616#3634#3614
        DataBinding.FieldName = 'AR_IMAGE'
        RepositoryItem = EditRepositoryImage
        Position.BeginsLayer = True
      end
      object g_ar_pictureDBCardView1Row2: TcxGridDBCardViewRow
        Caption = #3611#3619#3632#3585#3629#3610#3616#3634#3614
        DataBinding.FieldName = 'AR_MEMO'
        RepositoryItem = EditRepositoryMemo
        Position.BeginsLayer = False
      end
    end
    object g_ar_pictureLevel1: TcxGridLevel
      GridView = g_ar_pictureDBCardView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 313
    Width = 611
    Height = 110
    Align = alBottom
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 106
    ClientRectLeft = 4
    ClientRectRight = 607
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      DesignSize = (
        603
        102)
      object b_edit: TcxButton
        Left = 56
        Top = 79
        Width = 44
        Height = 21
        Caption = #3649#3585#3657#3652#3586
        TabOrder = 0
        OnClick = b_editClick
      end
      object b_add: TcxButton
        Left = 9
        Top = 79
        Width = 44
        Height = 21
        Caption = #3648#3614#3636#3656#3617
        TabOrder = 1
        OnClick = b_addClick
      end
      object b_scan: TcxButton
        Tag = 1
        Left = 100
        Top = 55
        Width = 44
        Height = 21
        Caption = 'Scan'
        TabOrder = 2
        OnClick = b_scanClick
      end
      object b_scan_setup: TcxButton
        Tag = 1
        Left = 9
        Top = 55
        Width = 88
        Height = 21
        Caption = 'Scan setup'
        TabOrder = 3
        OnClick = b_scan_setupClick
      end
      object b_del: TcxButton
        Left = 103
        Top = 79
        Width = 44
        Height = 21
        Caption = #3621#3610
        Enabled = False
        TabOrder = 4
        OnClick = b_delClick
      end
      object b_open_file: TcxButton
        Tag = 1
        Left = 147
        Top = 55
        Width = 60
        Height = 21
        Caption = 'Open File'
        LookAndFeel.Kind = lfUltraFlat
        LookAndFeel.NativeStyle = False
        TabOrder = 5
        OnClick = b_open_fileClick
      end
      object b_cancel: TcxButton
        Left = 150
        Top = 79
        Width = 55
        Height = 21
        Caption = #3618#3585#3648#3621#3636#3585
        Enabled = False
        TabOrder = 6
        OnClick = b_cancelClick
      end
      object b_close: TcxButton
        Left = 536
        Top = 71
        Width = 55
        Height = 21
        Anchors = [akRight, akBottom]
        Caption = #3611#3636#3604
        ModalResult = 1
        TabOrder = 7
      end
      object dbmo_memo: TcxDBMemo
        Left = 7
        Top = -2
        Anchors = [akLeft, akRight, akBottom]
        DataBinding.DataField = 'AR_MEMO'
        DataBinding.DataSource = ds_pictures
        TabOrder = 8
        Height = 40
        Width = 586
      end
      object b_save: TcxButton
        Left = 208
        Top = 79
        Width = 55
        Height = 21
        Caption = #3610#3633#3609#3607#3638#3585
        Enabled = False
        TabOrder = 9
        OnClick = b_saveClick
      end
    end
  end
  object opd_pictures: TOpenPictureDialog
    Filter = 'JPEG|*.jpg|Bitmap|*.bmp'
    Left = 134
    Top = 138
  end
  object cds_pictures: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 265
    Top = 88
  end
  object ds_pictures: TDataSource
    DataSet = cds_pictures
    Left = 264
    Top = 141
  end
  object EditRepository: TcxEditRepository
    Left = 335
    Top = 141
    object EditRepositoryImage: TcxEditRepositoryImageItem
      Properties.GraphicClassName = 'TJPEGImage'
      Properties.Stretch = True
    end
    object EditRepositoryMemo: TcxEditRepositoryMemoItem
      Properties.VisibleLineCount = 2
    end
  end
  object siLang1: TsiLang
    Version = '6.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDispatcher = dm_master.siLangDispatcher1
    LangDelim = 1
    LangNames.Strings = (
      'Thai'
      'English')
    Language = 'Thai'
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields')
    Left = 247
    Top = 187
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A005400660072006D0041005200500069006300740075007200
      6500010058005800580058005800010001000D000A0067005F00610072005F00
      7000690063007400750072006500440042004300610072006400560069006500
      7700310052006F00770031000100200E320E1E0E010001000D000A0067005F00
      610072005F007000690063007400750072006500440042004300610072006400
      5600690065007700310052006F007700320001001B0E230E300E010E2D0E1A0E
      200E320E1E0E010001000D000A00630078005400610062005300680065006500
      7400310001006300780054006100620053006800650065007400310001000100
      0D000A0062005F0065006400690074000100410E010E490E440E020E01000100
      0D000A0062005F006100640064000100400E1E0E340E480E210E010001000D00
      0A0062005F007300630061006E0001005300630061006E00010001000D000A00
      62005F007300630061006E005F00730065007400750070000100530063006100
      6E00200073006500740075007000010001000D000A0062005F00640065006C00
      0100250E1A0E010001000D000A0062005F006F00700065006E005F0066006900
      6C00650001004F00700065006E002000460069006C006500010001000D000A00
      62005F00630061006E00630065006C000100220E010E400E250E340E010E0100
      01000D000A0062005F0063006C006F007300650001001B0E340E140E01000100
      0D000A0062005F00730061007600650001001A0E310E190E170E360E010E0100
      01000D000A0073007400480069006E00740073005F0055006E00690063006F00
      640065000D000A007300740044006900730070006C00610079004C0061006200
      65006C0073005F0055006E00690063006F00640065000D000A00730074004600
      6F006E00740073005F0055006E00690063006F00640065000D000A0054006600
      72006D0041005200500069006300740075007200650001005400610068006F00
      6D006100010001000D000A00730074004D0075006C00740069004C0069006E00
      650073005F0055006E00690063006F00640065000D000A007300740044006C00
      67007300430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A005700610072006E0069006E00670001005700610072006E00
      69006E006700010001000D000A004500720072006F0072000100450072007200
      6F007200010001000D000A0049006E0066006F0072006D006100740069006F00
      6E00010049006E0066006F0072006D006100740069006F006E00010001000D00
      0A0043006F006E006600690072006D00010043006F006E006600690072006D00
      010001000D000A0059006500730001002600590065007300010001000D000A00
      4E006F00010026004E006F00010001000D000A004F004B0001004F004B000100
      01000D000A00430061006E00630065006C000100430061006E00630065006C00
      010001000D000A00410062006F007200740001002600410062006F0072007400
      010001000D000A00520065007400720079000100260052006500740072007900
      010001000D000A00490067006E006F007200650001002600490067006E006F00
      72006500010001000D000A0041006C006C000100260041006C006C0001000100
      0D000A004E006F00200054006F00200041006C006C0001004E0026006F002000
      74006F00200041006C006C00010001000D000A00590065007300200054006F00
      200041006C006C000100590065007300200074006F002000260041006C006C00
      010001000D000A00480065006C00700001002600480065006C00700001000100
      0D000A007300740053007400720069006E00670073005F0055006E0069006300
      6F00640065000D000A00730074004F0074006800650072005300740072006900
      6E00670073005F0055006E00690063006F00640065000D000A006F0070006400
      5F00700069006300740075007200650073002E00460069006C00740065007200
      01004A005000450047007C002A002E006A00700067007C004200690074006D00
      610070007C002A002E0062006D007000010001000D000A006300640073005F00
      700069006300740075007200650073002E00500072006F007600690064006500
      72004E0061006D00650001006400730070005F0063006D006400010001000D00
      0A0045006400690074005200650070006F007300690074006F00720079004900
      6D006100670065002E00500072006F0070006500720074006900650073002E00
      470072006100700068006900630043006C006100730073004E0061006D006500
      010054004A0050004500470049006D00610067006500010001000D000A007300
      74004C006F00630061006C00650073005F0055006E00690063006F0064006500
      0D000A007300740043006F006C006C0065006300740069006F006E0073005F00
      55006E00690063006F00640065000D000A007300740043006800610072005300
      6500740073005F0055006E00690063006F00640065000D000A00540066007200
      6D00410052005000690063007400750072006500010044004500460041005500
      4C0054005F004300480041005200530045005400010001000D000A00}
  end
end
