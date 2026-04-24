object frmPrtSelectRegNewOld: TfrmPrtSelectRegNewOld
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3619#3634#3618#3591#3634#3609#3612#3641#3657#3611#3656#3623#3618#3651#3627#3617#3656#3612#3641#3657#3611#3656#3623#3618#3648#3585#3656#3634#3611#3619#3632#3592#3635#3623#3633#3609
  ClientHeight = 155
  ClientWidth = 470
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 46
    Top = 22
    Width = 45
    Height = 13
    Caption = #3592#3634#3585#3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 241
    Top = 23
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object Label4: TLabel
    Left = 219
    Top = 71
    Width = 28
    Height = 13
    Caption = #3626#3636#3607#3608#3636#3660' :'
  end
  object Label35: TLabel
    Left = 111
    Top = 96
    Width = 35
    Height = 13
    Alignment = taRightJustify
    Caption = #3649#3612#3609#3585' :'
    Transparent = True
    Visible = False
  end
  object b_ok: TcxButton
    Left = 139
    Top = 109
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 0
  end
  object b_cancel: TcxButton
    Left = 260
    Top = 109
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 1
  end
  object e_right: TcxComboBox
    Left = 249
    Top = 68
    Properties.DropDownListStyle = lsFixedList
    Properties.Items.Strings = (
      #3607#3633#3657#3591#3627#3617#3604
      'UC'
      #3648#3591#3636#3609#3626#3604
      #3611#3619#3632#3585#3633#3609#3626#3633#3591#3588#3617)
    TabOrder = 2
    Text = #3607#3633#3657#3591#3627#3617#3604
    Width = 121
  end
  object e_card_dep_cd: THisButtonEdit
    Tag = 1
    Left = 149
    Top = 94
    HISProperties.DataSource = ds_dep
    HISProperties.Lookup = e_dep
    HISProperties.FieldsName = 'pb_dep_cd;pb_dep_des'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'pb_dep_cd'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'pb_dep_cd'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'pb_dep_des'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    Properties.MaxLength = 0
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    StyleFocused.Color = 15263999
    TabOrder = 3
    Visible = False
    Width = 48
  end
  object e_dep: TcxTextEdit
    Left = 200
    Top = 94
    Enabled = False
    ParentShowHint = False
    ShowHint = True
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 4
    Visible = False
    Width = 157
  end
  object rb_new: TcxRadioButton
    Left = 93
    Top = 70
    Width = 56
    Height = 17
    Caption = #3651#3627#3617#3656
    Checked = True
    TabOrder = 5
    TabStop = True
  end
  object rb_old: TcxRadioButton
    Left = 159
    Top = 70
    Width = 56
    Height = 17
    Caption = #3648#3585#3656#3634
    TabOrder = 6
  end
  object cbSelectTime: TcxCheckBox
    Left = 89
    Top = 46
    Caption = #3605#3634#3617#3648#3623#3621#3634
    Properties.OnChange = cbSelectTimePropertiesChange
    TabOrder = 7
    Width = 70
  end
  object de_start: TcxDateEdit
    Left = 93
    Top = 19
    Properties.InputKind = ikStandard
    Properties.ShowTime = False
    Properties.UseLeftAlignmentOnEditing = False
    TabOrder = 8
    Width = 146
  end
  object de_end: TcxDateEdit
    Left = 283
    Top = 19
    Properties.AutoSelect = False
    Properties.InputKind = ikStandard
    Properties.ShowTime = False
    Properties.UseLeftAlignmentOnEditing = False
    TabOrder = 9
    Width = 146
  end
  object cds_dep: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 399
    Top = 44
  end
  object ds_dep: TDataSource
    DataSet = cds_dep
    Left = 414
    Top = 54
  end
end
