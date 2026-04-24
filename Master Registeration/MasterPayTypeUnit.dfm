object FraMasterPayType: TFraMasterPayType
  Left = 0
  Top = 0
  Width = 451
  Height = 304
  Align = alClient
  TabOrder = 0
  object gPayMessageType: TcxGrid
    Left = 0
    Top = 0
    Width = 451
    Height = 146
    Align = alClient
    TabOrder = 0
    object gPayMessageTypeDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = dsPayMessage
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.ColumnAutoWidth = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object gPayMessageTypeCompany: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607
        DataBinding.FieldName = 'pb_cmp_des'
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 159
      end
      object gPayMessageTypePay: TcxGridDBColumn
        Caption = #3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'fn_pay_des'
        HeaderAlignmentHorz = taCenter
        Width = 154
      end
      object gPayMessageTypeShow: TcxGridDBColumn
        Caption = 'Show'
        DataBinding.FieldName = 'fn_show_sts'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'T'
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object gPayMessageTypeShowMessage: TcxGridDBColumn
        Caption = 'Show Message'
        DataBinding.FieldName = 'fn_show_message'
        HeaderAlignmentHorz = taCenter
        Width = 331
      end
    end
    object gPayMessageTypeLevel1: TcxGridLevel
      GridView = gPayMessageTypeDBTableView1
    end
  end
  object pcMain: TcxPageControl
    Left = 0
    Top = 146
    Width = 451
    Height = 158
    Align = alBottom
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 154
    ClientRectLeft = 4
    ClientRectRight = 447
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label31: TLabel
        Left = 52
        Top = 18
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
      end
      object Label131: TLabel
        Left = 83
        Top = 42
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660' :'
        Transparent = True
      end
      object Label1: TLabel
        Left = 33
        Top = 86
        Width = 78
        Height = 13
        Alignment = taRightJustify
        Caption = 'Show Message :'
        Transparent = True
      end
      object e_hospital_cd: THisButtonEdit
        Left = 113
        Top = 15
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
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 0
        Text = 'E_HOSPITAL_CD'
        Width = 55
      end
      object e_hospital: TcxTextEdit
        Left = 168
        Top = 15
        Enabled = False
        Style.TextColor = clWindowText
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 268
      end
      object e_right_cd: THisButtonEdit
        Tag = 1
        Left = 113
        Top = 39
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_right
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 1
        Text = 'EDB_RIGHT_CD'
        Width = 55
      end
      object e_right: TcxTextEdit
        Left = 168
        Top = 39
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 5
        Width = 268
      end
      object cbShowMessage: TcxCheckBox
        Left = 113
        Top = 61
        Caption = 'Show'
        Enabled = False
        TabOrder = 2
        Transparent = True
        Width = 55
      end
      object eShowMessage: TcxTextEdit
        Left = 113
        Top = 83
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Text = 'eShowMessage'
        Width = 323
      end
      object bAdd: TcxButton
        Left = 113
        Top = 116
        Width = 75
        Height = 23
        Caption = #3648#3614#3636#3656#3617
        TabOrder = 6
        OnClick = bAddClick
      end
      object bEdit: TcxButton
        Left = 193
        Top = 116
        Width = 75
        Height = 23
        Caption = #3649#3585#3657#3652#3586
        TabOrder = 7
        OnClick = bEditClick
      end
      object bSave: TcxButton
        Left = 272
        Top = 116
        Width = 75
        Height = 23
        Caption = #3610#3633#3609#3607#3638#3585
        Enabled = False
        TabOrder = 8
        OnClick = bSaveClick
      end
      object bDelete: TcxButton
        Left = 511
        Top = 119
        Width = 75
        Height = 23
        Caption = #3621#3610
        TabOrder = 9
        Visible = False
      end
      object bCancel: TcxButton
        Left = 351
        Top = 116
        Width = 75
        Height = 23
        Caption = #3618#3585#3648#3621#3636#3585
        TabOrder = 10
        OnClick = bCancelClick
      end
    end
  end
  object cdsPayMessage: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cdsPayMessageAfterScroll
    Left = 142
    Top = 135
  end
  object dsPayMessage: TDataSource
    DataSet = cdsPayMessage
    Left = 217
    Top = 189
  end
  object cdsSaveOrUpdate: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cdsPayMessageAfterScroll
    Left = 223
    Top = 109
  end
end
