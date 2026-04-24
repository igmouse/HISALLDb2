object frmWard: TfrmWard
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3612#3641#3657#3611#3656#3623#3618#3607#3637#3656#3618#3633#3591#3614#3633#3585#3619#3633#3585#3625#3634#3629#3618#3641#3656
  ClientHeight = 129
  ClientWidth = 333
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
    Left = 20
    Top = 32
    Width = 59
    Height = 13
    Alignment = taRightJustify
    Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
  end
  object e_hospital_cd: THisButtonEdit
    Left = 81
    Top = 29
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
    Width = 50
  end
  object e_hospital: TcxTextEdit
    Left = 132
    Top = 29
    Enabled = False
    Style.TextColor = clWindowText
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 1
    Width = 182
  end
  object b_ok: TcxButton
    Left = 69
    Top = 76
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
  object b_calcel: TcxButton
    Left = 192
    Top = 76
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
