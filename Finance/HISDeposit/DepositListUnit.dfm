object frmDepositList: TfrmDepositList
  Left = 306
  Top = 82
  Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3626#3635#3588#3633#3597'/'#3588#3639#3609#3617#3633#3604#3592#3635#3621#3641#3585#3588#3657#3634
  ClientHeight = 579
  ClientWidth = 927
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object g_head: TcxGrid
    Left = 0
    Top = 60
    Width = 927
    Height = 203
    Align = alTop
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object g_headDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_head
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.ContentOdd = cxStyle1
      object g_headDBTableView1Column8: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3629#3629#3585
        DataBinding.FieldName = 'fn_doc_date'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 103
      end
      object g_headDBTableView1Column2: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_no'
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object g_headDBTableView1Column3: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'fn_sts'
        HeaderAlignmentHorz = taCenter
        Width = 206
      end
      object g_headDBTableView1Column6: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585
        DataBinding.FieldName = 'pb_user_name'
        HeaderAlignmentHorz = taCenter
        Width = 178
      end
    end
    object g_headLevel1: TcxGridLevel
      GridView = g_headDBTableView1
    end
  end
  object g_detail: TcxGrid
    Left = 0
    Top = 307
    Width = 927
    Height = 272
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_detail
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'FN_DEPOSIT_AMT'
          Column = cxGridDBTableView1Column3
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.ContentOdd = cxStyle1
      object cxGridDBTableView1Column6: TcxGridDBColumn
        Caption = #3588#3639#3609
        DataBinding.FieldName = 'sts'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ValueChecked = 'R'
        Properties.ValueGrayed = 'W'
        Properties.ValueUnchecked = 'X'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object cxGridDBTableView1Column1: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656
        DataBinding.FieldName = 'fn_doc_date'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 69
      end
      object cxGridDBTableView1Column5: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3588#3639#3609
        DataBinding.FieldName = 'op_return_dt'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 124
      end
      object cxGridDBTableView1Column4: TcxGridDBColumn
        Caption = #3619#3627#3633#3626
        DataBinding.FieldName = 'ph_drug'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 132
      end
      object cxGridDBTableView1Column2: TcxGridDBColumn
        Caption = #3619#3634#3618#3585#3634#3619
        DataBinding.FieldName = 'PH_TRADNAME'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 295
      end
      object cxGridDBTableView1Column3: TcxGridDBColumn
        Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
        DataBinding.FieldName = 'FN_DEPOSIT_AMT'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 121
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 263
    Width = 927
    Height = 44
    Align = alTop
    TabOrder = 2
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 44
    ClientRectRight = 927
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label4: TLabel
        Left = 143
        Top = 17
        Width = 53
        Height = 13
        Caption = #3588#3639#3609#3648#3591#3636#3609#3649#3621#3657#3623
        Transparent = True
      end
      object Shape2: TShape
        Left = 119
        Top = 14
        Width = 18
        Height = 17
        Brush.Color = clRed
      end
      object Label3: TLabel
        Left = 45
        Top = 17
        Width = 58
        Height = 13
        Caption = #3618#3633#3591#3652#3617#3656#3588#3639#3609#3648#3591#3636#3609
        Transparent = True
      end
      object Shape1: TShape
        Left = 20
        Top = 14
        Width = 18
        Height = 17
      end
      object b_cancel: TcxButton
        Left = 616
        Top = 9
        Width = 87
        Height = 25
        Caption = #3588#3639#3609#3617#3633#3604#3592#3635
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
        OnClick = b_cancelClick
      end
      object b_print_document: TcxButton
        Left = 504
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3626#3635#3588#3633#3597
        LookAndFeel.Kind = lfOffice11
        TabOrder = 1
        OnClick = b_print_documentClick
      end
      object b_close: TcxButton
        Left = 796
        Top = 9
        Width = 75
        Height = 25
        Cancel = True
        Caption = #3611#3636#3604
        LookAndFeel.Kind = lfOffice11
        ModalResult = 2
        TabOrder = 2
      end
      object cb_preview: TcxCheckBox
        Left = 425
        Top = 10
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 3
        Transparent = True
        Width = 75
      end
      object cb_select: TcxCheckBox
        Left = 375
        Top = 11
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 4
        Transparent = True
        Width = 44
      end
      object cxButton1: TcxButton
        Left = 706
        Top = 9
        Width = 87
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3588#3639#3609#3617#3633#3604#3592#3635
        LookAndFeel.Kind = lfOffice11
        TabOrder = 5
        OnClick = cxButton1Click
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 927
    Height = 60
    Align = alTop
    TabOrder = 3
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 60
    ClientRectRight = 927
    ClientRectTop = 0
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      object Label1: TLabel
        Left = 31
        Top = 12
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 12
        Top = 34
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' :'
        Transparent = True
      end
      object e_hn_local: TcxTextEdit
        Left = 58
        Top = 7
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Width = 113
      end
      object e_name: TcxTextEdit
        Left = 57
        Top = 32
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Width = 184
      end
      object b_view: TcxButton
        Left = 173
        Top = 6
        Width = 25
        Height = 23
        Caption = '...'
        TabOrder = 3
        OnClick = b_viewClick
      end
      object b_select: TcxButton
        Left = 200
        Top = 6
        Width = 95
        Height = 23
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 1
        OnClick = b_selectClick
      end
    end
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 159
    Top = 103
  end
  object ds_head: TDataSource
    DataSet = cds_head
    Left = 223
    Top = 102
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    AfterScroll = cds_detailAfterScroll
    Left = 160
    Top = 213
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 207
    Top = 261
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 255
    Top = 179
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 51
    Top = 171
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 16510691
    end
    object cxCancel: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clRed
      TextColor = clWhite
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
    Left = 310
    Top = 158
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A005400660072006D004400650070006F007300690074004C00
      69007300740001001E0E340E210E1E0E4C0E400E2D0E010E2A0E320E230E2A0E
      330E040E310E0D0E2F00040E370E190E210E310E140E080E330E250E390E010E
      040E490E320E010001000D000A0062005F00630061006E00630065006C000100
      040E370E190E210E310E140E080E330E0100430061006E00630065006C000100
      0D000A0062005F0063006C006F007300650001001B0E340E140E010043006C00
      6F007300650001000D000A0062005F007000720069006E0074005F0064006F00
      630075006D0065006E00740001001E0E340E210E1E0E4C0E400E2D0E010E2A0E
      320E230E2A0E330E040E310E0D0E01005000720069006E007400200046004900
      4E00200044006F00630001000D000A0063007800470072006900640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      31000100270E310E190E170E350E480E0100440061007400650001000D000A00
      630078004700720069006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0032000100230E320E220E010E320E230E
      01004C0069007300740001000D000A0063007800470072006900640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      33000100080E330E190E270E190E400E070E340E190E010041006D006F007500
      6E00740020006F00660020005000610079006D0065006E00740001000D000A00
      6300780047007200690064004C006500760065006C0031000100010001000D00
      0A00630078005400610062005300680065006500740031000100630078005400
      61006200530068006500650074003100010001000D000A006300780054006100
      6200530068006500650074003200010063007800540061006200530068006500
      650074003200010001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003200
      0100400E250E020E170E350E480E400E2D0E010E2A0E320E230E010044006F00
      630020004E006F0001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003300
      01002A0E160E320E190E300E010053007400610074007500730001000D000A00
      67005F006800650061006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E00360001001C0E390E490E1A0E310E190E
      170E360E010E0100550073006500720001000D000A0067005F00680065006100
      64004C006500760065006C0031000100010001000D000A004C00610062006500
      6C003100010048004E0020003A00010048004E0001000D000A004C0061006200
      65006C00320001000A0E370E480E2D0E2D002A0E010E380E250E20003A000100
      4E0061006D00650020002D0020004C0061007300740020004E0061006D006500
      3A0001000D000A00630078004700720069006400440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E0034000100230E2B0E
      310E2A0E010001000D000A00630062005F007000720065007600690065007700
      0100140E390E010E480E2D0E190E1E0E340E210E1E0E4C0E010001000D000A00
      67005F006800650061006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0038000100270E310E190E170E350E480E
      2D0E2D0E010E010001000D000A00630078004700720069006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003600
      0100040E370E190E010001000D000A0063007800470072006900640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      35000100270E310E190E170E350E480E040E370E190E010001000D000A004C00
      6100620065006C0034000100040E370E190E400E070E340E190E410E250E490E
      270E010001000D000A004C006100620065006C0033000100220E310E070E440E
      210E480E040E370E190E400E070E340E190E010001000D000A00630062005F00
      730065006C006500630074000100170E2F004500010001000D000A0063007800
      42007500740074006F006E00310001001E0E340E210E1E0E4C0E040E370E190E
      210E310E140E080E330E010001000D000A0062005F0076006900650077000100
      2E002E002E00010001000D000A0062005F00730065006C006500630074000100
      040E490E190E2B0E320E010001000D000A0073007400480069006E0074007300
      5F0055006E00690063006F00640065000D000A005400660072006D0044006500
      70006F007300690074004C006900730074000100010001000D000A0067005F00
      68006500610064000100010001000D000A0067005F0064006500740061006900
      6C000100010001000D000A0063007800500061006700650043006F006E007400
      72006F006C0031000100010001000D000A006300780054006100620053006800
      65006500740031000100010001000D000A0062005F00630061006E0063006500
      6C000100010001000D000A0062005F007000720069006E0074005F0064006F00
      630075006D0065006E0074000100010001000D000A0062005F0063006C006F00
      730065000100010001000D000A0063007800500061006700650043006F006E00
      740072006F006C0032000100010001000D000A00630078005400610062005300
      680065006500740032000100010001000D000A004C006100620065006C003100
      0100010001000D000A004C006100620065006C0032000100010001000D000A00
      65005F0068006E005F006C006F00630061006C000100010001000D000A006500
      5F006E0061006D0065000100010001000D000A00630062005F00700072006500
      76006900650077000100010001000D000A004C006100620065006C0034000100
      010001000D000A005300680061007000650032000100010001000D000A004C00
      6100620065006C0033000100010001000D000A00530068006100700065003100
      0100010001000D000A00630062005F00730065006C0065006300740001000100
      01000D000A006300780042007500740074006F006E0031000100010001000D00
      0A0062005F0076006900650077000100010001000D000A0062005F0073006500
      6C006500630074000100010001000D000A007300740044006900730070006C00
      610079004C006100620065006C0073005F0055006E00690063006F0064006500
      0D000A007300740046006F006E00740073005F0055006E00690063006F006400
      65000D000A005400660072006D004400650070006F007300690074004C006900
      7300740001004D0053002000530061006E007300200053006500720069006600
      01004D0053002000530061006E00730020005300650072006900660001000D00
      0A00630078005300740079006C006500310001004D0053002000530061006E00
      730020005300650072006900660001005400610068006F006D00610001000D00
      0A0063007800430061006E00630065006C0001004D0053002000530061006E00
      730020005300650072006900660001005400610068006F006D00610001000D00
      0A00730074004D0075006C00740069004C0069006E00650073005F0055006E00
      690063006F00640065000D000A0065005F0068006E005F006C006F0063006100
      6C002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A0065005F006E00
      61006D0065002E00500072006F0070006500720074006900650073002E004C00
      6F006F006B00750070004900740065006D0073000100010001000D000A007300
      740044006C0067007300430061007000740069006F006E0073005F0055006E00
      690063006F00640065000D000A005700610072006E0069006E00670001005700
      610072006E0069006E006700010001000D000A004500720072006F0072000100
      4500720072006F007200010001000D000A0049006E0066006F0072006D006100
      740069006F006E00010049006E0066006F0072006D006100740069006F006E00
      010001000D000A0043006F006E006600690072006D00010043006F006E006600
      690072006D00010001000D000A00590065007300010026005900650073000100
      01000D000A004E006F00010026004E006F00010001000D000A004F004B000100
      4F004B00010001000D000A00430061006E00630065006C000100430061006E00
      630065006C00010001000D000A00410062006F00720074000100260041006200
      6F0072007400010001000D000A00520065007400720079000100260052006500
      740072007900010001000D000A00490067006E006F0072006500010026004900
      67006E006F0072006500010001000D000A0041006C006C000100260041006C00
      6C00010001000D000A004E006F00200054006F00200041006C006C0001004E00
      26006F00200074006F00200041006C006C00010001000D000A00590065007300
      200054006F00200041006C006C000100590065007300200074006F0020002600
      41006C006C00010001000D000A00480065006C00700001002600480065006C00
      7000010001000D000A007300740053007400720069006E00670073005F005500
      6E00690063006F00640065000D000A00730074004F0074006800650072005300
      7400720069006E00670073005F0055006E00690063006F00640065000D000A00
      5400660072006D004400650070006F007300690074004C006900730074002E00
      480065006C007000460069006C0065000100010001000D000A0067005F006800
      650061006400440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E0038002E0041006C007400650072006E00610074006500
      430061007000740069006F006E000100010001000D000A00730074004C006F00
      630061006C00650073005F0055006E00690063006F00640065000D000A007300
      740043006F006C006C0065006300740069006F006E0073005F0055006E006900
      63006F00640065000D000A007300740043006800610072005300650074007300
      5F0055006E00690063006F00640065000D000A005400660072006D0044006500
      70006F007300690074004C006900730074000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A006300780053007400
      79006C00650031000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A0063007800430061006E00630065006C000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      0D000A00}
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 344
    Top = 101
  end
  object cds_sum: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 512
    Top = 8
  end
end
