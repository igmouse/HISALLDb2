object frmDoctorExcept: TfrmDoctorExcept
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'frmDoctorExcept'
  ClientHeight = 131
  ClientWidth = 409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 23
    Top = 26
    Width = 49
    Height = 13
    Alignment = taRightJustify
    Caption = #3594#3639#3656#3629#3649#3614#3607#3618#3660' :'
  end
  object Label1: TLabel
    Left = 19
    Top = 54
    Width = 53
    Height = 13
    Alignment = taRightJustify
    Caption = #3605#3633#3657#3591#3649#3605#3656#3623#3633#3609#3607#3637#3656' :'
  end
  object Label4: TLabel
    Left = 190
    Top = 55
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object b_ok: TcxButton
    Left = 116
    Top = 86
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 3
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 231
    Top = 86
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 4
  end
  object e_doctor_cd: THisButtonEdit
    Tag = 1
    Left = 77
    Top = 22
    HISProperties.DataSource = dm_master.ds_dr
    HISProperties.Lookup = e_doctor_des
    HISProperties.FieldsName = 'em_cd;em_des'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'em_cd'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'em_cd'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'em_des'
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
    TabOrder = 0
    Width = 96
  end
  object e_doctor_des: TcxTextEdit
    Left = 177
    Top = 22
    TabStop = False
    Enabled = False
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.BorderColor = clBtnShadow
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 5
    Width = 212
  end
  object de_start_date: TcxDateEdit
    Left = 78
    Top = 51
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 101
  end
  object de_end_date: TcxDateEdit
    Left = 233
    Top = 51
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 2
    Width = 101
  end
end
