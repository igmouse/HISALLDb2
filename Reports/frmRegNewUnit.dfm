object frmRegNew: TfrmRegNew
  Left = 806
  Top = 154
  Caption = #3588#3609#3652#3586#3657#3651#3627#3617#3656'/'#3648#3585#3656#3634
  ClientHeight = 163
  ClientWidth = 383
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 23
    Top = 25
    Width = 39
    Height = 13
    Caption = #3592#3634#3585#3623#3633#3609#3607#3637#3656
  end
  object Label2: TLabel
    Left = 196
    Top = 27
    Width = 33
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656
  end
  object Label4: TLabel
    Left = 208
    Top = 56
    Width = 25
    Height = 13
    Caption = #3626#3636#3607#3608#3636#3660' :'
    Visible = False
  end
  object lMessage: TLabel
    Left = 162
    Top = 5
    Width = 93
    Height = 13
    Caption = #3588#3657#3609#3652#3604#3657#3607#3637#3656#3621#3632#3623#3633#3609#3648#3607#3656#3634#3609#3633#3657#3609
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object Label35: TLabel
    Left = 66
    Top = 83
    Width = 36
    Height = 13
    Alignment = taRightJustify
    Caption = #3649#3612#3609#3585' :'
    Transparent = True
    Visible = False
  end
  object b_ok: TcxButton
    Left = 98
    Top = 116
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 7
  end
  object de_start: TcxDateEdit
    Left = 68
    Top = 22
    Properties.SaveTime = False
    Properties.ShowTime = False
    Properties.OnChange = de_startPropertiesChange
    TabOrder = 0
    Width = 121
  end
  object de_end: TcxDateEdit
    Left = 237
    Top = 22
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object b_cancel: TcxButton
    Left = 217
    Top = 116
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 8
  end
  object e_right: TcxComboBox
    Left = 237
    Top = 53
    Properties.DropDownListStyle = lsFixedList
    Properties.Items.Strings = (
      #3607#3633#3657#3591#3627#3617#3604
      'UC'
      #3648#3591#3636#3609#3626#3604
      #3611#3619#3632#3585#3633#3609#3626#3633#3591#3588#3617
      #3648#3588#3619#3605#3636#3604)
    TabOrder = 4
    Text = #3607#3633#3657#3591#3627#3617#3604
    Visible = False
    Width = 121
  end
  object rb_new: TcxRadioButton
    Left = 67
    Top = 57
    Width = 56
    Height = 17
    Caption = #3651#3627#3617#3656
    Checked = True
    TabOrder = 2
    TabStop = True
  end
  object rb_old: TcxRadioButton
    Left = 133
    Top = 57
    Width = 56
    Height = 17
    Caption = #3648#3585#3656#3634
    TabOrder = 3
  end
  object e_card_dep_cd: THisButtonEdit
    Tag = 1
    Left = 107
    Top = 81
    HISProperties.DataSource = dm_master.ds_dep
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
    TabOrder = 5
    Visible = False
    Width = 48
  end
  object e_dep: TcxTextEdit
    Left = 160
    Top = 81
    Enabled = False
    ParentShowHint = False
    ShowHint = True
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 6
    Visible = False
    Width = 157
  end
end
