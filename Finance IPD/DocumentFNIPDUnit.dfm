object DocumentFNIPDFrm: TDocumentFNIPDFrm
  Left = 372
  Top = 68
  Caption = #3627#3609#3633#3591#3626#3639#3629#3626#3635#3588#3633#3597' ('#3585#3634#3619#3648#3591#3636#3609#3651#3609')'
  ClientHeight = 580
  ClientWidth = 1362
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object g_head: TcxGrid
    Left = 0
    Top = 60
    Width = 1362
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
      object g_headDBTableView1Column2: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_no'
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object g_headDBTableView1Column8: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619#3592#3634#3585#3648#3621#3656#3617
        DataBinding.FieldName = 'fn_doc_no_paper'
        HeaderAlignmentHorz = taCenter
        Width = 129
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
        DataBinding.FieldName = 'pb_user_now'
        HeaderAlignmentHorz = taCenter
        Width = 99
      end
      object g_headDBTableView1Column7: TcxGridDBColumn
        DataBinding.FieldName = 'fn_pay_sts'
        Visible = False
      end
      object g_headDBTableView1Column9: TcxGridDBColumn
        Caption = 'Remark'
        DataBinding.FieldName = 'fn_remark'
      end
    end
    object g_headLevel1: TcxGridLevel
      GridView = g_headDBTableView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 263
    Width = 1362
    Height = 44
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 44
    ClientRectRight = 1362
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object b_cancel: TcxButton
        Left = 6
        Top = 8
        Width = 75
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
        OnClick = b_cancelClick
      end
      object b_print_document: TcxButton
        Left = 695
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3626#3635#3588#3633#3597
        LookAndFeel.Kind = lfOffice11
        TabOrder = 1
        OnClick = b_print_documentClick
      end
      object b_close: TcxButton
        Left = 1259
        Top = 8
        Width = 75
        Height = 26
        Caption = #3611#3636#3604
        LookAndFeel.Kind = lfOffice11
        ModalResult = 1
        TabOrder = 2
      end
      object cb_preview: TcxCheckBox
        Left = 617
        Top = 11
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 3
        Transparent = True
        Width = 77
      end
      object cb_select: TcxCheckBox
        Left = 569
        Top = 11
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 4
        Transparent = True
        Width = 44
      end
      object bPrintAll: TcxButton
        Left = 87
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
        LookAndFeel.Kind = lfOffice11
        TabOrder = 5
        OnClick = bPrintAllClick
      end
      object bSummaryUC: TcxButton
        Left = 328
        Top = 9
        Width = 124
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3619#3640#3611#3627#3609#3657#3634#3591#3610'(UC)'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 6
        OnClick = bSummaryUCClick
      end
      object bSummarySSO: TcxButton
        Left = 200
        Top = 9
        Width = 124
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3619#3640#3611#3627#3609#3657#3634#3591#3610'('#3611#3585#3626'.)'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 7
        OnClick = bSummarySSOClick
      end
      object b_print_or: TcxButton
        Left = 997
        Top = 8
        Width = 75
        Height = 26
        Caption = 'OR'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 8
        OnClick = b_print_orClick
      end
      object b_rpt: TcxButton
        Left = 455
        Top = 9
        Width = 108
        Height = 25
        Caption = #3649#3592#3585#3649#3592#3591#3619#3634#3618#3619#3632#3648#3629#3637#3618#3604
        TabOrder = 9
        OnClick = b_rptClick
      end
      object b_pay_statement: TcxButton
        Left = 1074
        Top = 8
        Width = 87
        Height = 26
        Caption = #3619#3632#3610#3640#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
        LookAndFeel.Kind = lfOffice11
        TabOrder = 10
        OnClick = b_pay_statementClick
      end
      object cb_simb: TcxCheckBox
        Left = 1167
        Top = 11
        Caption = 'New SIMB'
        State = cbsChecked
        TabOrder = 11
        Transparent = True
        Width = 89
      end
      object b_newsimb: TcxButton
        Left = 806
        Top = 10
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660' SIMB'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 12
        OnClick = b_print_document_simb
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 1362
    Height = 60
    Align = alTop
    TabOrder = 2
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 60
    ClientRectRight = 1362
    ClientRectTop = 0
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      object Label1: TLabel
        Left = 70
        Top = 11
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 51
        Top = 34
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 244
        Top = 11
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'LHN :'
        Transparent = True
      end
      object Label4: TLabel
        Left = 418
        Top = 11
        Width = 21
        Height = 13
        Alignment = taRightJustify
        Caption = 'AN :'
        Transparent = True
      end
      object e_hn: TcxTextEdit
        Left = 95
        Top = 8
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Text = 'e_hn'
        Width = 121
      end
      object e_name: TcxTextEdit
        Left = 95
        Top = 31
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Text = 'cxTextEdit1'
        Width = 184
      end
      object e_local_hn: TcxTextEdit
        Left = 276
        Top = 8
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Text = 'cxTextEdit1'
        Width = 121
      end
      object e_an: TcxTextEdit
        Left = 443
        Top = 8
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Text = 'e_an'
        Width = 121
      end
    end
  end
  object s: TcxGrid
    Left = 0
    Top = 307
    Width = 1362
    Height = 273
    Align = alClient
    TabOrder = 3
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
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 69
      end
      object cxGridDBTableView1Column4: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_cd'
        HeaderAlignmentHorz = taCenter
        Width = 89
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
  object bSummery: TcxButton
    Left = 918
    Top = 273
    Width = 75
    Height = 23
    Caption = 'Summary'
    LookAndFeel.Kind = lfOffice11
    TabOrder = 4
    OnClick = bSummeryClick
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 151
    Top = 99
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
    Top = 220
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 192
    Top = 182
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
      AssignedValues = [svColor]
      Color = clRed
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
    Left = 304
    Top = 134
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A00540044006F00630075006D0065006E00740046004E004900
      50004400460072006D0001002B0E190E310E070E2A0E370E2D0E2A0E330E040E
      310E0D0E20002800010E320E230E400E070E340E190E430E190E290001004600
      49004E00200044006F00630020002800490050004400290001000D000A006200
      5F00630061006E00630065006C000100220E010E400E250E340E010E01004300
      61006E00630065006C0001000D000A0062005F0063006C006F00730065000100
      1B0E340E140E010043006C006F007300650001000D000A0062005F0070007200
      69006E0074005F0064006F00630075006D0065006E00740001001E0E340E210E
      1E0E4C0E400E2D0E010E2A0E320E230E2A0E330E040E310E0D0E010050007200
      69006E0074002000460049004E00200044006F00630075006D0065006E007400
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
      01001A0E230E340E290E310E170E250E390E010E2B0E190E350E490E01004100
      5200200043006F006D00700061006E00790001000D000A0067005F0068006500
      61006400440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E00360001001C0E390E490E1A0E310E190E170E360E010E0100
      5300610076006500720001000D000A0067005F0068006500610064004C006500
      760065006C0031000100010001000D000A004C006100620065006C0031000100
      48004E0020003A00010048004E0001000D000A004C006100620065006C003200
      01000A0E370E480E2D0E2D002A0E010E380E250E20003A0001004E0061006D00
      650020002D0020004C0061007300740020004E0061006D00650001000D000A00
      4C006100620065006C00330001004C0048004E0020003A0001004C0048004E00
      20003A0001000D000A0067005F00680065006100640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E00370001006600
      6E005F007000610079005F00730074007300010001000D000A00630062005F00
      70007200650076006900650077000100140E390E010E480E2D0E190E1E0E340E
      210E1E0E4C0E010001000D000A00630078004700720069006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003100
      0100270E310E190E170E350E480E010001000D000A0063007800470072006900
      6400440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0034000100230E2B0E310E2A0E010E320E230E400E070E340E190E
      010001000D000A00630078004700720069006400440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E0032000100230E320E
      220E010E320E230E010001000D000A0063007800470072006900640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      33000100080E330E190E270E190E400E070E340E190E010001000D000A006300
      78004700720069006400440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E00350001002A0E480E270E190E250E140E0100
      01000D000A006300780047007200690064004C006500760065006C0031000100
      010001000D000A00630062005F00730065006C006500630074000100170E2F00
      4500010001000D000A004C006100620065006C003400010041004E0020003A00
      010001000D000A0073007400480069006E00740073005F0055006E0069006300
      6F00640065000D000A00540044006F00630075006D0065006E00740046004E00
      490050004400460072006D000100010001000D000A0067005F00680065006100
      64000100010001000D000A0063007800500061006700650043006F006E007400
      72006F006C0031000100010001000D000A006300780054006100620053006800
      65006500740031000100010001000D000A0062005F00630061006E0063006500
      6C000100010001000D000A0062005F007000720069006E0074005F0064006F00
      630075006D0065006E0074000100010001000D000A0062005F0063006C006F00
      730065000100010001000D000A0063007800500061006700650043006F006E00
      740072006F006C0032000100010001000D000A00630078005400610062005300
      680065006500740032000100010001000D000A004C006100620065006C003100
      0100010001000D000A004C006100620065006C0032000100010001000D000A00
      4C006100620065006C0033000100010001000D000A0065005F0068006E000100
      010001000D000A0065005F006E0061006D0065000100010001000D000A006500
      5F006C006F00630061006C005F0068006E000100010001000D000A0063006200
      5F0070007200650076006900650077000100010001000D000A00730001000100
      01000D000A00630062005F00730065006C006500630074000100010001000D00
      0A004C006100620065006C0034000100010001000D000A0065005F0061006E00
      0100010001000D000A007300740044006900730070006C00610079004C006100
      620065006C0073005F0055006E00690063006F00640065000D000A0073007400
      46006F006E00740073005F0055006E00690063006F00640065000D000A005400
      44006F00630075006D0065006E00740046004E00490050004400460072006D00
      01004D0053002000530061006E00730020005300650072006900660001004D00
      53002000530061006E0073002000530065007200690066000D000A0063007800
      5300740079006C006500310001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D0061000D000A00630078004300
      61006E00630065006C0001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D00610001000D000A00730074004D00
      75006C00740069004C0069006E00650073005F0055006E00690063006F006400
      65000D000A0065005F0068006E002E00500072006F0070006500720074006900
      650073002E004C006F006F006B00750070004900740065006D00730001000100
      01000D000A0065005F006E0061006D0065002E00500072006F00700065007200
      74006900650073002E004C006F006F006B00750070004900740065006D007300
      0100010001000D000A0065005F006C006F00630061006C005F0068006E002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A0065005F0061006E002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A007300740044006C006700
      7300430061007000740069006F006E0073005F0055006E00690063006F006400
      65000D000A005700610072006E0069006E00670001005700610072006E006900
      6E006700010001000D000A004500720072006F00720001004500720072006F00
      7200010001000D000A0049006E0066006F0072006D006100740069006F006E00
      010049006E0066006F0072006D006100740069006F006E00010001000D000A00
      43006F006E006600690072006D00010043006F006E006600690072006D000100
      01000D000A0059006500730001002600590065007300010001000D000A004E00
      6F00010026004E006F00010001000D000A004F004B0001004F004B0001000100
      0D000A00430061006E00630065006C000100430061006E00630065006C000100
      01000D000A00410062006F007200740001002600410062006F00720074000100
      01000D000A005200650074007200790001002600520065007400720079000100
      01000D000A00490067006E006F007200650001002600490067006E006F007200
      6500010001000D000A0041006C006C000100260041006C006C00010001000D00
      0A004E006F00200054006F00200041006C006C0001004E0026006F0020007400
      6F00200041006C006C00010001000D000A00590065007300200054006F002000
      41006C006C000100590065007300200074006F002000260041006C006C000100
      01000D000A00480065006C00700001002600480065006C007000010001000D00
      0A007300740053007400720069006E00670073005F0055006E00690063006F00
      640065000D000A00730074004F00740068006500720053007400720069006E00
      670073005F0055006E00690063006F00640065000D000A00540044006F006300
      75006D0065006E00740046004E00490050004400460072006D002E0048006500
      6C007000460069006C0065000100010001000D000A0067005F00680065006100
      6400440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0031002E0041006C007400650072006E0061007400650043006100
      7000740069006F006E000100010001000D000A00730074004C006F0063006100
      6C00650073005F0055006E00690063006F00640065000D000A00730074004300
      6F006C006C0065006300740069006F006E0073005F0055006E00690063006F00
      640065000D000A0073007400430068006100720053006500740073005F005500
      6E00690063006F00640065000D000A00540044006F00630075006D0065006E00
      740046004E00490050004400460072006D000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F0043004800410052005300450054000D000A0063007800530074007900
      6C00650031000100440045004600410055004C0054005F004300480041005200
      5300450054000100440045004600410055004C0054005F004300480041005200
      5300450054000D000A0063007800430061006E00630065006C00010044004500
      4600410055004C0054005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00}
  end
  object cds_sum: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 446
    Top = 49
  end
end
