object MasterDefPay: TMasterDefPay
  Left = 0
  Top = 0
  Width = 451
  Height = 304
  Align = alClient
  TabOrder = 0
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 451
    Height = 39
    Align = alTop
    TabOrder = 0
    Visible = False
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 39
    ClientRectRight = 451
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object b_search: TcxButton
        Left = 459
        Top = 10
        Width = 75
        Height = 21
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 0
        OnClick = b_searchClick
      end
    end
  end
  object cxPageControl3: TcxPageControl
    Left = 0
    Top = 188
    Width = 451
    Height = 116
    Align = alBottom
    TabOrder = 1
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 116
    ClientRectRight = 451
    ClientRectTop = 0
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label2: TLabel
        Left = 23
        Top = 53
        Width = 59
        Height = 13
        Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 470
        Top = 53
        Width = 41
        Height = 13
        Caption = #3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
        Transparent = True
      end
      object Label4: TLabel
        Left = 579
        Top = 53
        Width = 20
        Height = 13
        Caption = #3610#3634#3607
        Transparent = True
      end
      object Label31: TLabel
        Left = 23
        Top = 9
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
      end
      object Label1: TLabel
        Left = 53
        Top = 31
        Width = 28
        Height = 13
        Caption = #3626#3636#3607#3608#3636#3660' :'
        Transparent = True
      end
      object e_fn_des: TcxTextEdit
        Left = 168
        Top = 50
        Enabled = False
        ParentColor = True
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 4
        Width = 297
      end
      object hbe_code: THisButtonEdit
        Tag = 1
        Left = 84
        Top = 50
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
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 2
        Width = 84
      end
      object b_add: TcxButton
        Left = 85
        Top = 79
        Width = 75
        Height = 25
        Caption = #3648#3614#3636#3656#3617
        Enabled = False
        TabOrder = 5
        OnClick = b_addClick
      end
      object b_edit: TcxButton
        Left = 162
        Top = 79
        Width = 75
        Height = 25
        Caption = #3649#3585#3657#3652#3586
        Enabled = False
        TabOrder = 6
        OnClick = b_editClick
      end
      object b_save: TcxButton
        Left = 393
        Top = 79
        Width = 75
        Height = 25
        Caption = #3610#3633#3609#3607#3638#3585
        Enabled = False
        TabOrder = 7
        OnClick = b_saveClick
      end
      object b_cancel: TcxButton
        Left = 239
        Top = 79
        Width = 75
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585
        Enabled = False
        TabOrder = 8
        OnClick = b_cancelClick
      end
      object b_del: TcxButton
        Left = 316
        Top = 79
        Width = 75
        Height = 25
        Caption = #3621#3610
        Enabled = False
        TabOrder = 9
      end
      object ce_amt: TcxCurrencyEdit
        Left = 517
        Top = 50
        EditValue = 0.000000000000000000
        Enabled = False
        Properties.DisplayFormat = '0.00'
        StyleDisabled.Color = 16768443
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 59
      end
      object e_hospital_cd: THisButtonEdit
        Left = 84
        Top = 6
        HISProperties.DataSource = dm_master.ds_cmp
        HISProperties.Lookup = e_hospital
        HISProperties.FieldsName = 'pb_cmp_cd;pb_cmp_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3650#3619#3591#3614#3618#3634#3610#3634#3621'"'
        HISProperties.FieldsEngCaption = '"Code";"Hospital"'
        HISProperties.ReturnValue = 'pb_cmp_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'pb_cmp_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'pb_cmp_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.CharCase = ecUpperCase
        Properties.ClickKey = 40
        Style.Color = 16768443
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 0
        Width = 84
      end
      object e_hospital: TcxTextEdit
        Left = 168
        Top = 6
        Enabled = False
        Style.TextColor = clWindowText
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 10
        Width = 297
      end
      object e_pay_cd: THisButtonEdit
        Tag = 1
        Left = 84
        Top = 28
        HISProperties.DataSource = dm_master.ds_def_pay
        HISProperties.Lookup = e_pay_des
        HISProperties.FieldsName = 'fn_pay_cd2;fn_pay_des2'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd2'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd2'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des2'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Style.Color = 16768443
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 1
        Width = 84
      end
      object e_pay_des: TcxTextEdit
        Left = 168
        Top = 28
        Enabled = False
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 11
        Width = 297
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 39
    Width = 451
    Height = 149
    Align = alClient
    TabOrder = 2
    LookAndFeel.NativeStyle = False
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_def_pay
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Indicator = True
      object cxGrid1DBTableView1CompanyDes: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607
        DataBinding.FieldName = 'pb_cmp_des'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 186
      end
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'fn_pay_cd'
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'fn_pay_des'
        HeaderAlignmentHorz = taCenter
        Width = 193
      end
      object cxGrid1DBTableView1fn_cd: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_cd'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object cxGrid1DBTableView1fn_Des: TcxGridDBColumn
        Caption = #3588#3635#3629#3608#3636#3610#3634#3618
        DataBinding.FieldName = 'fn_des'
        HeaderAlignmentHorz = taCenter
        Width = 302
      end
      object cxGrid1DBTableView1fn_amt: TcxGridDBColumn
        Caption = #3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
        DataBinding.FieldName = 'fn_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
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
  object cds_def_pay: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_def_payAfterScroll
    Left = 94
    Top = 99
  end
  object ds_def_pay: TDataSource
    DataSet = cds_def_pay
    Left = 184
    Top = 99
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 162
    Top = 168
  end
end
