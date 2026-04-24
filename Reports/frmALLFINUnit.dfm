object frmALLFIN: TfrmALLFIN
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3619#3634#3618#3591#3634#3609#3612#3641#3657#3611#3656#3623#3618#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618#3607#3633#3657#3591#3627#3617#3604#3607#3637#3656#3607#3635#3585#3634#3619#3619#3633#3585#3625#3634
  ClientHeight = 127
  ClientWidth = 386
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
  object Label31: TLabel
    Left = 23
    Top = 16
    Width = 59
    Height = 13
    Alignment = taRightJustify
    Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
  end
  object Label1: TLabel
    Left = 55
    Top = 44
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 182
    Top = 44
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object e_hospital_cd: THisButtonEdit
    Left = 84
    Top = 13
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
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.CharCase = ecUpperCase
    Properties.ClickKey = 40
    StyleFocused.Color = 15263999
    TabOrder = 0
    Width = 55
  end
  object e_hospital: TcxTextEdit
    Left = 139
    Top = 13
    Enabled = False
    Style.TextColor = clWindowText
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 1
    Width = 219
  end
  object de_date: TcxDateEdit
    Left = 84
    Top = 40
    Properties.SaveTime = False
    Properties.ShowTime = False
    Properties.OnChange = de_datePropertiesChange
    TabOrder = 2
    Width = 92
  end
  object de_todate: TcxDateEdit
    Left = 223
    Top = 40
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 3
    Width = 92
  end
  object b_ok: TcxButton
    Left = 105
    Top = 94
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 4
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 208
    Top = 94
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 5
  end
  object cbOPDIPD: TcxComboBox
    Left = 84
    Top = 66
    Properties.Items.Strings = (
      'OPD'
      'IPD')
    TabOrder = 6
    Text = 'OPD'
    Width = 92
  end
end
