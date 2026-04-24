object frmExtra: TfrmExtra
  Left = 403
  Top = 293
  ActiveControl = e_name
  Caption = #3610#3636#3621#3614#3636#3648#3624#3625
  ClientHeight = 527
  ClientWidth = 933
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
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 933
    Height = 527
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ExplicitWidth = 839
    ClientRectBottom = 523
    ClientRectLeft = 4
    ClientRectRight = 929
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitWidth = 831
      object cxGrid1: TcxGrid
        Left = 0
        Top = 113
        Width = 925
        Height = 367
        Align = alClient
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        ExplicitWidth = 831
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = ds_list
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'md_amt'
              Column = cxGrid1DBTableView1Column4
            end
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'ad_dis_amt'
              Column = cxGrid1DBTableView1Column5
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
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'md_date'
            HeaderAlignmentHorz = taCenter
            Width = 97
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_cd'
            HeaderAlignmentHorz = taCenter
            Width = 101
          end
          object cxGrid1DBTableView1Column3: TcxGridDBColumn
            Caption = #3619#3634#3618#3619#3632#3648#3629#3637#3618#3604
            DataBinding.FieldName = 'fn_cd'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'fn_cd'
            Properties.ListColumns = <
              item
                FieldName = 'fn_desthi'
              end>
            Properties.ListSource = dm_master.ds_fn_code
            HeaderAlignmentHorz = taCenter
            Width = 359
          end
          object cxGrid1DBTableView1Column4: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
            DataBinding.FieldName = 'md_amt'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 93
          end
          object cxGrid1DBTableView1Column5: TcxGridDBColumn
            Caption = #3626#3656#3623#3609#3621#3604
            DataBinding.FieldName = 'ad_dis_amt'
            HeaderAlignmentHorz = taCenter
            Width = 82
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 925
        Height = 43
        Align = alTop
        TabOrder = 1
        Properties.ActivePage = cxTabSheet2
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        ExplicitWidth = 831
        ClientRectBottom = 43
        ClientRectRight = 925
        ClientRectTop = 0
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          ExplicitWidth = 831
          object Label1: TLabel
            Left = 127
            Top = 13
            Width = 19
            Height = 13
            Alignment = taRightJustify
            Caption = #3594#3639#3656#3629' :'
            Transparent = True
          end
          object Label7: TLabel
            Left = 5
            Top = 13
            Width = 22
            Height = 13
            Caption = 'HN :'
            Transparent = True
          end
          object e_name: TcxTextEdit
            Left = 148
            Top = 10
            Properties.MaxLength = 150
            TabOrder = 0
            Width = 233
          end
          object e_hn: TcxTextEdit
            Left = 29
            Top = 10
            Enabled = False
            Properties.MaxLength = 30
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 1
            Width = 92
          end
          object cxButton1: TcxButton
            Left = 464
            Top = 9
            Width = 78
            Height = 22
            Action = at_search_op_hn
            Caption = #3588#3657#3609#3627#3634' (Ctrl+S)'
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object cxButton3: TcxButton
            Left = 384
            Top = 9
            Width = 78
            Height = 22
            Action = at_addall
            LookAndFeel.Kind = lfOffice11
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object b_doc: TcxButton
            Left = 544
            Top = 9
            Width = 85
            Height = 22
            Action = at_document
            TabOrder = 4
          end
        end
      end
      object cxPageControl3: TcxPageControl
        Left = 0
        Top = 43
        Width = 925
        Height = 70
        Align = alTop
        TabOrder = 2
        Properties.ActivePage = cxTabSheet3
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.NativeStyle = False
        ExplicitWidth = 831
        ClientRectBottom = 70
        ClientRectRight = 925
        ClientRectTop = 0
        object cxTabSheet3: TcxTabSheet
          Caption = 'cxTabSheet3'
          ImageIndex = 0
          ExplicitWidth = 831
          object Label3: TLabel
            Left = 10
            Top = 5
            Width = 36
            Height = 13
            Caption = #3619#3634#3618#3585#3634#3619
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsUnderline]
            ParentFont = False
            Transparent = True
          end
          object Label4: TLabel
            Left = 463
            Top = 5
            Width = 51
            Height = 13
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsUnderline]
            ParentFont = False
            Transparent = True
          end
          object Label5: TLabel
            Left = 121
            Top = 5
            Width = 43
            Height = 13
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsUnderline]
            ParentFont = False
            Transparent = True
          end
          object Label6: TLabel
            Left = 548
            Top = 5
            Width = 33
            Height = 13
            Caption = #3626#3656#3623#3609#3621#3604
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsUnderline]
            ParentFont = False
            Transparent = True
          end
          object e_fn_des: TcxTextEdit
            Left = 119
            Top = 20
            TabStop = False
            Enabled = False
            ParentFont = False
            Style.LookAndFeel.Kind = lfOffice11
            StyleDisabled.Color = 16444124
            StyleDisabled.LookAndFeel.Kind = lfOffice11
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.Kind = lfOffice11
            StyleHot.LookAndFeel.Kind = lfOffice11
            TabOrder = 5
            Width = 339
          end
          object e_fn_cd: THisButtonEdit
            Tag = 1
            Left = 8
            Top = 20
            HISProperties.DataSource = dm_master.ds_fn_code
            HISProperties.Lookup = e_fn_des
            HISProperties.FieldsName = 'fn_cd;fn_desthi'
            HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
            HISProperties.FieldsEngCaption = '"Code";"Description"'
            HISProperties.ReturnValue = 'fn_cd'
            HISProperties.FieldsHeaderWidth = '80;300'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKeyValue = 'fn_cd'
            HISProperties.PrimaryKey = 'fn_cd'
            HISProperties.NextEnter = True
            HISProperties.LookupField = 'fn_desthi'
            HISProperties.DefaultSearch = 1
            Enabled = False
            Properties.Buttons = <
              item
                Default = True
              end>
            Properties.ClickKey = 40
            Style.LookAndFeel.Kind = lfOffice11
            StyleDisabled.Color = 16444124
            StyleDisabled.LookAndFeel.Kind = lfOffice11
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.Kind = lfOffice11
            StyleHot.LookAndFeel.Kind = lfOffice11
            TabOrder = 0
            Width = 108
          end
          object ce_amt: TcxCurrencyEdit
            Tag = 1
            Left = 461
            Top = 20
            EditValue = 0.000000000000000000
            Enabled = False
            Properties.AssignedValues.DisplayFormat = True
            Style.LookAndFeel.Kind = lfOffice11
            StyleDisabled.Color = 16444124
            StyleDisabled.LookAndFeel.Kind = lfOffice11
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.Kind = lfOffice11
            StyleHot.LookAndFeel.Kind = lfOffice11
            TabOrder = 1
            OnKeyDown = ce_amtKeyDown
            Width = 82
          end
          object b_add: TcxButton
            Left = 643
            Top = 20
            Width = 55
            Height = 22
            Action = at_add
            LookAndFeel.Kind = lfOffice11
            TabOrder = 4
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object b_save: TcxButton
            Left = 699
            Top = 19
            Width = 59
            Height = 23
            Action = at_save
            Caption = #3618#3639#3609#3618#3633#3609'(F9)'
            LookAndFeel.Kind = lfOffice11
            TabOrder = 6
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object b_cancel: TcxButton
            Left = 759
            Top = 19
            Width = 67
            Height = 23
            Action = at_cancel
            LookAndFeel.Kind = lfOffice11
            TabOrder = 7
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object b_clear: TcxButton
            Left = 599
            Top = 44
            Width = 63
            Height = 23
            Action = at_clear
            LookAndFeel.Kind = lfOffice11
            TabOrder = 8
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object b_print: TcxButton
            Left = 663
            Top = 44
            Width = 75
            Height = 23
            Action = at_saveall
            LookAndFeel.Kind = lfOffice11
            TabOrder = 9
          end
          object cxButton2: TcxButton
            Left = 739
            Top = 44
            Width = 75
            Height = 23
            Action = at_doc
            LookAndFeel.Kind = lfOffice11
            TabOrder = 10
          end
          object cb_preview: TcxCheckBox
            Left = 324
            Top = 45
            Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
            State = cbsChecked
            TabOrder = 11
            Transparent = True
            Width = 79
          end
          object cb_thai_eng: TcxCheckBox
            Left = 404
            Top = 45
            Caption = #3652#3607#3618'/Eng'
            State = cbsChecked
            TabOrder = 12
            Transparent = True
            Width = 70
          end
          object ce_dis_amt: TcxCurrencyEdit
            Tag = 1
            Left = 546
            Top = 20
            EditValue = 0.000000000000000000
            Enabled = False
            Properties.AssignedValues.DisplayFormat = True
            Style.LookAndFeel.Kind = lfOffice11
            StyleDisabled.Color = 16444124
            StyleDisabled.LookAndFeel.Kind = lfOffice11
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.Kind = lfOffice11
            StyleHot.LookAndFeel.Kind = lfOffice11
            TabOrder = 2
            OnKeyDown = ce_dis_amtKeyDown
            Width = 63
          end
          object cb_vat: TcxComboBox
            Left = 488
            Top = 45
            Properties.Items.Strings = (
              #3652#3617#3656#3588#3636#3604' VAT '
              'VAT '#3619#3623#3617#3651#3609
              'VAT '#3619#3623#3617#3609#3629#3585)
            Properties.OnChange = cb_vatPropertiesChange
            TabOrder = 13
            Text = #3652#3617#3656#3588#3636#3604' VAT '
            Visible = False
            Width = 108
          end
          object e_discount_type: TcxComboBox
            Tag = 1
            Left = 610
            Top = 20
            Enabled = False
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '%'
              #3647)
            Properties.MaxLength = 0
            Style.Color = 8421631
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 3
            Text = '%'
            OnKeyDown = ce_amtKeyDown
            Width = 32
          end
          object cbCheck: TcxCheckBox
            Left = 819
            Top = 45
            Caption = #3614#3636#3617#3614#3660#3651#3610#3629#3609#3640#3650#3617#3607#3609#3610#3633#3605#3619
            TabOrder = 14
            Width = 121
          end
        end
      end
      object cxPageControl4: TcxPageControl
        Left = 0
        Top = 480
        Width = 925
        Height = 39
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet4
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.NativeStyle = False
        ExplicitWidth = 831
        ClientRectBottom = 39
        ClientRectRight = 925
        ClientRectTop = 0
        object cxTabSheet4: TcxTabSheet
          Caption = 'cxTabSheet4'
          ImageIndex = 0
          ExplicitWidth = 831
          object Label2: TLabel
            Left = 267
            Top = 14
            Width = 24
            Height = 13
            Caption = 'Total'
            Transparent = True
          end
          object Label8: TLabel
            Left = 397
            Top = 13
            Width = 64
            Height = 13
            Caption = 'Include VAT.'
            Transparent = True
          end
          object Label9: TLabel
            Left = 564
            Top = 13
            Width = 44
            Height = 13
            Caption = 'Total Net'
            Transparent = True
          end
          object b_close: TcxButton
            Left = 754
            Top = 8
            Width = 75
            Height = 25
            Caption = #3611#3636#3604
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
            OnClick = b_closeClick
          end
          object ce_total: TcxCurrencyEdit
            Left = 299
            Top = 10
            Properties.DisplayFormat = '#,##0.00'
            TabOrder = 1
            Width = 92
          end
          object ce_include_vat: TcxCurrencyEdit
            Left = 465
            Top = 10
            Properties.DisplayFormat = '#,##0.00'
            TabOrder = 2
            Width = 92
          end
          object ce_total_net: TcxCurrencyEdit
            Left = 615
            Top = 10
            Properties.DisplayFormat = '#,##0.00'
            TabOrder = 3
            Width = 92
          end
        end
      end
    end
  end
  object al_main: TActionList
    Left = 381
    Top = 190
    object at_add: TAction
      Caption = #3648#3614#3636#3656#3617'(F5)'
      ShortCut = 116
      OnExecute = at_addExecute
    end
    object at_save: TAction
      Caption = #3610#3633#3609#3607#3638#3585'(F9)'
      Enabled = False
      ShortCut = 120
      OnExecute = at_saveExecute
    end
    object at_cancel: TAction
      Caption = #3618#3585#3648#3621#3636#3585'(F8)'
      Enabled = False
      ShortCut = 119
      OnExecute = at_cancelExecute
    end
    object at_clear: TAction
      Caption = #3621#3657#3634#3591#3588#3656#3634'(F12)'
      ShortCut = 123
      OnExecute = at_clearExecute
    end
    object at_doc: TAction
      Caption = #3629#3629#3585#3648#3629#3585#3626#3634#3619
      Enabled = False
      OnExecute = at_docExecute
    end
    object at_close: TAction
      Caption = 'at_close'
    end
    object at_add1: TAction
      Caption = #3648#3614#3636#3656#3617'(F2)'
      ShortCut = 113
      OnExecute = at_add1Execute
    end
    object at_print: TAction
      Caption = #3614#3636#3617#3614#3660'(Ctrl+P)'
      ShortCut = 16464
      OnExecute = at_printExecute
    end
    object at_search_op_hn: TAction
      Caption = #3588#3657#3609#3627#3634'(Ctrl+S)'
      ShortCut = 16467
      OnExecute = at_search_op_hnExecute
    end
    object at_saveall: TAction
      Caption = #3610#3633#3609#3607#3638#3585
      OnExecute = at_saveallExecute
    end
    object at_addall: TAction
      Caption = #3648#3614#3636#3656#3617
      OnExecute = at_addallExecute
    end
    object at_doc_cancel: TAction
      Caption = #3618#3585#3648#3621#3636#3585
      Enabled = False
    end
    object at_document: TAction
      Caption = #3627#3609#3633#3591#3626#3639#3629#3626#3635#3588#3633#3597
      OnExecute = at_documentExecute
    end
  end
  object md_list: TdxMemData
    Indexes = <>
    SortOptions = []
    AfterPost = md_listAfterPost
    Left = 109
    Top = 144
    object md_listmd_date: TDateTimeField
      FieldName = 'md_date'
    end
    object md_listfn_cd: TStringField
      FieldName = 'fn_cd'
      Size = 6
    end
    object md_listfn_des: TStringField
      FieldName = 'fn_des'
      Size = 60
    end
    object md_listmd_amt: TFloatField
      FieldName = 'md_amt'
    end
    object md_listad_dis_amt: TFloatField
      FieldName = 'ad_dis_amt'
    end
  end
  object ds_list: TDataSource
    DataSet = md_list
    Left = 195
    Top = 152
  end
  object cds_fn_code: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 273
    Top = 139
  end
  object ds_fn_code: TDataSource
    DataSet = cds_fn_code
    Left = 356
    Top = 141
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 135
    Top = 289
  end
  object cds_genno: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = dm_master.socket_conn
    Left = 230
    Top = 291
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 338
    Top = 298
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 407
    Top = 301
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
    Left = 307
    Top = 222
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A005400660072006D004500780074007200610001001A0E340E
      250E1E0E340E400E280E290E010001000D000A00630078005400610062005300
      6800650065007400310001006300780054006100620053006800650065007400
      3100010001000D000A0063007800470072006900640031004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0031000100
      270E310E190E170E350E480E010001000D000A00630078004700720069006400
      3100440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0032000100230E2B0E310E2A0E010E320E230E400E070E340E190E
      010001000D000A00630078004700720069006400310044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E0033000100230E
      320E220E230E300E400E2D0E350E220E140E010001000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0034000100080E330E190E270E190E400E070E340E
      190E010001000D000A0063007800470072006900640031004C00650076006500
      6C0031000100010001000D000A00630078005400610062005300680065006500
      7400320001006300780054006100620053006800650065007400320001000100
      0D000A004C006100620065006C00310001000A0E370E480E2D0E20003A000100
      01000D000A004C006100620065006C003700010048004E0020003A0001000100
      0D000A0063007800540061006200530068006500650074003300010063007800
      540061006200530068006500650074003300010001000D000A004C0061006200
      65006C0033000100230E320E220E010E320E230E010001000D000A004C006100
      620065006C0034000100080E330E190E270E190E400E070E340E190E01000100
      0D000A004C006100620065006C0035000100040E330E2D0E180E340E1A0E320E
      220E010001000D000A0063007800540061006200530068006500650074003400
      010063007800540061006200530068006500650074003400010001000D000A00
      62005F0063006C006F007300650001001B0E340E140E010001000D000A006100
      74005F006100640064000100400E1E0E340E480E210E28004600350029000100
      01000D000A00610074005F00730061007600650001001A0E310E190E170E360E
      010E2800460039002900010001000D000A00610074005F00630061006E006300
      65006C000100220E010E400E250E340E010E2800460038002900010001000D00
      0A00610074005F0063006C006500610072000100250E490E320E070E040E480E
      320E28004600310032002900010001000D000A00610074005F0064006F006300
      01002D0E2D0E010E400E2D0E010E2A0E320E230E010001000D000A0061007400
      5F0063006C006F00730065000100610074005F0063006C006F00730065000100
      01000D000A00610074005F0061006400640031000100400E1E0E340E480E210E
      2800460032002900010001000D000A00610074005F007000720069006E007400
      01001E0E340E210E1E0E4C0E28004300740072006C002B005000290001000100
      0D000A00610074005F007300650061007200630068005F006F0070005F006800
      6E000100040E490E190E2B0E320E28004300740072006C002B00530029000100
      01000D000A00610074005F00730061007600650061006C006C0001001A0E310E
      190E170E360E010E010001000D000A00610074005F0061006400640061006C00
      6C000100400E1E0E340E480E210E010001000D000A0063007800470072006900
      64003100440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E00350001002A0E480E270E190E250E140E010001000D000A00
      4C006100620065006C00360001002A0E480E270E190E250E140E010001000D00
      0A00630062005F0070007200650076006900650077000100140E390E010E480E
      2D0E190E1E0E340E210E1E0E4C0E010001000D000A00630062005F0074006800
      610069005F0065006E0067000100440E170E220E2F0045006E00670001000100
      0D000A004C006100620065006C003200010054006F00740061006C0001000100
      0D000A004C006100620065006C003800010049006E0063006C00750064006500
      20005600410054002E00010001000D000A004C006100620065006C0039000100
      54006F00740061006C0020004E0065007400010001000D000A00610074005F00
      64006F0063005F00630061006E00630065006C000100220E010E400E250E340E
      010E010001000D000A00610074005F0064006F00630075006D0065006E007400
      01002B0E190E310E070E2A0E370E2D0E2A0E330E040E310E0D0E010001000D00
      0A0073007400480069006E00740073005F0055006E00690063006F0064006500
      0D000A005400660072006D00450078007400720061000100010001000D000A00
      63007800500061006700650043006F006E00740072006F006C00310001000100
      01000D000A006300780054006100620053006800650065007400310001000100
      01000D000A0063007800470072006900640031000100010001000D000A006300
      7800500061006700650043006F006E00740072006F006C003200010001000100
      0D000A0063007800540061006200530068006500650074003200010001000100
      0D000A004C006100620065006C0031000100010001000D000A004C0061006200
      65006C0037000100010001000D000A0065005F006E0061006D00650001000100
      01000D000A0065005F0068006E000100010001000D000A006300780050006100
      6700650043006F006E00740072006F006C0033000100010001000D000A006300
      78005400610062005300680065006500740033000100010001000D000A004C00
      6100620065006C0033000100010001000D000A004C006100620065006C003400
      0100010001000D000A004C006100620065006C0035000100010001000D000A00
      65005F0066006E005F006400650073000100010001000D000A0065005F006600
      6E005F00630064000100010001000D000A00630065005F0061006D0074000100
      010001000D000A0063007800500061006700650043006F006E00740072006F00
      6C0034000100010001000D000A00630078005400610062005300680065006500
      740034000100010001000D000A0062005F0063006C006F007300650001000100
      01000D000A00610074005F006100640064000100010001000D000A0061007400
      5F0073006100760065000100010001000D000A00610074005F00630061006E00
      630065006C000100010001000D000A00610074005F0063006C00650061007200
      0100010001000D000A00610074005F0064006F0063000100010001000D000A00
      610074005F0063006C006F00730065000100010001000D000A00610074005F00
      61006400640031000100010001000D000A00610074005F007000720069006E00
      74000100010001000D000A00610074005F007300650061007200630068005F00
      6F0070005F0068006E000100010001000D000A00610074005F00730061007600
      650061006C006C000100010001000D000A00610074005F006100640064006100
      6C006C000100010001000D000A004C006100620065006C003600010001000100
      0D000A00630062005F0070007200650076006900650077000100010001000D00
      0A00630062005F0074006800610069005F0065006E0067000100010001000D00
      0A00630065005F006400690073005F0061006D0074000100010001000D000A00
      630062005F007600610074000100010001000D000A004C006100620065006C00
      32000100010001000D000A004C006100620065006C0038000100010001000D00
      0A004C006100620065006C0039000100010001000D000A00630065005F007400
      6F00740061006C000100010001000D000A00630065005F0069006E0063006C00
      7500640065005F007600610074000100010001000D000A00630065005F007400
      6F00740061006C005F006E00650074000100010001000D000A00610074005F00
      64006F0063005F00630061006E00630065006C000100010001000D000A006100
      74005F0064006F00630075006D0065006E0074000100010001000D000A007300
      740044006900730070006C00610079004C006100620065006C0073005F005500
      6E00690063006F00640065000D000A006D0064005F006C006900730074006D00
      64005F00640061007400650001006D0064005F00640061007400650001000100
      0D000A006D0064005F006C0069007300740066006E005F006300640001006600
      6E005F0063006400010001000D000A006D0064005F006C006900730074006600
      6E005F00640065007300010066006E005F00640065007300010001000D000A00
      6D0064005F006C006900730074006D0064005F0061006D00740001006D006400
      5F0061006D007400010001000D000A006D0064005F006C006900730074006100
      64005F006400690073005F0061006D0074000100610064005F00640069007300
      5F0061006D007400010001000D000A007300740046006F006E00740073005F00
      55006E00690063006F00640065000D000A005400660072006D00450078007400
      7200610001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D0061000D000A006300780042007500740074006F00
      6E00310001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D0061000D000A006300780042007500740074006F00
      6E00330001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D0061000D000A004C006100620065006C0033000100
      4D0053002000530061006E007300200053006500720069006600010054006100
      68006F006D0061000D000A004C006100620065006C00340001004D0053002000
      530061006E00730020005300650072006900660001005400610068006F006D00
      61000D000A004C006100620065006C00350001004D0053002000530061006E00
      730020005300650072006900660001005400610068006F006D0061000D000A00
      62005F0061006400640001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D0061000D000A0062005F0073006100
      7600650001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D0061000D000A0062005F00630061006E0063006500
      6C0001004D0053002000530061006E0073002000530065007200690066000100
      5400610068006F006D0061000D000A0062005F0063006C006500610072000100
      4D0053002000530061006E007300200053006500720069006600010054006100
      68006F006D0061000D000A004C006100620065006C00360001004D0053002000
      530061006E00730020005300650072006900660001005400610068006F006D00
      610001000D000A00730074004D0075006C00740069004C0069006E0065007300
      5F0055006E00690063006F00640065000D000A0065005F006E0061006D006500
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0068006E00
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0066006E00
      5F006400650073002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      65005F0066006E005F00630064002E00500072006F0070006500720074006900
      650073002E004C006F006F006B00750070004900740065006D00730001000100
      01000D000A00630062005F007600610074002E00500072006F00700065007200
      74006900650073002E004900740065006D00730001002200440E210E480E040E
      340E140E2000560041005400200022002C0022005600410054002000230E270E
      210E430E190E22002C0022005600410054002000230E270E210E190E2D0E010E
      2200010001000D000A007300740044006C006700730043006100700074006900
      6F006E0073005F0055006E00690063006F00640065000D000A00570061007200
      6E0069006E00670001005700610072006E0069006E006700010001000D000A00
      4500720072006F00720001004500720072006F007200010001000D000A004900
      6E0066006F0072006D006100740069006F006E00010049006E0066006F007200
      6D006100740069006F006E00010001000D000A0043006F006E00660069007200
      6D00010043006F006E006600690072006D00010001000D000A00590065007300
      01002600590065007300010001000D000A004E006F00010026004E006F000100
      01000D000A004F004B0001004F004B00010001000D000A00430061006E006300
      65006C000100430061006E00630065006C00010001000D000A00410062006F00
      7200740001002600410062006F0072007400010001000D000A00520065007400
      720079000100260052006500740072007900010001000D000A00490067006E00
      6F007200650001002600490067006E006F0072006500010001000D000A004100
      6C006C000100260041006C006C00010001000D000A004E006F00200054006F00
      200041006C006C0001004E0026006F00200074006F00200041006C006C000100
      01000D000A00590065007300200054006F00200041006C006C00010059006500
      7300200074006F002000260041006C006C00010001000D000A00480065006C00
      700001002600480065006C007000010001000D000A0073007400530074007200
      69006E00670073005F0055006E00690063006F00640065000D000A0073007400
      4F00740068006500720053007400720069006E00670073005F0055006E006900
      63006F00640065000D000A005400660072006D00450078007400720061002E00
      480065006C007000460069006C0065000100010001000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0031002E0041006C007400650072006E0061007400
      6500430061007000740069006F006E000100010001000D000A00730074004C00
      6F00630061006C00650073005F0055006E00690063006F00640065000D000A00
      7300740043006F006C006C0065006300740069006F006E0073005F0055006E00
      690063006F00640065000D000A00630078004700720069006400310044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      33002E00500072006F0070006500720074006900650073002E004C0069007300
      740043006F006C0075006D006E0073005B0030005D002E004300610070007400
      69006F006E00010066006E005F00640065007300740068006900010001000D00
      0A006300780047007200690064003100440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0033002E00500072006F007000
      6500720074006900650073002E004C0069007300740043006F006C0075006D00
      6E0073005B0030005D002E004600690065006C0064004E0061006D0065000100
      66006E005F00640065007300740068006900010001000D000A0065005F006600
      6E005F00630064002E00500072006F0070006500720074006900650073002E00
      42007500740074006F006E0073005B0030005D002E0043006100700074006900
      6F006E000100010001000D000A00730074004300680061007200530065007400
      73005F0055006E00690063006F00640065000D000A005400660072006D004500
      78007400720061000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      52005300450054000D000A006300780042007500740074006F006E0031000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000D00
      0A006300780042007500740074006F006E003300010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F0043004800410052005300450054000D000A004C00610062006500
      6C0033000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      450054000D000A004C006100620065006C003400010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F0043004800410052005300450054000D000A004C00610062006500
      6C0035000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      450054000D000A0062005F006100640064000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F0043004800410052005300450054000D000A0062005F00730061007600
      65000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      54000D000A0062005F00630061006E00630065006C0001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F0043004800410052005300450054000D000A0062005F006300
      6C006500610072000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      52005300450054000D000A004C006100620065006C0036000100440045004600
      410055004C0054005F0043004800410052005300450054000100440045004600
      410055004C0054005F00430048004100520053004500540001000D000A00}
  end
  object cds_sum: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 463
    Top = 142
  end
end
