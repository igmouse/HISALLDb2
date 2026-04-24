object frmRegAsgnRigth: TfrmRegAsgnRigth
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = '33. '#3619#3634#3618#3591#3634#3609#3648#3627#3605#3640#3612#3621#3585#3634#3619#3626#3656#3591#3605#3633#3623#3585#3619#3603#3637#3605#3619#3623#3592#3626#3629#3610#3626#3636#3607' UC/'#3611#3585#3626'. online '#3652#3617#3656#3652#3604#3657
  ClientHeight = 164
  ClientWidth = 537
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
    Left = 45
    Top = 20
    Width = 45
    Height = 13
    Caption = #3592#3634#3585#3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 268
    Top = 21
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object Label35: TLabel
    Left = 55
    Top = 48
    Width = 35
    Height = 13
    Alignment = taRightJustify
    Caption = #3649#3612#3609#3585' :'
    Transparent = True
    Visible = False
  end
  object Label131: TLabel
    Left = 62
    Top = 77
    Width = 28
    Height = 13
    Alignment = taRightJustify
    Caption = #3626#3636#3607#3608#3636#3660' :'
    Transparent = True
    Visible = False
  end
  object de_start: TcxDateEdit
    Left = 94
    Top = 18
    Properties.Kind = ckDateTime
    TabOrder = 0
    Width = 168
  end
  object de_end: TcxDateEdit
    Left = 308
    Top = 18
    Properties.Kind = ckDateTime
    TabOrder = 1
    Width = 168
  end
  object e_card_dep_cd: THisButtonEdit
    Tag = 1
    Left = 94
    Top = 46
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
    TabOrder = 2
    Visible = False
    Width = 48
  end
  object e_dep: TcxTextEdit
    Left = 146
    Top = 46
    Enabled = False
    ParentShowHint = False
    ShowHint = True
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 3
    Visible = False
    Width = 330
  end
  object e_right_cd: THisButtonEdit
    Tag = 1
    Left = 94
    Top = 74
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
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    Properties.MaxLength = 0
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    StyleFocused.Color = 15263999
    TabOrder = 4
    Visible = False
    Width = 48
  end
  object e_right: TcxTextEdit
    Left = 146
    Top = 74
    Enabled = False
    ParentShowHint = False
    ShowHint = True
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 5
    Visible = False
    Width = 330
  end
  object b_ok: TcxButton
    Left = 162
    Top = 115
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 6
  end
  object b_cancel: TcxButton
    Left = 281
    Top = 115
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 7
  end
end
