object DocumentFNOPDFrm: TDocumentFNOPDFrm
  Left = 237
  Top = 78
  Caption = '\'
  ClientHeight = 609
  ClientWidth = 1298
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
    Width = 1298
    Height = 203
    Align = alTop
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object g_headDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      OnCellDblClick = g_headDBTableView1CellDblClick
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
      Styles.OnGetContentStyle = g_headDBTableView1StylesGetContentStyle
      object g_headDBTableView1Column1: TcxGridDBColumn
        Caption = 'LHN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object g_headDBTableView1Column8: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3629#3629#3585
        DataBinding.FieldName = 'fn_doc_date'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 83
      end
      object g_headDBTableView1Column9: TcxGridDBColumn
        Caption = 'VN'
        DataBinding.FieldName = 'op_vt_no'
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object g_headDBTableView1Column10: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656' VN'
        DataBinding.FieldName = 'op_vt_date'
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object g_headDBTableView1Column11: TcxGridDBColumn
        Caption = 'PN'
        DataBinding.FieldName = 'op_asgn_no'
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object g_headDBTableView1Column12: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656' PN'
        DataBinding.FieldName = 'op_asgn_date'
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object g_headDBTableView1Column2: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_no'
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object g_headDBTableView1Column13: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619#3592#3634#3585#3648#3621#3656#3617
        DataBinding.FieldName = 'fn_doc_no_paper'
        HeaderAlignmentHorz = taCenter
        Width = 112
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
        Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657
        DataBinding.FieldName = 'ar_name'
        HeaderAlignmentHorz = taCenter
        Width = 233
      end
      object g_headDBTableView1Column6: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585
        DataBinding.FieldName = 'now_name'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object g_headDBTableView1Column7: TcxGridDBColumn
        DataBinding.FieldName = 'fn_pay_sts'
        Visible = False
      end
      object g_headDBTableView1Column15: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'paid'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
      end
      object g_headDBTableView1Column14: TcxGridDBColumn
        Caption = 'Note'
        DataBinding.FieldName = 'fn_remark'
        HeaderAlignmentHorz = taCenter
      end
    end
    object g_headLevel1: TcxGridLevel
      GridView = g_headDBTableView1
    end
  end
  object g_detail: TcxGrid
    Left = 0
    Top = 307
    Width = 1298
    Height = 302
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
        Width = 82
      end
      object cxGridDBTableView1Column2: TcxGridDBColumn
        Caption = #3619#3634#3618#3585#3634#3619
        DataBinding.FieldName = 'fn_desthi'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 284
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
    Width = 1298
    Height = 44
    Align = alTop
    TabOrder = 2
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 44
    ClientRectRight = 1298
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object b_cancel: TcxButton
        Left = 10
        Top = 9
        Width = 75
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
        OnClick = b_cancelClick
      end
      object b_print_document: TcxButton
        Left = 914
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3626#3635#3588#3633#3597
        LookAndFeel.Kind = lfOffice11
        TabOrder = 1
        OnClick = b_print_documentClick
      end
      object b_close: TcxButton
        Left = 1143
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
        Left = 87
        Top = 10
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
        Left = 837
        Top = 11
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 4
        Transparent = True
        Width = 75
      end
      object cb_select_t_e: TcxCheckBox
        Left = 788
        Top = 11
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 5
        Transparent = True
        Width = 44
      end
      object bSummaryUC: TcxButton
        Left = 384
        Top = 10
        Width = 124
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3619#3640#3611#3627#3609#3657#3634#3591#3610'(UC)'
        TabOrder = 6
        OnClick = bSummaryUCClick
      end
      object bSummaryOPD: TcxButton
        Left = 258
        Top = 10
        Width = 124
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3619#3640#3611#3627#3609#3657#3634#3591#3610'('#3611#3585#3626')'
        TabOrder = 7
        OnClick = bSummaryOPDClick
      end
      object b_rightall: TcxButton
        Left = 511
        Top = 10
        Width = 124
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3619#3623#3617#3651#3610#3626#3619#3640#3611
        TabOrder = 8
        OnClick = b_rightallClick
      end
      object b_recept: TcxButton
        Left = 88
        Top = 9
        Width = 75
        Height = 25
        Caption = #3648#3585#3655#3610#3651#3610#3648#3626#3619#3655#3592
        TabOrder = 9
        OnClick = b_receptClick
      end
      object b_to_send: TcxButton
        Left = 172
        Top = 9
        Width = 75
        Height = 25
        Caption = #3649#3592#3657#3591#3651#3610#3648#3626#3619#3655#3592
        TabOrder = 10
        OnClick = b_to_sendClick
      end
      object b_rpt: TcxButton
        Left = 637
        Top = 10
        Width = 124
        Height = 25
        Caption = #3649#3592#3585#3649#3592#3591#3619#3634#3618#3619#3632#3648#3629#3637#3618#3604
        TabOrder = 11
        OnClick = b_rptClick
      end
      object cb_simb: TcxCheckBox
        Left = 1235
        Top = 12
        Caption = 'New SIMB'
        State = cbsChecked
        TabOrder = 12
        Transparent = True
        Width = 89
      end
      object b_newsimb: TcxButton
        Left = 1028
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660' SIMB'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 13
        OnClick = b_newsimbClick
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 1298
    Height = 60
    Align = alTop
    TabOrder = 3
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 60
    ClientRectRight = 1298
    ClientRectTop = 0
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label1: TLabel
        Left = 89
        Top = 11
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 70
        Top = 34
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 241
        Top = 11
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Local HN :'
        Transparent = True
      end
      object e_hn: TcxTextEdit
        Left = 113
        Top = 8
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Text = 'e_hn'
        Width = 121
      end
      object e_name: TcxTextEdit
        Left = 113
        Top = 32
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Text = 'cxTextEdit1'
        Width = 184
      end
      object e_local_hn: TcxTextEdit
        Left = 294
        Top = 8
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Text = 'cxTextEdit1'
        Width = 121
      end
    end
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 151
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
    Left = 138
    Top = 177
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 196
    Top = 177
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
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
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = clFuchsia
    end
  end
  object siLang1: TsiLang
    Version = '7.5.8'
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
      640065000D000A00540044006F00630075006D0065006E00740046004E004F00
      50004400460072006D0001005C000100460049004E00200044006F0063007500
      6D0065006E00740001000D000A0062005F00630061006E00630065006C000100
      220E010E400E250E340E010E0100430061006E00630065006C0001000D000A00
      62005F0063006C006F007300650001001B0E340E140E010043006C006F007300
      650001000D000A0062005F007000720069006E0074005F0064006F0063007500
      6D0065006E00740001001E0E340E210E1E0E4C0E400E2D0E010E2A0E320E230E
      2A0E330E040E310E0D0E01005000720069006E0074002000460049004E002000
      44006F00630001000D000A006300780047007200690064004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0031000100
      270E310E190E170E350E480E0100440061007400650001000D000A0063007800
      4700720069006400440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032000100230E320E220E010E320E230E01004C00
      69007300740001000D000A006300780047007200690064004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0033000100
      080E330E190E270E190E400E070E340E190E010041006D006F0075006E007400
      20006F00660020005000610079006D0065006E00740001000D000A0063007800
      5400610062005300680065006500740031000100630078005400610062005300
      68006500650074003100010001000D000A006300780054006100620053006800
      6500650074003200010063007800540061006200530068006500650074003200
      010001000D000A0067005F006800650061006400440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E00310001004C004800
      4E00010048004E0001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003200
      0100400E250E020E170E350E480E400E2D0E010E2A0E320E230E010044006F00
      630020004E006F0001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003300
      01002A0E160E320E190E300E010053007400610074007500730001000D000A00
      67005F006800650061006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E00340001001B0E230E300E400E200E170E
      400E2D0E010E2A0E320E230E010044006F006300200054007900700065000100
      0D000A0067005F006800650061006400440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E00350001001A0E230E340E290E
      310E170E250E390E010E2B0E190E350E490E010041005200200043006F006D00
      700061006E00790001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003600
      01001C0E390E490E1A0E310E190E170E360E010E010055007300650072000100
      0D000A004C006100620065006C003100010048004E0020003A00010048004E00
      01000D000A004C006100620065006C00320001000A0E370E480E2D0E2D002A0E
      010E380E250E20003A0001004E0061006D00650020002D0020004C0061007300
      740020004E0061006D0065003A0001000D000A004C006100620065006C003300
      01004C006F00630061006C00200048004E0020003A0001004C0048004E000100
      0D000A0067005F006800650061006400440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E003700010066006E005F007000
      610079005F00730074007300010001000D000A0062005F00630061006E006300
      65006C0061006C006C000100220E010E400E250E340E010E170E310E490E070E
      2B0E210E140E010001000D000A00630078004700720069006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003400
      0100230E2B0E310E2A0E010E320E230E400E070E340E190E010001000D000A00
      630078004700720069006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E00350001002A0E480E270E190E250E140E
      010001000D000A00630062005F0070007200650076006900650077000100140E
      390E010E480E2D0E190E1E0E340E210E1E0E4C0E010001000D000A0067005F00
      6800650061006400440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0038000100270E310E190E170E350E480E2D0E2D0E
      010E010001000D000A0067005F00680065006100640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E00390001005600
      4E00010001000D000A0067005F00680065006100640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E00310030000100
      270E310E190E170E350E480E200056004E00010001000D000A0067005F006800
      650061006400440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E0031003100010050004E00010001000D000A0067005F00
      6800650061006400440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E00310032000100270E310E190E170E350E480E2000
      50004E00010001000D000A00630062005F00730065006C006500630074005F00
      74005F0065000100170E2F004500010001000D000A006200530075006D006D00
      6100720079005500430001001E0E340E210E1E0E4C0E430E1A0E2A0E230E380E
      1B0E2B0E190E490E320E070E1A0E2800550043002900010001000D000A006200
      530075006D006D006100720079004F005000440001001E0E340E210E1E0E4C0E
      430E1A0E2A0E230E380E1B0E2B0E190E490E320E070E1A0E28001B0E010E2A0E
      2900010001000D000A0062005F007200690067006800740061006C006C000100
      1E0E340E210E1E0E4C0E430E1A0E2A0E230E380E1B0E2B0E190E490E320E070E
      1A0E2800550043002900010001000D000A0073007400480069006E0074007300
      5F0055006E00690063006F00640065000D000A00730074004400690073007000
      6C00610079004C006100620065006C0073005F0055006E00690063006F006400
      65000D000A007300740046006F006E00740073005F0055006E00690063006F00
      640065000D000A00540044006F00630075006D0065006E00740046004E004F00
      50004400460072006D0001004D0053002000530061006E007300200053006500
      72006900660001004D0053002000530061006E00730020005300650072006900
      660001000D000A00630078005300740079006C00650031000100540061006800
      6F006D00610001005400610068006F006D00610001000D000A00630078004300
      61006E00630065006C0001005400610068006F006D0061000100540061006800
      6F006D00610001000D000A00730074004D0075006C00740069004C0069006E00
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
      6E00670073005F0055006E00690063006F00640065000D000A00630078004700
      720069006400440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E0033002E00500072006F00700065007200740069006500
      730043006C006100730073004E0061006D006500010054006300780043007500
      7200720065006E00630079004500640069007400500072006F00700065007200
      7400690065007300010001000D000A0063007800470072006900640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      35002E00500072006F00700065007200740069006500730043006C0061007300
      73004E0061006D0065000100540063007800430075007200720065006E006300
      79004500640069007400500072006F0070006500720074006900650073000100
      01000D000A00630062005F0070007200650076006900650077002E0050007200
      6F0070006500720074006900650073002E0044006900730070006C0061007900
      43006800650063006B006500640001005400720075006500010001000D000A00
      630062005F0070007200650076006900650077002E00500072006F0070006500
      720074006900650073002E0044006900730070006C006100790055006E006300
      6800650063006B00650064000100460061006C0073006500010001000D000A00
      630062005F00730065006C006500630074005F0074005F0065002E0050007200
      6F0070006500720074006900650073002E0044006900730070006C0061007900
      43006800650063006B006500640001005400720075006500010001000D000A00
      630062005F00730065006C006500630074005F0074005F0065002E0050007200
      6F0070006500720074006900650073002E0044006900730070006C0061007900
      55006E0063006800650063006B00650064000100460061006C00730065000100
      01000D000A0065005F0068006E002E005400650078007400010065005F006800
      6E00010001000D000A0065005F006E0061006D0065002E005400650078007400
      010063007800540065007800740045006400690074003100010001000D000A00
      65005F006C006F00630061006C005F0068006E002E0054006500780074000100
      63007800540065007800740045006400690074003100010001000D000A006300
      640073005F00730075006D002E00500072006F00760069006400650072004E00
      61006D00650001006400730070005F0063006D006400010001000D000A007300
      74004C006F00630061006C00650073005F0055006E00690063006F0064006500
      0D000A007300740043006F006C006C0065006300740069006F006E0073005F00
      55006E00690063006F00640065000D000A007300740043006800610072005300
      6500740073005F0055006E00690063006F00640065000D000A00540044006F00
      630075006D0065006E00740046004E004F0050004400460072006D0001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A00630078005300740079006C00650031000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A006300780043006100
      6E00630065006C000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A00}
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
    Left = 449
    Top = 21
  end
  object IdHTTP1: TIdHTTP
    AllowCookies = True
    ProxyParams.BasicAuthentication = False
    ProxyParams.ProxyPort = 0
    Request.ContentLength = -1
    Request.Accept = 'text/html, */*'
    Request.BasicAuthentication = False
    Request.UserAgent = 'Mozilla/3.0 (compatible; Indy Library)'
    HTTPOptions = [hoForceEncodeParams]
    Left = 392
    Top = 184
  end
  object cds_u: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 457
    Top = 101
  end
  object clHttp1: TclHttp
    Port = 443
    Request = clHttpRequest1
    UserAgent = 'Mozilla/4.0 (compatible; Clever Internet Suite)'
    Left = 456
    Top = 208
  end
  object clHttpRequest1: TclHttpRequest
    Header.Accept = '*/*'
    Left = 520
    Top = 208
  end
end
