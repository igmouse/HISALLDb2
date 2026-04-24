object MasterARConditionFra: TMasterARConditionFra
  Left = 0
  Top = 0
  Width = 789
  Height = 553
  Align = alClient
  TabOrder = 0
  ExplicitWidth = 451
  ExplicitHeight = 304
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 789
    Height = 39
    Align = alTop
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ExplicitWidth = 451
    ClientRectBottom = 39
    ClientRectRight = 789
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitWidth = 451
      object Label1: TLabel
        Left = 9
        Top = 12
        Width = 35
        Height = 13
        Caption = #3610#3619#3636#3625#3633#3607' :'
        Transparent = True
      end
      object e_ardes: TcxTextEdit
        Left = 133
        Top = 9
        Enabled = False
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 0
        Width = 375
      end
      object b_search: TcxButton
        Left = 512
        Top = 9
        Width = 75
        Height = 21
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 1
        OnClick = b_searchClick
      end
      object e_ar_cd: THisButtonEdit
        Tag = 1
        Left = 46
        Top = 9
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ardes
        HISProperties.FieldsName = 'ar_cd;ar_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'ar_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'ar_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'ar_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 2
        Width = 85
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 39
    Width = 789
    Height = 514
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = ts_ipd
    Properties.CustomButtons.Buttons = <>
    LookAndFeel.NativeStyle = False
    ExplicitWidth = 451
    ExplicitHeight = 265
    ClientRectBottom = 514
    ClientRectRight = 789
    ClientRectTop = 24
    object ts_opd: TcxTabSheet
      Caption = ' '#3588#3609#3652#3586#3657#3609#3629#3585' '
      ImageIndex = 0
      ExplicitWidth = 451
      ExplicitHeight = 241
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 789
        Height = 412
        Align = alClient
        TabOrder = 0
        LookAndFeel.NativeStyle = False
        ExplicitWidth = 451
        ExplicitHeight = 163
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = ds_dis_opd
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGrid1DBTableView1fn_cd: TcxGridDBColumn
            Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'FN_CODE'
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 86
          end
          object cxGrid1DBTableView1fn_des: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            DataBinding.FieldName = 'FN_CODE'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'fn_cd'
            Properties.ListColumns = <
              item
                FieldName = 'fn_desthi'
              end>
            Properties.ListSource = dm_master.ds_fn_code
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 332
          end
          object cxGrid1DBTableView1fn_discount: TcxGridDBColumn
            Caption = #3626#3656#3623#3609#3621#3604'( % )'
            DataBinding.FieldName = 'AR_DISCOUNT'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 98
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object cxPageControl3: TcxPageControl
        Left = 0
        Top = 412
        Width = 789
        Height = 78
        Align = alBottom
        TabOrder = 1
        Properties.ActivePage = cxTabSheet2
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.NativeStyle = False
        ExplicitTop = 163
        ExplicitWidth = 451
        ClientRectBottom = 78
        ClientRectRight = 789
        ClientRectTop = 0
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          ExplicitWidth = 451
          object Label2: TLabel
            Left = 26
            Top = 15
            Width = 52
            Height = 13
            Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            Transparent = True
          end
          object Label3: TLabel
            Left = 472
            Top = 16
            Width = 33
            Height = 13
            Caption = #3626#3656#3623#3609#3621#3604
            Transparent = True
          end
          object Label4: TLabel
            Left = 562
            Top = 16
            Width = 11
            Height = 13
            Caption = '%'
            Transparent = True
          end
          object e_fn_des: TcxTextEdit
            Left = 170
            Top = 13
            Enabled = False
            ParentColor = True
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.Color = 16444124
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.NativeStyle = False
            StyleHot.LookAndFeel.NativeStyle = False
            TabOrder = 0
            Width = 293
          end
          object hbe_code: THisButtonEdit
            Tag = 1
            Left = 84
            Top = 13
            HISProperties.DataSource = dm_master.ds_fn_code
            HISProperties.Lookup = e_fn_des
            HISProperties.FieldsName = 'fn_cd_des;fn_cd;fn_desthi;fn_deseng'
            HISProperties.FieldsCaption = '"'#3619#3627#3633#3626' 1";"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3652#3607#3618'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3629#3633#3591#3585#3620#3625'"'
            HISProperties.FieldsEngCaption = '"Code 1";"Code";"Thai desception";"English desception"'
            HISProperties.ReturnValue = 'fn_cd'
            HISProperties.FieldsHeaderWidth = '70;50;200;200'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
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
            Style.Color = 16768443
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.Color = 16768443
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.NativeStyle = False
            StyleHot.LookAndFeel.NativeStyle = False
            TabOrder = 1
            Width = 84
          end
          object se_discount: TcxSpinEdit
            Left = 510
            Top = 13
            Enabled = False
            Properties.MaxValue = 100.000000000000000000
            Properties.MinValue = 1.000000000000000000
            Style.Color = 16768443
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.Color = 16768443
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleFocused.LookAndFeel.NativeStyle = False
            StyleHot.LookAndFeel.NativeStyle = False
            TabOrder = 2
            Value = 1
            Width = 50
          end
          object b_add: TcxButton
            Left = 85
            Top = 42
            Width = 75
            Height = 25
            Caption = #3648#3614#3636#3656#3617
            Enabled = False
            TabOrder = 3
            OnClick = b_addClick
          end
          object b_edit: TcxButton
            Left = 162
            Top = 42
            Width = 75
            Height = 25
            Caption = #3649#3585#3657#3652#3586
            Enabled = False
            TabOrder = 4
            OnClick = b_editClick
          end
          object b_save: TcxButton
            Left = 393
            Top = 42
            Width = 75
            Height = 25
            Caption = #3610#3633#3609#3607#3638#3585
            Enabled = False
            TabOrder = 5
            OnClick = b_saveClick
          end
          object b_cancel: TcxButton
            Left = 239
            Top = 42
            Width = 75
            Height = 25
            Caption = #3618#3585#3648#3621#3636#3585
            Enabled = False
            TabOrder = 6
            OnClick = b_cancelClick
          end
          object b_del: TcxButton
            Left = 316
            Top = 42
            Width = 75
            Height = 25
            Caption = #3621#3610
            Enabled = False
            TabOrder = 7
            OnClick = b_delClick
          end
          object b_print: TcxButton
            Left = 471
            Top = 42
            Width = 75
            Height = 25
            Caption = #3614#3636#3617#3614#3660
            TabOrder = 8
            OnClick = b_printClick
          end
        end
      end
    end
    object ts_ipd: TcxTabSheet
      Caption = ' '#3588#3609#3652#3586#3657#3651#3609' '
      ImageIndex = 1
      object cxPageControl5: TcxPageControl
        Left = 0
        Top = 412
        Width = 789
        Height = 78
        Align = alBottom
        TabOrder = 0
        Properties.ActivePage = cxTabSheet3
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.NativeStyle = False
        ClientRectBottom = 78
        ClientRectRight = 789
        ClientRectTop = 0
        object cxTabSheet3: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          object Label5: TLabel
            Left = 26
            Top = 15
            Width = 52
            Height = 13
            Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            Transparent = True
          end
          object Label6: TLabel
            Left = 472
            Top = 16
            Width = 33
            Height = 13
            Caption = #3626#3656#3623#3609#3621#3604
            Transparent = True
          end
          object Label7: TLabel
            Left = 562
            Top = 16
            Width = 11
            Height = 13
            Caption = '%'
            Transparent = True
          end
          object e_fn_des1: TcxTextEdit
            Left = 170
            Top = 13
            Enabled = False
            ParentColor = True
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.Color = 16444124
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.NativeStyle = False
            StyleHot.LookAndFeel.NativeStyle = False
            TabOrder = 0
            Width = 293
          end
          object hbe_code1: THisButtonEdit
            Tag = 1
            Left = 84
            Top = 13
            HISProperties.DataSource = dm_master.ds_fn_code
            HISProperties.Lookup = e_fn_des1
            HISProperties.FieldsName = 'fn_cd_des;fn_cd;fn_desthi;fn_deseng'
            HISProperties.FieldsCaption = '"'#3619#3627#3633#3626' 1";"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3652#3607#3618'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3629#3633#3591#3585#3620#3625'"'
            HISProperties.FieldsEngCaption = '"Code 1";"Code";"Thai desception";"English desception"'
            HISProperties.ReturnValue = 'fn_cd'
            HISProperties.FieldsHeaderWidth = '70;50;200;200'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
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
            Style.Color = 16768443
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.Color = 16768443
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.TextColor = clBlack
            StyleFocused.LookAndFeel.NativeStyle = False
            StyleHot.LookAndFeel.NativeStyle = False
            TabOrder = 1
            Width = 84
          end
          object se_discount1: TcxSpinEdit
            Left = 510
            Top = 13
            Enabled = False
            Properties.MaxValue = 100.000000000000000000
            Properties.MinValue = 1.000000000000000000
            Style.Color = 16768443
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.Color = 16768443
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleFocused.LookAndFeel.NativeStyle = False
            StyleHot.LookAndFeel.NativeStyle = False
            TabOrder = 2
            Value = 1
            Width = 50
          end
          object b_add1: TcxButton
            Left = 86
            Top = 41
            Width = 75
            Height = 25
            Caption = #3648#3614#3636#3656#3617
            Enabled = False
            TabOrder = 3
            OnClick = b_add1Click
          end
          object b_edit1: TcxButton
            Left = 162
            Top = 42
            Width = 75
            Height = 25
            Caption = #3649#3585#3657#3652#3586
            Enabled = False
            TabOrder = 4
            OnClick = b_edit1Click
          end
          object b_save1: TcxButton
            Left = 393
            Top = 42
            Width = 75
            Height = 25
            Caption = #3610#3633#3609#3607#3638#3585
            Enabled = False
            TabOrder = 5
            OnClick = b_save1Click
          end
          object b_cancel1: TcxButton
            Left = 239
            Top = 42
            Width = 75
            Height = 25
            Caption = #3618#3585#3648#3621#3636#3585
            Enabled = False
            TabOrder = 6
            OnClick = b_cancel1Click
          end
          object b_del1: TcxButton
            Left = 316
            Top = 42
            Width = 75
            Height = 25
            Caption = #3621#3610
            Enabled = False
            TabOrder = 7
            OnClick = b_del1Click
          end
          object b_print1: TcxButton
            Left = 471
            Top = 42
            Width = 75
            Height = 25
            Caption = #3614#3636#3617#3614#3660
            TabOrder = 8
            OnClick = b_printClick
          end
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 789
        Height = 412
        Align = alClient
        TabOrder = 1
        LookAndFeel.NativeStyle = False
        object cxGridDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = ds_dis_ipd
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'FN_CODE'
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 86
          end
          object cxGridDBColumn2: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            DataBinding.FieldName = 'FN_CODE'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'fn_cd'
            Properties.ListColumns = <
              item
                FieldName = 'fn_desthi'
              end>
            Properties.ListSource = dm_master.ds_fn_code
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 332
          end
          object cxGridDBColumn3: TcxGridDBColumn
            Caption = #3626#3656#3623#3609#3621#3604'( % )'
            DataBinding.FieldName = 'AR_DISCOUNT'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 98
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
  object cds_dis_opd: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_dis_opdAfterScroll
    Left = 94
    Top = 99
  end
  object ds_dis_opd: TDataSource
    DataSet = cds_dis_opd
    Left = 184
    Top = 99
  end
  object cds_dis_ipd: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_dis_ipdAfterScroll
    Left = 122
    Top = 162
  end
  object ds_dis_ipd: TDataSource
    DataSet = cds_dis_ipd
    Left = 208
    Top = 162
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 305
    Top = 42
  end
end
