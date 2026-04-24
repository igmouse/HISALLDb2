object frmDepositPayout: TfrmDepositPayout
  Left = 412
  Top = 172
  ActiveControl = e_lhn
  Caption = #3619#3633#3610#3594#3635#3619#3632#3627#3609#3637#3657
  ClientHeight = 455
  ClientWidth = 785
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 785
    Height = 455
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ClientRectBottom = 451
    ClientRectLeft = 4
    ClientRectRight = 781
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 777
        Height = 114
        Align = alTop
        TabOrder = 0
        Properties.ActivePage = cxTabSheet2
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.NativeStyle = False
        ClientRectBottom = 114
        ClientRectRight = 777
        ClientRectTop = 0
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          object Label1: TLabel
            Left = 190
            Top = 14
            Width = 19
            Height = 13
            Alignment = taRightJustify
            Caption = #3594#3639#3656#3629' :'
            Transparent = True
          end
          object Label7: TLabel
            Left = 67
            Top = 14
            Width = 22
            Height = 13
            Caption = 'HN :'
            Transparent = True
          end
          object Label2: TLabel
            Left = 64
            Top = 61
            Width = 25
            Height = 13
            Alignment = taRightJustify
            Caption = #3626#3636#3607#3608#3636#3660' :'
            Transparent = True
          end
          object Label4: TLabel
            Left = 325
            Top = 15
            Width = 45
            Height = 13
            Alignment = taRightJustify
            Caption = #3609#3634#3617#3626#3585#3640#3621' :'
            Transparent = True
          end
          object Label3: TLabel
            Left = 27
            Top = 86
            Width = 62
            Height = 13
            Alignment = taRightJustify
            Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
            Transparent = True
          end
          object Label6: TLabel
            Left = 11
            Top = 38
            Width = 78
            Height = 13
            Alignment = taRightJustify
            Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
            Transparent = True
          end
          object e_name: TcxTextEdit
            Left = 211
            Top = 11
            Properties.MaxLength = 150
            Style.Color = clWhite
            StyleDisabled.Color = 14540287
            StyleFocused.Color = 14540287
            TabOrder = 1
            Width = 111
          end
          object e_lhn: TcxTextEdit
            Left = 92
            Top = 11
            Properties.MaxLength = 30
            Style.Color = clWhite
            StyleDisabled.Color = 14540287
            StyleDisabled.TextColor = clBlack
            StyleFocused.Color = 14540287
            TabOrder = 0
            Width = 92
          end
          object b_serach: TcxButton
            Left = 488
            Top = 11
            Width = 88
            Height = 21
            Action = at_search
            TabOrder = 3
          end
          object e_rigth: TcxTextEdit
            Left = 164
            Top = 59
            TabStop = False
            Style.Color = 16444124
            Style.TextColor = clBlack
            TabOrder = 6
            Width = 320
          end
          object e_sname: TcxTextEdit
            Left = 373
            Top = 11
            Properties.MaxLength = 150
            Style.Color = clWhite
            StyleDisabled.Color = 14540287
            StyleFocused.Color = 14540287
            TabOrder = 2
            Width = 111
          end
          object e_ar: TcxTextEdit
            Left = 164
            Top = 83
            TabStop = False
            Style.Color = 16444124
            Style.TextColor = clBlack
            TabOrder = 7
            Width = 320
          end
          object b_payout: TcxButton
            Left = 488
            Top = 83
            Width = 86
            Height = 22
            Caption = #3594#3635#3619#3632#3627#3609#3637#3657
            TabOrder = 8
            OnClick = b_payoutClick
          end
          object cb_rigth: THisButtonEdit
            Left = 92
            Top = 59
            HISProperties.DataSource = dm_master.ds_pay
            HISProperties.Lookup = e_rigth
            HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
            HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
            HISProperties.FieldsEngCaption = '"Code";"Description"'
            HISProperties.ReturnValue = 'fn_pay_cd'
            HISProperties.FieldsHeaderWidth = '30;300'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKeyValue = 'fn_pay_cd'
            HISProperties.PrimaryKey = 'fn_pay_cd'
            HISProperties.NextEnter = False
            HISProperties.LookupField = 'fn_pay_des'
            HISProperties.DefaultSearch = 1
            Properties.Buttons = <
              item
                Default = True
              end>
            TabOrder = 4
            Width = 71
          end
          object cb_ar: THisButtonEdit
            Left = 92
            Top = 83
            HISProperties.DataSource = dm_master.ds_ar_code
            HISProperties.Lookup = e_ar
            HISProperties.FieldsName = 'ar_cd;ar_des'
            HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
            HISProperties.FieldsEngCaption = '"Code";"Description"'
            HISProperties.ReturnValue = 'ar_cd'
            HISProperties.FieldsHeaderWidth = '60;300'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKeyValue = 'ar_cd'
            HISProperties.PrimaryKey = 'ar_cd'
            HISProperties.NextEnter = False
            HISProperties.LookupField = 'ar_des'
            HISProperties.DefaultSearch = 1
            Properties.Buttons = <
              item
                Default = True
              end>
            TabOrder = 5
            Width = 71
          end
          object hbeType: THisButtonEdit
            Left = 92
            Top = 35
            HISProperties.DataSource = ds_doc_type
            HISProperties.Lookup = cxTextEdit1
            HISProperties.FieldsName = 'fn_doc_type;fn_doc_des'
            HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
            HISProperties.FieldsEngCaption = '"Code";"Description"'
            HISProperties.ReturnValue = 'fn_doc_type'
            HISProperties.FieldsHeaderWidth = '30;300'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKeyValue = 'fn_doc_type'
            HISProperties.PrimaryKey = 'fn_doc_type'
            HISProperties.NextEnter = False
            HISProperties.LookupField = 'fn_doc_des'
            HISProperties.DefaultSearch = 1
            Properties.Buttons = <
              item
                Default = True
              end>
            TabOrder = 9
            Width = 71
          end
          object cxTextEdit1: TcxTextEdit
            Left = 164
            Top = 35
            TabStop = False
            Style.Color = 16444124
            Style.TextColor = clBlack
            TabOrder = 10
            Width = 320
          end
        end
      end
      object cxPageControl4: TcxPageControl
        Left = 0
        Top = 433
        Width = 777
        Height = 14
        Align = alBottom
        TabOrder = 1
        Properties.ActivePage = cxTabSheet4
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.NativeStyle = False
        ClientRectBottom = 14
        ClientRectRight = 777
        ClientRectTop = 0
        object cxTabSheet4: TcxTabSheet
          Caption = 'cxTabSheet4'
          ImageIndex = 0
        end
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 114
        Width = 777
        Height = 113
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = ds_search
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'md_amt'
            end
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'ad_dis_amt'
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
          object cxGrid1DBTableView1Column1: TcxGridDBColumn
            Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_no'
            HeaderAlignmentHorz = taCenter
            Width = 108
          end
          object cxGrid1DBTableView1Column4: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_date'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 114
          end
          object cxGrid1DBTableView1Column5: TcxGridDBColumn
            Caption = 'AN'
            DataBinding.FieldName = 'ip_an'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3610#3619#3636#3625#3633#3607
            DataBinding.FieldName = 'ar_des'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 353
          end
          object cxGrid1DBTableView1Column3: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609#3588#3657#3634#3591#3592#3656#3634#3618
            DataBinding.FieldName = 'FN_PAY_AMT'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 128
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 262
        Width = 777
        Height = 171
        Align = alBottom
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
              FieldName = 'FN_PAY_AMT'
              Column = cxGridDBColumn5
            end
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'fn_disc_amt'
              Column = cxGridDBTableView1Column3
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
          Styles.OnGetContentStyle = cxGridDBTableView1StylesGetContentStyle
          object cxGridDBColumn1: TcxGridDBColumn
            Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_no'
            HeaderAlignmentHorz = taCenter
            Width = 106
          end
          object cxGridDBColumn2: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_date'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 114
          end
          object cxGridDBColumn5: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
            DataBinding.FieldName = 'FN_PAY_AMT'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 132
          end
          object cxGridDBTableView1Column3: TcxGridDBColumn
            Caption = #3626#3656#3623#3609#3621#3604
            DataBinding.FieldName = 'FN_DISC_AMT'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 107
          end
          object cxGridDBTableView1Column1: TcxGridDBColumn
            Caption = #3612#3641#3657#3619#3633#3610#3648#3591#3636#3609
            DataBinding.FieldName = 'pb_user_last'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 143
          end
          object cxGridDBTableView1Column2: TcxGridDBColumn
            DataBinding.FieldName = 'fn_pay_sts'
            Visible = False
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
      object cxPageControl3: TcxPageControl
        Left = 0
        Top = 227
        Width = 777
        Height = 35
        Align = alBottom
        TabOrder = 4
        Properties.ActivePage = cxTabSheet3
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.NativeStyle = False
        ClientRectBottom = 35
        ClientRectRight = 777
        ClientRectTop = 0
        object cxTabSheet3: TcxTabSheet
          Caption = 'cxTabSheet3'
          ImageIndex = 0
          DesignSize = (
            777
            35)
          object Label5: TLabel
            Left = 15
            Top = 11
            Width = 43
            Height = 13
            Caption = #3594#3635#3619#3632#3649#3621#3657#3623
            Transparent = True
          end
          object b_doc: TcxButton
            Left = 490
            Top = 6
            Width = 86
            Height = 22
            Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3635#3588#3633#3597
            TabOrder = 0
            OnClick = b_docClick
          end
          object cb_preview: TcxCheckBox
            Left = 410
            Top = 6
            Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
            TabOrder = 1
            Transparent = True
            Width = 75
          end
          object cb_select_t_e: TcxCheckBox
            Left = 361
            Top = 6
            Caption = #3607'/E'
            State = cbsChecked
            TabOrder = 2
            Transparent = True
            Width = 44
          end
          object b_cancel_doc: TcxButton
            Left = 578
            Top = 6
            Width = 86
            Height = 22
            Caption = #3618#3585#3648#3621#3636#3585#3648#3629#3585#3626#3634#3619
            TabOrder = 3
            OnClick = b_cancel_docClick
          end
          object b_close: TcxButton
            Left = 668
            Top = 6
            Width = 75
            Height = 22
            Anchors = [akRight, akBottom]
            Cancel = True
            Caption = #3611#3636#3604
            LookAndFeel.Kind = lfOffice11
            ModalResult = 2
            TabOrder = 4
          end
        end
      end
    end
  end
  object al_main: TActionList
    Left = 381
    Top = 190
    object at_search: TAction
      Caption = #3588#3657#3609#3627#3634
      ShortCut = 120
      OnExecute = at_searchExecute
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_searchAfterScroll
    Left = 390
    Top = 108
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 279
    Top = 100
  end
  object siLang1: TsiLang
    Version = '6.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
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
    Top = 188
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A005400660072006D004400650070006F007300690074005000
      610079006F00750074000100230E310E1A0E0A0E330E230E300E2B0E190E350E
      490E010001000D000A0063007800540061006200530068006500650074003100
      010063007800540061006200530068006500650074003100010001000D000A00
      6300780054006100620053006800650065007400320001006300780054006100
      6200530068006500650074003200010001000D000A004C006100620065006C00
      310001000A0E370E480E2D0E20003A00010001000D000A004C00610062006500
      6C003700010048004E0020003A00010001000D000A0063007800540061006200
      5300680065006500740034000100630078005400610062005300680065006500
      74003400010001000D000A004C006100620065006C00320001002A0E340E170E
      180E340E4C0E20003A00010001000D000A004C006100620065006C0034000100
      190E320E210E2A0E010E380E250E20003A00010001000D000A004C0061006200
      65006C00330001001A0E230E340E290E310E170E250E390E010E2B0E190E350E
      490E20003A00010001000D000A0062005F007000610079006F00750074000100
      0A0E330E230E300E2B0E190E350E490E010001000D000A006300780047007200
      690064003100440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E0031000100400E250E020E170E350E480E400E2D0E010E
      2A0E320E230E010001000D000A00630078004700720069006400310044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      34000100270E310E190E170E350E480E400E2D0E010E2A0E320E230E01000100
      0D000A006300780047007200690064003100440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E003500010041004E000100
      01000D000A006300780047007200690064003100440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E00320001001A0E230E
      340E290E310E170E010001000D000A0063007800470072006900640031004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E0033000100080E330E190E270E190E400E070E340E190E040E490E320E070E
      080E480E320E220E010001000D000A0063007800470072006900640031004C00
      6500760065006C0031000100010001000D000A00630078004700720069006400
      4400420043006F006C0075006D006E0031000100400E250E020E170E350E480E
      400E2D0E010E2A0E320E230E010001000D000A00630078004700720069006400
      4400420043006F006C0075006D006E0032000100270E310E190E170E350E480E
      400E2D0E010E2A0E320E230E010001000D000A00630078004700720069006400
      4400420043006F006C0075006D006E0035000100080E330E190E270E190E400E
      070E340E190E010001000D000A00630078004700720069006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003300
      01002A0E480E270E190E250E140E010001000D000A0063007800470072006900
      6400440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E00310001001C0E390E490E230E310E1A0E400E070E340E190E0100
      01000D000A00630078004700720069006400440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E003200010066006E005F00
      7000610079005F00730074007300010001000D000A0063007800470072006900
      64004C006500760065006C0031000100010001000D000A006300780054006100
      6200530068006500650074003300010063007800540061006200530068006500
      650074003300010001000D000A004C006100620065006C00350001000A0E330E
      230E300E410E250E490E270E010001000D000A0062005F0064006F0063000100
      1E0E340E210E1E0E4C0E430E1A0E2A0E330E040E310E0D0E010001000D000A00
      630062005F0070007200650076006900650077000100140E390E010E480E2D0E
      190E1E0E340E210E1E0E4C0E010001000D000A00630062005F00730065006C00
      6500630074005F0074005F0065000100170E2F004500010001000D000A006200
      5F00630061006E00630065006C005F0064006F0063000100220E010E400E250E
      340E010E400E2D0E010E2A0E320E230E010001000D000A0062005F0063006C00
      6F007300650001001B0E340E140E010001000D000A00610074005F0073006500
      61007200630068000100040E490E190E2B0E320E010001000D000A0073007400
      480069006E00740073005F0055006E00690063006F00640065000D000A005400
      660072006D004400650070006F007300690074005000610079006F0075007400
      0100010001000D000A0063007800500061006700650043006F006E0074007200
      6F006C0031000100010001000D000A0063007800540061006200530068006500
      6500740031000100010001000D000A0063007800500061006700650043006F00
      6E00740072006F006C0032000100010001000D000A0063007800540061006200
      5300680065006500740032000100010001000D000A004C006100620065006C00
      31000100010001000D000A004C006100620065006C0037000100010001000D00
      0A0065005F006E0061006D0065000100010001000D000A0065005F006C006800
      6E000100010001000D000A0063007800500061006700650043006F006E007400
      72006F006C0034000100010001000D000A006300780054006100620053006800
      65006500740034000100010001000D000A004C006100620065006C0032000100
      010001000D000A004C006100620065006C0034000100010001000D000A004C00
      6100620065006C0033000100010001000D000A0065005F007200690067007400
      68000100010001000D000A0065005F0073006E0061006D006500010001000100
      0D000A0065005F00610072000100010001000D000A0062005F00700061007900
      6F00750074000100010001000D000A00630062005F0072006900670074006800
      0100010001000D000A00630062005F00610072000100010001000D000A006300
      7800470072006900640031000100010001000D000A0063007800470072006900
      640032000100010001000D000A0063007800500061006700650043006F006E00
      740072006F006C0033000100010001000D000A00630078005400610062005300
      680065006500740033000100010001000D000A004C006100620065006C003500
      0100010001000D000A0062005F0064006F0063000100010001000D000A006300
      62005F0070007200650076006900650077000100010001000D000A0063006200
      5F00730065006C006500630074005F0074005F0065000100010001000D000A00
      62005F00630061006E00630065006C005F0064006F0063000100010001000D00
      0A0062005F0063006C006F00730065000100010001000D000A00610074005F00
      7300650061007200630068000100010001000D000A0073007400440069007300
      70006C00610079004C006100620065006C0073005F0055006E00690063006F00
      640065000D000A007300740046006F006E00740073005F0055006E0069006300
      6F00640065000D000A005400660072006D004400650070006F00730069007400
      5000610079006F007500740001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D0061000D000A00630078005300
      740079006C006500310001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D00610001000D000A00630078004300
      61006E00630065006C0001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D00610001000D000A00730074004D00
      75006C00740069004C0069006E00650073005F0055006E00690063006F006400
      65000D000A0065005F006E0061006D0065002E00500072006F00700065007200
      74006900650073002E004C006F006F006B00750070004900740065006D007300
      0100010001000D000A0065005F006C0068006E002E00500072006F0070006500
      720074006900650073002E004C006F006F006B00750070004900740065006D00
      73000100010001000D000A0065005F00720069006700740068002E0050007200
      6F0070006500720074006900650073002E004C006F006F006B00750070004900
      740065006D0073000100010001000D000A0065005F0073006E0061006D006500
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0061007200
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A00630062005F007200
      69006700740068002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      630062005F00610072002E00500072006F007000650072007400690065007300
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
      0D000A005400660072006D004400650070006F00730069007400500061007900
      6F00750074002E00480065006C007000460069006C0065000100010001000D00
      0A0065005F006E0061006D0065002E00500072006F0070006500720074006900
      650073002E0049006D0065004E0061006D0065000100010001000D000A006500
      5F006E0061006D0065002E0054006500780074000100010001000D000A006500
      5F006C0068006E002E00500072006F0070006500720074006900650073002E00
      49006D0065004E0061006D0065000100010001000D000A0065005F006C006800
      6E002E0054006500780074000100010001000D000A0065005F00720069006700
      740068002E00500072006F0070006500720074006900650073002E0049006D00
      65004E0061006D0065000100010001000D000A0065005F007200690067007400
      68002E0054006500780074000100010001000D000A0065005F0073006E006100
      6D0065002E00500072006F0070006500720074006900650073002E0049006D00
      65004E0061006D0065000100010001000D000A0065005F0073006E0061006D00
      65002E0054006500780074000100010001000D000A0065005F00610072002E00
      500072006F0070006500720074006900650073002E0049006D0065004E006100
      6D0065000100010001000D000A0065005F00610072002E005400650078007400
      0100010001000D000A00630062005F00720069006700740068002E0050007200
      6F0070006500720074006900650073002E0045006400690074004D0061007300
      6B000100010001000D000A00630062005F00720069006700740068002E005000
      72006F0070006500720074006900650073002E0049006D0065004E0061006D00
      65000100010001000D000A00630062005F00720069006700740068002E005400
      6500780074000100630062005F0072006900670074006800010001000D000A00
      630062005F00610072002E00500072006F007000650072007400690065007300
      2E0045006400690074004D00610073006B000100010001000D000A0063006200
      5F00610072002E00500072006F0070006500720074006900650073002E004900
      6D0065004E0061006D0065000100010001000D000A00630062005F0061007200
      2E0054006500780074000100630062005F0061007200010001000D000A006300
      780047007200690064003100440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0031002E0041006C007400650072006E00
      610074006500430061007000740069006F006E000100010001000D000A007300
      74004C006F00630061006C00650073005F0055006E00690063006F0064006500
      0D000A007300740043006F006C006C0065006300740069006F006E0073005F00
      55006E00690063006F00640065000D000A00630062005F007200690067007400
      68002E00500072006F0070006500720074006900650073002E00420075007400
      74006F006E0073005B0030005D002E00430061007000740069006F006E000100
      010001000D000A00630062005F00610072002E00500072006F00700065007200
      74006900650073002E0042007500740074006F006E0073005B0030005D002E00
      430061007000740069006F006E000100010001000D000A007300740043006800
      6100720053006500740073005F0055006E00690063006F00640065000D000A00
      5400660072006D004400650070006F007300690074005000610079006F007500
      74000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      54000D000A00630078005300740079006C006500310001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A0063007800
      430061006E00630065006C000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A00}
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 384
    Top = 284
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 293
    Top = 282
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 484
    Top = 191
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 93
    Top = 192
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
  object ds_doc_type: TDataSource
    DataSet = cds_doc_type
    Left = 332
    Top = 76
  end
  object cds_doc_type: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 321
    Top = 29
  end
end
