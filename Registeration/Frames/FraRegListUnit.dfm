object FraRegList: TFraRegList
  Left = 0
  Top = 0
  Width = 451
  Height = 304
  Align = alClient
  TabOrder = 0
  object g_reglist: TcxGrid
    Left = 0
    Top = 66
    Width = 451
    Height = 81
    Align = alClient
    TabOrder = 0
    LookAndFeel.NativeStyle = False
    object g_reglistDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_reg_h
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Indicator = True
      object g_reglistDBTableView1PB_CMP_DES: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607
        DataBinding.FieldName = 'PB_CMP_DES'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object g_reglistDBTableView1OP_VT_DATE: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3617#3634#3619#3633#3585#3625#3634
        DataBinding.FieldName = 'OP_VT_DATEtime'
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object g_reglistDBTableView1VN: TcxGridDBColumn
        Caption = #3621#3635#3604#3633#3610#3607#3637#3656
        DataBinding.FieldName = 'op_vt_no'
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object g_reglistDBTableView1OP_HN_LOCAL: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'OP_HN_LOCAL'
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object g_reglistDBTableView1PTNAME: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621' '#3612#3641#3657#3611#3656#3623#3618
        DataBinding.FieldName = 'PTNAME'
        HeaderAlignmentHorz = taCenter
        Width = 217
      end
      object g_reglistDBTableView1Column1: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585#3588#3609#3649#3619#3585
        DataBinding.FieldName = 'pb_user_create'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object g_reglistDBTableView1Column2: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585#3588#3609#3626#3640#3604#3607#3657#3634#3618
        DataBinding.FieldName = 'pb_user_now'
        HeaderAlignmentHorz = taCenter
        Width = 108
      end
    end
    object g_reglistLevel1: TcxGridLevel
      GridView = g_reglistDBTableView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 451
    Height = 66
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = ts_control
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 66
    ClientRectRight = 451
    ClientRectTop = 0
    object ts_control: TcxTabSheet
      Caption = 'a'
      ImageIndex = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label54: TLabel
        Left = 17
        Top = 11
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label32: TLabel
        Left = 20
        Top = 37
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label11: TLabel
        Left = 187
        Top = 36
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = #3609#3634#3617#3626#3585#3640#3621' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label1: TLabel
        Left = 202
        Top = 10
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'GHN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object e_local_hn: TcxTextEdit
        Tag = 2
        Left = 42
        Top = 8
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 0
        OnKeyDown = e_local_hnKeyDown
        Width = 123
      end
      object e_name: TcxTextEdit
        Tag = 2
        Left = 42
        Top = 33
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 2
        OnKeyDown = e_local_hnKeyDown
        Width = 123
      end
      object e_surname: TcxTextEdit
        Tag = 2
        Left = 235
        Top = 33
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 3
        OnKeyDown = e_local_hnKeyDown
        Width = 123
      end
      object b_search: TcxButton
        Left = 365
        Top = 32
        Width = 89
        Height = 23
        Action = at_search
        TabOrder = 4
      end
      object b_clear: TcxButton
        Left = 457
        Top = 32
        Width = 89
        Height = 23
        Action = at_clear
        TabOrder = 5
      end
      object e_hn: TcxTextEdit
        Tag = 2
        Left = 235
        Top = 7
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 1
        OnKeyDown = e_local_hnKeyDown
        Width = 123
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 147
    Width = 451
    Height = 157
    Align = alBottom
    TabOrder = 2
    LookAndFeel.NativeStyle = False
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_reg_d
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
      object cxGridDBop_asgn_date: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3629#3629#3585#3651#3610#3618#3634
        DataBinding.FieldName = 'op_asgn_datetime'
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object cxGridDBop_asgn_no: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
        DataBinding.FieldName = 'op_asgn_no'
        HeaderAlignmentHorz = taCenter
      end
      object cxGridDBDepart: TcxGridDBColumn
        Caption = #3626#3634#3586#3634
        DataBinding.FieldName = 'pb_sec_des'
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object cxGridDBColumn5: TcxGridDBColumn
        Caption = #3649#3612#3609#3585
        DataBinding.FieldName = 'pb_dep_des'
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object cxGridDBTableView1Column2: TcxGridDBColumn
        Caption = #3585#3634#3619#3651#3594#3657#3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'fn_pay_des'
        HeaderAlignmentHorz = taCenter
        Width = 126
      end
      object cxGridDBTableView1Column1: TcxGridDBColumn
        Caption = #3629#3634#3585#3634#3619#3648#3610#3639#3657#3629#3591#3605#3657#3609
        DataBinding.FieldName = 'op_chief'
        HeaderAlignmentHorz = taCenter
        Width = 237
      end
      object cxGridDBColumn6: TcxGridDBColumn
        Caption = #3649#3614#3607#3618#3660#3607#3637#3656#3605#3619#3623#3592
        DataBinding.FieldName = 'dr_name'
        HeaderAlignmentHorz = taCenter
        Width = 217
      end
      object cxGridDBTableView1Column3: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585#3588#3609#3649#3619#3585
        DataBinding.FieldName = 'pb_user_create'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object cxGridDBTableView1Column4: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585#3588#3609#3626#3640#3604#3607#3657#3634#3618
        DataBinding.FieldName = 'pb_user_now'
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object al_reglist: TActionList
    Left = 207
    Top = 160
    object at_search: TAction
      Caption = #3588#3657#3609#3627#3634'(Enter)'
      ShortCut = 13
      OnExecute = at_searchExecute
    end
    object at_clear: TAction
      Caption = #3621#3657#3634#3591#3588#3656#3634'(F12)'
      ShortCut = 123
    end
  end
  object cds_reg_h: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from reg_list '
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_reg_hAfterScroll
    Left = 120
    Top = 220
  end
  object ds_reg_h: TDataSource
    DataSet = cds_reg_h
    Left = 194
    Top = 219
  end
  object cds: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 119
    Top = 161
  end
  object cds_reg_d: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from reg_list '
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 120
    Top = 274
  end
  object ds_reg_d: TDataSource
    DataSet = cds_reg_d
    Left = 189
    Top = 280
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
    Left = 258
    Top = 148
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A0067005F007200650067006C00690073007400440042005400
      610062006C00650056006900650077003100500042005F0043004D0050005F00
      44004500530001001A0E230E340E290E310E170E010001000D000A0067005F00
      7200650067006C00690073007400440042005400610062006C00650056006900
      6500770031004F0050005F00560054005F0044004100540045000100270E310E
      190E170E350E480E210E320E230E310E010E290E320E010001000D000A006700
      5F007200650067006C00690073007400440042005400610062006C0065005600
      690065007700310056004E000100250E330E140E310E1A0E170E350E480E0100
      01000D000A0067005F007200650067006C006900730074004400420054006100
      62006C006500560069006500770031004F0050005F0048004E005F004C004F00
      430041004C00010048004E00010001000D000A0067005F007200650067006C00
      690073007400440042005400610062006C006500560069006500770031005000
      54004E0041004D00450001000A0E370E480E2D0E2D00190E320E210E2A0E010E
      380E250E20001C0E390E490E1B0E480E270E220E010001000D000A0067005F00
      7200650067006C00690073007400440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E00310001001C0E390E490E1A0E310E
      190E170E360E010E040E190E410E230E010E010001000D000A0067005F007200
      650067006C00690073007400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E00320001001C0E390E490E1A0E310E190E
      170E360E010E040E190E2A0E380E140E170E490E320E220E010001000D000A00
      67005F007200650067006C006900730074004C006500760065006C0031000100
      010001000D000A00740073005F0063006F006E00740072006F006C0001007400
      73005F0063006F006E00740072006F006C00010001000D000A004C0061006200
      65006C0035003400010048004E0020003A00010001000D000A004C0061006200
      65006C003300320001000A0E370E480E2D0E20003A00010001000D000A004C00
      6100620065006C00310031000100190E320E210E2A0E010E380E250E20003A00
      010001000D000A00630078004700720069006400440042006F0070005F006100
      730067006E005F0064006100740065000100270E310E190E170E350E480E2D0E
      2D0E010E430E1A0E220E320E010001000D000A00630078004700720069006400
      440042006F0070005F006100730067006E005F006E006F000100400E250E020E
      170E350E480E430E1A0E220E320E010001000D000A0063007800470072006900
      64004400420044006500700061007200740001002A0E320E020E320E01000100
      0D000A006300780047007200690064004400420043006F006C0075006D006E00
      35000100410E1C0E190E010E010001000D000A00630078004700720069006400
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0032000100010E320E230E430E0A0E490E2A0E340E170E180E340E4C0E
      010001000D000A00630078004700720069006400440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E00310001002D0E320E
      010E320E230E400E1A0E370E490E2D0E070E150E490E190E010001000D000A00
      6300780047007200690064004400420043006F006C0075006D006E0036000100
      410E1E0E170E220E4C0E170E350E480E150E230E270E080E010001000D000A00
      630078004700720069006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E00330001001C0E390E490E1A0E310E190E
      170E360E010E040E190E410E230E010E010001000D000A006300780047007200
      69006400440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E00340001001C0E390E490E1A0E310E190E170E360E010E040E
      190E2A0E380E140E170E490E320E220E010001000D000A006300780047007200
      690064004C006500760065006C0031000100010001000D000A00610074005F00
      7300650061007200630068000100040E490E190E2B0E320E280045006E007400
      650072002900010001000D000A00610074005F0063006C006500610072000100
      250E490E320E070E040E480E320E28004600310032002900010001000D000A00
      73007400480069006E00740073005F0055006E00690063006F00640065000D00
      0A0054004600720061005200650067004C006900730074000100010001000D00
      0A0067005F007200650067006C006900730074000100010001000D000A006300
      7800500061006700650043006F006E00740072006F006C003100010001000100
      0D000A00740073005F0063006F006E00740072006F006C000100010001000D00
      0A004C006100620065006C00350034000100010001000D000A004C0061006200
      65006C00330032000100010001000D000A004C006100620065006C0031003100
      0100010001000D000A0065005F006C006F00630061006C005F0068006E000100
      010001000D000A0065005F006E0061006D0065000100010001000D000A006500
      5F007300750072006E0061006D0065000100010001000D000A00630078004700
      72006900640031000100010001000D000A00610074005F007300650061007200
      630068000100010001000D000A00610074005F0063006C006500610072000100
      010001000D000A007300740044006900730070006C00610079004C0061006200
      65006C0073005F0055006E00690063006F00640065000D000A00730074004600
      6F006E00740073005F0055006E00690063006F00640065000D000A0054004600
      720061005200650067004C0069007300740001004D0053002000530061006E00
      730020005300650072006900660001005400610068006F006D00610001000D00
      0A004C006100620065006C003500340001004D0053002000530061006E007300
      20005300650072006900660001005400610068006F006D00610001000D000A00
      4C006100620065006C003300320001004D0053002000530061006E0073002000
      5300650072006900660001005400610068006F006D00610001000D000A004C00
      6100620065006C003100310001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A0073007400
      4D0075006C00740069004C0069006E00650073005F0055006E00690063006F00
      640065000D000A0065005F006C006F00630061006C005F0068006E002E005000
      72006F0070006500720074006900650073002E004C006F006F006B0075007000
      4900740065006D0073000100010001000D000A0065005F006E0061006D006500
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0073007500
      72006E0061006D0065002E00500072006F007000650072007400690065007300
      2E004C006F006F006B00750070004900740065006D0073000100010001000D00
      0A007300740044006C0067007300430061007000740069006F006E0073005F00
      55006E00690063006F00640065000D000A005700610072006E0069006E006700
      01005700610072006E0069006E006700010001000D000A004500720072006F00
      720001004500720072006F007200010001000D000A0049006E0066006F007200
      6D006100740069006F006E00010049006E0066006F0072006D00610074006900
      6F006E00010001000D000A0043006F006E006600690072006D00010043006F00
      6E006600690072006D00010001000D000A005900650073000100260059006500
      7300010001000D000A004E006F00010026004E006F00010001000D000A004F00
      4B0001004F004B00010001000D000A00430061006E00630065006C0001004300
      61006E00630065006C00010001000D000A00410062006F007200740001002600
      410062006F0072007400010001000D000A005200650074007200790001002600
      52006500740072007900010001000D000A00490067006E006F00720065000100
      2600490067006E006F0072006500010001000D000A0041006C006C0001002600
      41006C006C00010001000D000A004E006F00200054006F00200041006C006C00
      01004E0026006F00200074006F00200041006C006C00010001000D000A005900
      65007300200054006F00200041006C006C000100590065007300200074006F00
      2000260041006C006C00010001000D000A00480065006C007000010026004800
      65006C007000010001000D000A007300740053007400720069006E0067007300
      5F0055006E00690063006F00640065000D000A00730074004F00740068006500
      720053007400720069006E00670073005F0055006E00690063006F0064006500
      0D000A0067005F007200650067006C0069007300740044004200540061006200
      6C00650056006900650077003100500042005F0043004D0050005F0044004500
      53002E0041006C007400650072006E0061007400650043006100700074006900
      6F006E000100010001000D000A00730074004C006F00630061006C0065007300
      5F0055006E00690063006F00640065000D000A007300740043006F006C006C00
      65006300740069006F006E0073005F0055006E00690063006F00640065000D00
      0A0073007400430068006100720053006500740073005F0055006E0069006300
      6F00640065000D000A0054004600720061005200650067004C00690073007400
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004C006100620065006C0035003400010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A004C0061006200
      65006C00330032000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A004C006100620065006C003100310001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A00}
  end
end
