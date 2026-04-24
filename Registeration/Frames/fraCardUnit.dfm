object fraCard: TfraCard
  Left = 0
  Top = 0
  Width = 451
  Height = 304
  Align = alClient
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 451
    Height = 89
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 130
      Top = 9
      Width = 27
      Height = 13
      Caption = #3623#3633#3609#3607#3637#3656' :'
    end
    object Label2: TLabel
      Left = 293
      Top = 11
      Width = 18
      Height = 13
      Caption = #3606#3638#3591' :'
    end
    object Label3: TLabel
      Left = 134
      Top = 34
      Width = 21
      Height = 13
      Caption = 'HN :'
    end
    object Label4: TLabel
      Left = 290
      Top = 35
      Width = 21
      Height = 13
      Caption = 'AN :'
    end
    object Shape1: TShape
      Left = 10
      Top = 63
      Width = 16
      Height = 16
      Brush.Color = clTeal
    end
    object Label5: TLabel
      Left = 33
      Top = 65
      Width = 55
      Height = 13
      Caption = #3611#3636#3604#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
    end
    object de_vt_date: TcxDateEdit
      Left = 161
      Top = 6
      Properties.SaveTime = False
      Properties.ShowTime = False
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 121
    end
    object b_search: TcxButton
      Left = 439
      Top = 6
      Width = 75
      Height = 21
      Action = at_search
      TabOrder = 1
    end
    object b_select_all: TcxButton
      Left = 108
      Top = 59
      Width = 84
      Height = 23
      Action = at_select_all
      TabOrder = 2
    end
    object de_vt_todate: TcxDateEdit
      Left = 316
      Top = 6
      Properties.SaveTime = False
      Properties.ShowTime = False
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 3
      Width = 121
    end
    object cb_select: TcxCheckBox
      Left = 6
      Top = 6
      Caption = #3588#3657#3609#3627#3634#3605#3634#3617#3623#3633#3609#3607#3637#3656
      State = cbsChecked
      TabOrder = 4
      Visible = False
      Width = 93
    end
    object e_op_lhn: TcxTextEdit
      Left = 161
      Top = 31
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 5
      Width = 121
    end
    object e_ip_an: TcxTextEdit
      Left = 316
      Top = 31
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 6
      Width = 121
    end
    object cb_option: TcxComboBox
      Left = 9
      Top = 31
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        #3607#3633#3657#3591#3627#3617#3604
        #3611#3636#3604#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618)
      Properties.MaxLength = 0
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 7
      Text = #3607#3633#3657#3591#3627#3617#3604
      Width = 107
    end
    object b_disselect: TcxButton
      Left = 196
      Top = 59
      Width = 84
      Height = 23
      Action = at_disselect_all
      TabOrder = 8
    end
    object cxButton1: TcxButton
      Left = 306
      Top = 59
      Width = 84
      Height = 23
      Action = at_receive_card
      TabOrder = 9
    end
  end
  object g_card: TcxGrid
    Left = 0
    Top = 89
    Width = 451
    Height = 215
    Align = alClient
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    object g_cardDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_card
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object g_cardDBTableView1Column1: TcxGridDBColumn
        DataBinding.FieldName = 'sts'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ValueChecked = 'F'
        Properties.ValueGrayed = ''
        Properties.ValueUnchecked = 'T'
        HeaderAlignmentHorz = taCenter
        Width = 48
        IsCaptionAssigned = True
      end
      object g_cardDBTableView1Column5: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3617#3634#3614#3610#3649#3614#3607#3618#3660
        DataBinding.FieldName = 'op_vt_date'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 99
      end
      object g_cardDBTableView1Column9: TcxGridDBColumn
        Caption = #3648#3623#3621#3634
        DataBinding.FieldName = 'op_asgn_time'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object g_cardDBTableView1Column2: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 107
      end
      object g_cardDBTableView1Column8: TcxGridDBColumn
        Caption = 'AN'
        DataBinding.FieldName = 'ip_an'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 103
      end
      object g_cardDBTableView1Column3: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621
        DataBinding.FieldName = 'ptname'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 212
      end
      object g_cardDBTableView1Column4: TcxGridDBColumn
        Caption = #3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'fn_pay_des'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 127
      end
      object g_cardDBTableView1Column6: TcxGridDBColumn
        DataBinding.FieldName = 'op_asgn_fn_sts'
        Visible = False
        Options.Editing = False
        Width = 105
      end
      object g_cardDBTableView1Column7: TcxGridDBColumn
        Caption = #3649#3612#3609#3585
        DataBinding.FieldName = 'pb_dep_des'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 150
      end
    end
    object g_cardLevel1: TcxGridLevel
      GridView = g_cardDBTableView1
    end
  end
  object al_card: TActionList
    Left = 168
    Top = 181
    object at_search: TAction
      Caption = #3588#3657#3609#3627#3634
      OnExecute = at_searchExecute
    end
    object at_select_all: TAction
      Caption = 'Select All'
      OnExecute = at_select_allExecute
    end
    object at_disselect_all: TAction
      Caption = 'Disselect All'
      OnExecute = at_disselect_allExecute
    end
    object at_receive_card: TAction
      Caption = #3619#3633#3610#3610#3633#3605#3619#3588#3639#3609
      OnExecute = at_receive_cardExecute
    end
  end
  object cds_card: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 80
    Top = 121
  end
  object ds_card: TDataSource
    DataSet = cds_card
    Left = 173
    Top = 124
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 82
    Top = 179
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 101
    Top = 278
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clTeal
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      TextColor = clWhite
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 11206570
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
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
    Left = 267
    Top = 185
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A004C006100620065006C0031000100270E310E190E170E350E
      480E20003A00010001000D000A004C006100620065006C0032000100160E360E
      070E20003A00010001000D000A004C006100620065006C003300010048004E00
      20003A00010001000D000A004C006100620065006C003400010041004E002000
      3A00010001000D000A004C006100620065006C00350001001B0E340E140E040E
      480E320E430E0A0E490E080E480E320E220E010001000D000A00630062005F00
      730065006C006500630074000100040E490E190E2B0E320E150E320E210E270E
      310E190E170E350E480E010001000D000A0067005F0063006100720064004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E0035000100270E310E190E170E350E480E210E320E1E0E1A0E410E1E0E170E
      220E4C0E010001000D000A0067005F0063006100720064004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0039000100
      400E270E250E320E010001000D000A0067005F00630061007200640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      3200010048004E00010001000D000A0067005F00630061007200640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      3800010041004E00010001000D000A0067005F00630061007200640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      330001000A0E370E480E2D0E2D002A0E010E380E250E010001000D000A006700
      5F006300610072006400440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E00340001002A0E340E170E180E340E4C0E0100
      01000D000A0067005F006300610072006400440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E00360001006F0070005F00
      6100730067006E005F0066006E005F00730074007300010001000D000A006700
      5F006300610072006400440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E0037000100410E1C0E190E010E010001000D00
      0A00610074005F007300650061007200630068000100040E490E190E2B0E320E
      010001000D000A00610074005F00730065006C006500630074005F0061006C00
      6C000100530065006C00650063007400200041006C006C00010001000D000A00
      610074005F00640069007300730065006C006500630074005F0061006C006C00
      0100440069007300730065006C00650063007400200041006C006C0001000100
      0D000A00610074005F0072006500630065006900760065005F00630061007200
      64000100230E310E1A0E1A0E310E150E230E040E370E190E010001000D000A00
      73007400480069006E00740073005F0055006E00690063006F00640065000D00
      0A007300740044006900730070006C00610079004C006100620065006C007300
      5F0055006E00690063006F00640065000D000A007300740046006F006E007400
      73005F0055006E00690063006F00640065000D000A0054006600720061004300
      61007200640001005400610068006F006D00610001005400610068006F006D00
      61000D000A00630078005300740079006C006500310001004D00530020005300
      61006E00730020005300650072006900660001005400610068006F006D006100
      0D000A00630078005300740079006C006500320001005400610068006F006D00
      610001005400610068006F006D0061000D000A00730074004D0075006C007400
      69004C0069006E00650073005F0055006E00690063006F00640065000D000A00
      630062005F006F007000740069006F006E002E00500072006F00700065007200
      74006900650073002E004900740065006D0073000100170E310E490E070E2B0E
      210E140E2C001B0E340E140E040E480E320E430E0A0E490E080E480E320E220E
      010001000D000A007300740044006C0067007300430061007000740069006F00
      6E0073005F0055006E00690063006F00640065000D000A005700610072006E00
      69006E00670001005700610072006E0069006E006700010001000D000A004500
      720072006F00720001004500720072006F007200010001000D000A0049006E00
      66006F0072006D006100740069006F006E00010049006E0066006F0072006D00
      6100740069006F006E00010001000D000A0043006F006E006600690072006D00
      010043006F006E006600690072006D00010001000D000A005900650073000100
      2600590065007300010001000D000A004E006F00010026004E006F0001000100
      0D000A004F004B0001004F004B00010001000D000A00430061006E0063006500
      6C000100430061006E00630065006C00010001000D000A00410062006F007200
      740001002600410062006F0072007400010001000D000A005200650074007200
      79000100260052006500740072007900010001000D000A00490067006E006F00
      7200650001002600490067006E006F0072006500010001000D000A0041006C00
      6C000100260041006C006C00010001000D000A004E006F00200054006F002000
      41006C006C0001004E0026006F00200074006F00200041006C006C0001000100
      0D000A00590065007300200054006F00200041006C006C000100590065007300
      200074006F002000260041006C006C00010001000D000A00480065006C007000
      01002600480065006C007000010001000D000A00730074005300740072006900
      6E00670073005F0055006E00690063006F00640065000D000A00730074004F00
      740068006500720053007400720069006E00670073005F0055006E0069006300
      6F00640065000D000A00630062005F00730065006C006500630074002E005000
      72006F0070006500720074006900650073002E0044006900730070006C006100
      790043006800650063006B006500640001005400720075006500010001000D00
      0A00630062005F00730065006C006500630074002E00500072006F0070006500
      720074006900650073002E0044006900730070006C006100790055006E006300
      6800650063006B00650064000100460061006C0073006500010001000D000A00
      630062005F006F007000740069006F006E002E0054006500780074000100170E
      310E490E070E2B0E210E140E010001000D000A0067005F006300610072006400
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0031002E00500072006F0070006500720074006900650073002E004400
      6900730070006C006100790043006800650063006B0065006400010054007200
      75006500010001000D000A0067005F0063006100720064004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0031002E00
      500072006F0070006500720074006900650073002E0044006900730070006C00
      6100790055006E0063006800650063006B00650064000100460061006C007300
      6500010001000D000A0067005F00630061007200640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E0031002E005000
      72006F00700065007200740069006500730043006C006100730073004E006100
      6D006500010054006300780043006800650063006B0042006F00780050007200
      6F007000650072007400690065007300010001000D000A006300640073005F00
      63006100720064002E00500072006F00760069006400650072004E0061006D00
      650001006400730070005F0063006D006400010001000D000A00630064007300
      5F007500700064006100740065002E00500072006F0076006900640065007200
      4E0061006D00650001006400730070005F0063006D006400010001000D000A00
      730074004C006F00630061006C00650073005F0055006E00690063006F006400
      65000D000A007300740043006F006C006C0065006300740069006F006E007300
      5F0055006E00690063006F00640065000D000A00730074004300680061007200
      53006500740073005F0055006E00690063006F00640065000D000A0054006600
      7200610043006100720064000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      4800410052005300450054000D000A00630078005300740079006C0065003100
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      0D000A00630078005300740079006C0065003200010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F0043004800410052005300450054000D000A00}
  end
end
