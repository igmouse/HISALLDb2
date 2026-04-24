object DocumentFNEXTRAFrm: TDocumentFNEXTRAFrm
  Left = 311
  Top = 69
  Caption = #3627#3609#3633#3591#3626#3639#3629#3626#3635#3588#3633#3597'(Extra)'
  ClientHeight = 512
  ClientWidth = 933
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  Scaled = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object g_head: TcxGrid
    Left = 0
    Top = 60
    Width = 933
    Height = 203
    Align = alTop
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ExplicitWidth = 771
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
        Caption = #3623#3633#3609#3607#3637#3656
        DataBinding.FieldName = 'fn_doc_date'
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object g_headDBTableView1Column1: TcxGridDBColumn
        Caption = 'LHN'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object g_headDBTableView1Column2: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_no'
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object g_headDBTableView1Column3: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'pb_rec_des'
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object g_headDBTableView1Column4: TcxGridDBColumn
        Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_des'
        HeaderAlignmentHorz = taCenter
        Width = 101
      end
      object g_headDBTableView1Column5: TcxGridDBColumn
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 233
        IsCaptionAssigned = True
      end
      object g_headDBTableView1Column6: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585
        DataBinding.FieldName = 'pb_user_now'
        HeaderAlignmentHorz = taCenter
        Width = 124
      end
      object g_headDBTableView1Column7: TcxGridDBColumn
        DataBinding.FieldName = 'fn_pay_sts'
        Visible = False
      end
    end
    object g_headLevel1: TcxGridLevel
      GridView = g_headDBTableView1
    end
  end
  object g_detail: TcxGrid
    Left = 0
    Top = 307
    Width = 933
    Height = 205
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ExplicitWidth = 771
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_detail
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_paid_amt'
          Column = cxGridDBTableView1Column3
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_disc_amt'
          Column = cxGridDBTableView1Column5
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.ContentOdd = cxStyle1
      object cxGridDBTableView1Column1: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656
        DataBinding.FieldName = 'fn_doc_date'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 69
      end
      object cxGridDBTableView1Column4: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_cd'
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object cxGridDBTableView1Column2: TcxGridDBColumn
        Caption = #3619#3634#3618#3585#3634#3619
        DataBinding.FieldName = 'fn_desthi'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 294
      end
      object cxGridDBTableView1Column3: TcxGridDBColumn
        Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_paid_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 109
      end
      object cxGridDBTableView1Column5: TcxGridDBColumn
        Caption = #3626#3656#3623#3609#3621#3604
        DataBinding.FieldName = 'fn_disc_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 263
    Width = 933
    Height = 44
    Align = alTop
    TabOrder = 2
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ExplicitWidth = 771
    ClientRectBottom = 44
    ClientRectRight = 933
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitWidth = 771
      object b_cancel: TcxButton
        Left = 8
        Top = 9
        Width = 75
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
        OnClick = b_cancelClick
      end
      object b_print_document: TcxButton
        Left = 583
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3626#3635#3588#3633#3597
        LookAndFeel.Kind = lfOffice11
        TabOrder = 1
        OnClick = b_print_documentClick
      end
      object b_close: TcxButton
        Left = 694
        Top = 9
        Width = 75
        Height = 25
        Cancel = True
        Caption = #3611#3636#3604
        LookAndFeel.Kind = lfOffice11
        ModalResult = 2
        TabOrder = 2
      end
      object b_cancelall: TcxButton
        Left = 185
        Top = 6
        Width = 93
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585#3607#3633#3657#3591#3627#3617#3604
        LookAndFeel.Kind = lfOffice11
        TabOrder = 3
        TabStop = False
        Visible = False
        OnClick = b_cancelallClick
      end
      object cb_preview: TcxCheckBox
        Left = 503
        Top = 11
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 4
        Transparent = True
        Width = 75
      end
      object cb_thai_eng: TcxCheckBox
        Left = 455
        Top = 11
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 5
        Transparent = True
        Width = 44
      end
      object cbCheck: TcxCheckBox
        Left = 776
        Top = 11
        Caption = #3614#3636#3617#3614#3660#3651#3610#3629#3609#3640#3650#3617#3607#3609#3610#3633#3605#3619
        TabOrder = 6
        Width = 121
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 933
    Height = 60
    Align = alTop
    TabOrder = 3
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ExplicitWidth = 771
    ClientRectBottom = 60
    ClientRectRight = 933
    ClientRectTop = 0
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      ExplicitWidth = 771
      object Label1: TLabel
        Left = 38
        Top = 11
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 19
        Top = 33
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' :'
        Transparent = True
      end
      object e_hn: TcxTextEdit
        Left = 62
        Top = 8
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Text = 'e_hn'
        Width = 121
      end
      object e_name: TcxTextEdit
        Left = 62
        Top = 31
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Text = 'cxTextEdit1'
        Width = 234
      end
    end
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 150
    Top = 97
  end
  object ds_head: TDataSource
    DataSet = cds_head
    Left = 223
    Top = 102
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 104
    Top = 260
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
      640065000D000A00540044006F00630075006D0065006E00740046004E004500
      5800540052004100460072006D0001002B0E190E310E070E2A0E370E2D0E2A0E
      330E040E310E0D0E28004500780074007200610029000100460049004E002000
      44006F00630075006D0065006E00740001000D000A0062005F00630061006E00
      630065006C000100220E010E400E250E340E010E0100430061006E0063006500
      6C0001000D000A0062005F0063006C006F007300650001001B0E340E140E0100
      43006C006F007300650001000D000A0062005F007000720069006E0074005F00
      64006F00630075006D0065006E00740001001E0E340E210E1E0E4C0E400E2D0E
      010E2A0E320E230E2A0E330E040E310E0D0E01005000720069006E0074002000
      460049004E00200044006F00630001000D000A00630078004700720069006400
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0031000100270E310E190E170E350E480E010044006100740065000100
      0D000A00630078004700720069006400440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0032000100230E320E220E010E
      320E230E01004C0069007300740001000D000A00630078004700720069006400
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0033000100080E330E190E270E190E400E070E340E190E010041006D00
      6F0075006E00740020006F00660020005000610079006D0065006E0074000100
      0D000A006300780047007200690064004C006500760065006C00310001000100
      01000D000A006300780054006100620053006800650065007400310001006300
      7800540061006200530068006500650074003100010001000D000A0063007800
      5400610062005300680065006500740032000100630078005400610062005300
      68006500650074003200010001000D000A0067005F0068006500610064004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E00310001004C0048004E00010048004E0001000D000A0067005F0068006500
      61006400440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E0032000100400E250E020E170E350E480E400E2D0E010E2A0E
      320E230E010044006F00630020004E006F0001000D000A0067005F0068006500
      61006400440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E00330001002A0E160E320E190E300E01005300740061007400
      7500730001000D000A0067005F00680065006100640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E00340001001B0E
      230E300E400E200E170E400E2D0E010E2A0E320E230E010044006F0063002000
      540079007000650001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003500
      0100010041005200200043006F006D00700061006E00790001000D000A006700
      5F006800650061006400440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E00360001001C0E390E490E1A0E310E190E170E
      360E010E0100550073006500720001000D000A0067005F006800650061006400
      4C006500760065006C0031000100010001000D000A004C006100620065006C00
      3100010048004E0020003A00010048004E0001000D000A004C00610062006500
      6C00320001000A0E370E480E2D0E2D002A0E010E380E250E20003A0001004E00
      61006D00650020002D0020004C0061007300740020004E0061006D0065003A00
      01000D000A0067005F006800650061006400440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E003700010066006E005F00
      7000610079005F00730074007300010001000D000A0062005F00630061006E00
      630065006C0061006C006C000100220E010E400E250E340E010E170E310E490E
      070E2B0E210E140E010001000D000A0063007800470072006900640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      34000100230E2B0E310E2A0E010E320E230E400E070E340E190E010001000D00
      0A00630078004700720069006400440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E00350001002A0E480E270E190E250E
      140E010001000D000A00630062005F0070007200650076006900650077000100
      140E390E010E480E2D0E190E1E0E340E210E1E0E4C0E010001000D000A006700
      5F006800650061006400440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E0038000100270E310E190E170E350E480E0100
      01000D000A00630062005F0074006800610069005F0065006E0067000100170E
      2F004500010001000D000A0073007400480069006E00740073005F0055006E00
      690063006F00640065000D000A00540044006F00630075006D0065006E007400
      46004E0045005800540052004100460072006D000100010001000D000A006700
      5F0068006500610064000100010001000D000A0067005F006400650074006100
      69006C000100010001000D000A0063007800500061006700650043006F006E00
      740072006F006C0031000100010001000D000A00630078005400610062005300
      680065006500740031000100010001000D000A0062005F00630061006E006300
      65006C000100010001000D000A0062005F007000720069006E0074005F006400
      6F00630075006D0065006E0074000100010001000D000A0062005F0063006C00
      6F00730065000100010001000D000A0063007800500061006700650043006F00
      6E00740072006F006C0032000100010001000D000A0063007800540061006200
      5300680065006500740032000100010001000D000A004C006100620065006C00
      31000100010001000D000A004C006100620065006C0032000100010001000D00
      0A0065005F0068006E000100010001000D000A0065005F006E0061006D006500
      0100010001000D000A0062005F00630061006E00630065006C0061006C006C00
      0100010001000D000A00630062005F0070007200650076006900650077000100
      010001000D000A00630062005F0074006800610069005F0065006E0067000100
      010001000D000A007300740044006900730070006C00610079004C0061006200
      65006C0073005F0055006E00690063006F00640065000D000A00730074004600
      6F006E00740073005F0055006E00690063006F00640065000D000A0054004400
      6F00630075006D0065006E00740046004E004500580054005200410046007200
      6D0001004D0053002000530061006E0073002000530065007200690066000100
      4D0053002000530061006E00730020005300650072006900660001000D000A00
      630078005300740079006C006500310001004D0053002000530061006E007300
      20005300650072006900660001005400610068006F006D00610001000D000A00
      63007800430061006E00630065006C0001004D0053002000530061006E007300
      20005300650072006900660001005400610068006F006D00610001000D000A00
      730074004D0075006C00740069004C0069006E00650073005F0055006E006900
      63006F00640065000D000A0065005F0068006E002E00500072006F0070006500
      720074006900650073002E004C006F006F006B00750070004900740065006D00
      73000100010001000D000A0065005F006E0061006D0065002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A007300740044006C006700730043006100
      7000740069006F006E0073005F0055006E00690063006F00640065000D000A00
      5700610072006E0069006E00670001005700610072006E0069006E0067000100
      01000D000A004500720072006F00720001004500720072006F00720001000100
      0D000A0049006E0066006F0072006D006100740069006F006E00010049006E00
      66006F0072006D006100740069006F006E00010001000D000A0043006F006E00
      6600690072006D00010043006F006E006600690072006D00010001000D000A00
      59006500730001002600590065007300010001000D000A004E006F0001002600
      4E006F00010001000D000A004F004B0001004F004B00010001000D000A004300
      61006E00630065006C000100430061006E00630065006C00010001000D000A00
      410062006F007200740001002600410062006F0072007400010001000D000A00
      520065007400720079000100260052006500740072007900010001000D000A00
      490067006E006F007200650001002600490067006E006F007200650001000100
      0D000A0041006C006C000100260041006C006C00010001000D000A004E006F00
      200054006F00200041006C006C0001004E0026006F00200074006F0020004100
      6C006C00010001000D000A00590065007300200054006F00200041006C006C00
      0100590065007300200074006F002000260041006C006C00010001000D000A00
      480065006C00700001002600480065006C007000010001000D000A0073007400
      53007400720069006E00670073005F0055006E00690063006F00640065000D00
      0A00730074004F00740068006500720053007400720069006E00670073005F00
      55006E00690063006F00640065000D000A00540044006F00630075006D006500
      6E00740046004E0045005800540052004100460072006D002E00480065006C00
      7000460069006C0065000100010001000D000A0067005F006800650061006400
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0038002E0041006C007400650072006E00610074006500430061007000
      740069006F006E000100010001000D000A00730074004C006F00630061006C00
      650073005F0055006E00690063006F00640065000D000A007300740043006F00
      6C006C0065006300740069006F006E0073005F0055006E00690063006F006400
      65000D000A0073007400430068006100720053006500740073005F0055006E00
      690063006F00640065000D000A00540044006F00630075006D0065006E007400
      46004E0045005800540052004100460072006D00010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A00630078005300
      740079006C00650031000100440045004600410055004C0054005F0043004800
      410052005300450054000100440045004600410055004C0054005F0043004800
      4100520053004500540001000D000A0063007800430061006E00630065006C00
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A00}
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 344
    Top = 101
  end
  object cds_sum: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 403
    Top = 143
  end
  object ClientDataSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 473
    Top = 145
  end
end
