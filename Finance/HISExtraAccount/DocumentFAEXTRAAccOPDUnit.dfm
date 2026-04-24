object frmDocumentFAEXTRAAccOPD: TfrmDocumentFAEXTRAAccOPD
  Left = 235
  Top = 105
  Caption = #3627#3609#3633#3591#3626#3639#3629#3626#3635#3588#3633#3597#3651#3610#3649#3592#3657#3591#3609#3637#3657#3614#3636#3648#3624#3625
  ClientHeight = 587
  ClientWidth = 861
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object g_head: TcxGrid
    Left = 0
    Top = 110
    Width = 861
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
      Styles.OnGetContentStyle = g_headDBTableView1StylesGetContentStyle
      object g_headDBTableView1Column8: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3629#3629#3585#3648#3629#3585#3626#3634#3619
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
        Width = 110
      end
      object g_headDBTableView1Column11: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object g_headDBTableView1Column9: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621
        DataBinding.FieldName = 'op_name'
        HeaderAlignmentHorz = taCenter
        Width = 213
      end
      object g_headDBTableView1Column10: TcxGridDBColumn
        Caption = #3611#3619#3632#3648#3616#3607
        DataBinding.FieldName = 'PB_INOUT'
        HeaderAlignmentHorz = taCenter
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
    Top = 357
    Width = 861
    Height = 230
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
    Top = 313
    Width = 861
    Height = 44
    Align = alTop
    TabOrder = 2
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 43
    ClientRectLeft = 1
    ClientRectRight = 860
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object b_cancel: TcxButton
        Left = 9
        Top = 9
        Width = 75
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
        OnClick = b_cancelClick
      end
      object b_print_document: TcxButton
        Left = 582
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
      object cb_preview: TcxCheckBox
        Left = 502
        Top = 11
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 3
        Transparent = True
        Width = 75
      end
      object cb_thai_eng: TcxCheckBox
        Left = 453
        Top = 11
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 4
        Transparent = True
        Width = 44
      end
      object cb_checkar: TcxCheckBox
        Left = 254
        Top = 11
        Caption = #3652#3617#3656#3648#3629#3634#3619#3627#3633#3626#3610#3619#3636#3625#3633#3607
        TabOrder = 5
        Transparent = True
        Width = 121
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 861
    Height = 110
    Align = alTop
    TabOrder = 3
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 109
    ClientRectLeft = 1
    ClientRectRight = 860
    ClientRectTop = 1
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label1: TLabel
        Left = 11
        Top = 32
        Width = 92
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3651#3610#3648#3626#3619#3655#3592#3614#3636#3648#3624#3625' :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 235
        Top = 33
        Width = 3
        Height = 13
        Caption = '-'
        Transparent = True
      end
      object Label3: TLabel
        Left = 81
        Top = 58
        Width = 22
        Height = 13
        Caption = 'HN :'
        Transparent = True
      end
      object Label4: TLabel
        Left = 42
        Top = 83
        Width = 61
        Height = 13
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621' :'
        Transparent = True
      end
      object b_datetime_start: TcxDateEdit
        Left = 106
        Top = 30
        Properties.SaveTime = False
        Properties.ShowTime = False
        StyleDisabled.Color = 16775914
        TabOrder = 0
        OnExit = b_datetime_startExit
        OnKeyDown = b_datetime_startKeyDown
        Width = 122
      end
      object b_datetime_end: TcxDateEdit
        Left = 244
        Top = 30
        Properties.SaveTime = False
        Properties.ShowTime = False
        StyleDisabled.Color = 16775914
        TabOrder = 1
        OnKeyDown = b_datetime_startKeyDown
        Width = 122
      end
      object e_hn_local: TcxTextEdit
        Left = 106
        Top = 55
        Enabled = False
        Properties.MaxLength = 10
        StyleDisabled.Color = 16775914
        TabOrder = 2
        OnKeyDown = b_datetime_startKeyDown
        Width = 101
      end
      object b_search: TcxButton
        Left = 370
        Top = 30
        Width = 84
        Height = 21
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 4
        OnClick = b_searchClick
      end
      object e_op_name: TcxTextEdit
        Left = 106
        Top = 80
        Enabled = False
        StyleDisabled.Color = 16775914
        TabOrder = 3
        OnKeyDown = b_datetime_startKeyDown
        Width = 261
      end
      object b_clr: TcxButton
        Left = 457
        Top = 30
        Width = 84
        Height = 21
        Caption = #3621#3657#3634#3591#3588#3656#3634
        TabOrder = 5
        OnClick = b_clrClick
      end
      object cb_check_date: TcxCheckBox
        Left = 103
        Top = 4
        Caption = #3588#3657#3609#3627#3634#3605#3634#3617#3623#3633#3609#3607#3637#3656
        Properties.OnChange = cb_check_datePropertiesChange
        State = cbsChecked
        TabOrder = 6
        Transparent = True
        Width = 93
      end
    end
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 139
    Top = 161
  end
  object ds_head: TDataSource
    DataSet = cds_head
    Left = 216
    Top = 150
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
      5800540052004100460072006D0041006300630001002B0E190E310E070E2A0E
      370E2D0E2A0E330E040E310E0D0E280045007800740072006100290001004600
      49004E00200044006F00630075006D0065006E00740001000D000A0062005F00
      630061006E00630065006C000100220E010E400E250E340E010E010043006100
      6E00630065006C0001000D000A0062005F0063006C006F007300650001001B0E
      340E140E010043006C006F007300650001000D000A0062005F00700072006900
      6E0074005F0064006F00630075006D0065006E00740001001E0E340E210E1E0E
      4C0E400E2D0E010E2A0E320E230E2A0E330E040E310E0D0E0100500072006900
      6E0074002000460049004E00200044006F00630001000D000A00630078004700
      720069006400440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E0031000100270E310E190E170E350E480E010044006100
      7400650001000D000A0063007800470072006900640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E0032000100230E
      320E220E010E320E230E01004C0069007300740001000D000A00630078004700
      720069006400440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E0033000100080E330E190E270E190E400E070E340E190E
      010041006D006F0075006E00740020006F00660020005000610079006D006500
      6E00740001000D000A006300780047007200690064004C006500760065006C00
      31000100010001000D000A006300780054006100620053006800650065007400
      3100010063007800540061006200530068006500650074003100010001000D00
      0A0067005F006800650061006400440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E00310001004C0048004E0001004800
      4E0001000D000A0067005F006800650061006400440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E0032000100400E250E
      020E170E350E480E400E2D0E010E2A0E320E230E010044006F00630020004E00
      6F0001000D000A0067005F006800650061006400440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E00330001002A0E160E
      320E190E300E010053007400610074007500730001000D000A0067005F006800
      650061006400440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E00340001001B0E230E300E400E200E170E400E2D0E010E
      2A0E320E230E010044006F0063002000540079007000650001000D000A006700
      5F006800650061006400440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E0035000100010041005200200043006F006D00
      700061006E00790001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003600
      01001C0E390E490E1A0E310E190E170E360E010E010055007300650072000100
      0D000A0067005F0068006500610064004C006500760065006C00310001000100
      01000D000A0067005F006800650061006400440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E003700010066006E005F00
      7000610079005F00730074007300010001000D000A0063007800470072006900
      6400440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0034000100230E2B0E310E2A0E010E320E230E400E070E340E190E
      010001000D000A00630078004700720069006400440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E00350001002A0E480E
      270E190E250E140E010001000D000A00630062005F0070007200650076006900
      650077000100140E390E010E480E2D0E190E1E0E340E210E1E0E4C0E01000100
      0D000A0067005F006800650061006400440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0038000100270E310E190E170E
      350E480E010001000D000A00630062005F0074006800610069005F0065006E00
      67000100170E2F004500010001000D000A0073007400480069006E0074007300
      5F0055006E00690063006F00640065000D000A00540044006F00630075006D00
      65006E00740046004E0045005800540052004100460072006D00410063006300
      0100010001000D000A0067005F0068006500610064000100010001000D000A00
      67005F00640065007400610069006C000100010001000D000A00630078005000
      61006700650043006F006E00740072006F006C0031000100010001000D000A00
      630078005400610062005300680065006500740031000100010001000D000A00
      62005F00630061006E00630065006C000100010001000D000A0062005F007000
      720069006E0074005F0064006F00630075006D0065006E007400010001000100
      0D000A0062005F0063006C006F00730065000100010001000D000A0063006200
      5F0070007200650076006900650077000100010001000D000A00630062005F00
      74006800610069005F0065006E0067000100010001000D000A00730074004400
      6900730070006C00610079004C006100620065006C0073005F0055006E006900
      63006F00640065000D000A007300740046006F006E00740073005F0055006E00
      690063006F00640065000D000A00540044006F00630075006D0065006E007400
      46004E0045005800540052004100460072006D0041006300630001004D005300
      2000530061006E00730020005300650072006900660001004D00530020005300
      61006E00730020005300650072006900660001000D000A006300780053007400
      79006C006500310001004D0053002000530061006E0073002000530065007200
      6900660001005400610068006F006D00610001000D000A006300780043006100
      6E00630065006C0001004D0053002000530061006E0073002000530065007200
      6900660001005400610068006F006D00610001000D000A00730074004D007500
      6C00740069004C0069006E00650073005F0055006E00690063006F0064006500
      0D000A007300740044006C0067007300430061007000740069006F006E007300
      5F0055006E00690063006F00640065000D000A005700610072006E0069006E00
      670001005700610072006E0069006E006700010001000D000A00450072007200
      6F00720001004500720072006F007200010001000D000A0049006E0066006F00
      72006D006100740069006F006E00010049006E0066006F0072006D0061007400
      69006F006E00010001000D000A0043006F006E006600690072006D0001004300
      6F006E006600690072006D00010001000D000A00590065007300010026005900
      65007300010001000D000A004E006F00010026004E006F00010001000D000A00
      4F004B0001004F004B00010001000D000A00430061006E00630065006C000100
      430061006E00630065006C00010001000D000A00410062006F00720074000100
      2600410062006F0072007400010001000D000A00520065007400720079000100
      260052006500740072007900010001000D000A00490067006E006F0072006500
      01002600490067006E006F0072006500010001000D000A0041006C006C000100
      260041006C006C00010001000D000A004E006F00200054006F00200041006C00
      6C0001004E0026006F00200074006F00200041006C006C00010001000D000A00
      590065007300200054006F00200041006C006C00010059006500730020007400
      6F002000260041006C006C00010001000D000A00480065006C00700001002600
      480065006C007000010001000D000A007300740053007400720069006E006700
      73005F0055006E00690063006F00640065000D000A00730074004F0074006800
      6500720053007400720069006E00670073005F0055006E00690063006F006400
      65000D000A00540044006F00630075006D0065006E00740046004E0045005800
      540052004100460072006D004100630063002E00480065006C00700046006900
      6C0065000100010001000D000A0067005F006800650061006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003800
      2E0041006C007400650072006E00610074006500430061007000740069006F00
      6E000100010001000D000A00730074004C006F00630061006C00650073005F00
      55006E00690063006F00640065000D000A007300740043006F006C006C006500
      6300740069006F006E0073005F0055006E00690063006F00640065000D000A00
      73007400430068006100720053006500740073005F0055006E00690063006F00
      640065000D000A00540044006F00630075006D0065006E00740046004E004500
      5800540052004100460072006D00410063006300010044004500460041005500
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
    Left = 347
    Top = 153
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
