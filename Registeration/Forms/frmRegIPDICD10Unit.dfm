object frmRegIPDICD10: TfrmRegIPDICD10
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = '23. '#3619#3634#3618#3591#3634#3609#3585#3634#3619#3621#3591' ICD 10-9 '#3586#3629#3591#3612#3641#3657#3611#3656#3623#3618#3651#3609' '
  ClientHeight = 145
  ClientWidth = 352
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
  object Label131: TLabel
    Left = 44
    Top = 54
    Width = 28
    Height = 13
    Alignment = taRightJustify
    Caption = #3626#3636#3607#3608#3636#3660' :'
    Transparent = True
  end
  object Label1: TLabel
    Left = 21
    Top = 23
    Width = 45
    Height = 13
    Caption = #3592#3634#3585#3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 173
    Top = 23
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object e_right_cd: THisButtonEdit
    Tag = 1
    Left = 76
    Top = 51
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
    TabOrder = 2
    Width = 48
  end
  object e_right: TcxTextEdit
    Left = 130
    Top = 51
    Enabled = False
    ParentShowHint = False
    ShowHint = True
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 5
    Width = 183
  end
  object de_start: TcxDateEdit
    Left = 68
    Top = 24
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 99
  end
  object de_end: TcxDateEdit
    Left = 214
    Top = 23
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 99
  end
  object b_cancel: TcxButton
    Left = 192
    Top = 94
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 4
  end
  object b_ok: TcxButton
    Left = 87
    Top = 94
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 3
  end
end
