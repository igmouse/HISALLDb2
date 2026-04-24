object frmIcd10Month: TfrmIcd10Month
  Left = 0
  Top = 0
  Caption = #3619#3634#3618#3591#3634#3609' ICD 10'
  ClientHeight = 287
  ClientWidth = 439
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
  object Label31: TLabel
    Left = 48
    Top = 223
    Width = 59
    Height = 13
    Alignment = taRightJustify
    Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
    Visible = False
  end
  object rg_month: TcxRadioGroup
    Left = 26
    Top = 48
    Caption = ' '#3648#3604#3639#3629#3609' '
    Properties.Columns = 2
    Properties.Items = <
      item
        Caption = #3617#3585#3619#3634#3588#3617
      end
      item
        Caption = #3585#3640#3617#3616#3634#3614#3633#3609#3608#3660
      end
      item
        Caption = #3617#3637#3609#3634#3588#3617
      end
      item
        Caption = #3648#3617#3625#3634#3618#3609
      end
      item
        Caption = #3614#3620#3625#3616#3634#3588#3617
      end
      item
        Caption = #3617#3636#3606#3640#3609#3634#3618#3609
      end
      item
        Caption = #3585#3619#3585#3598#3634#3588#3617
      end
      item
        Caption = #3626#3636#3591#3627#3634#3588#3617
      end
      item
        Caption = #3585#3633#3609#3618#3634#3618#3609
      end
      item
        Caption = #3605#3640#3621#3634#3588#3617
      end
      item
        Caption = #3614#3620#3624#3592#3636#3585#3634#3618#3609
      end
      item
        Caption = #3608#3633#3609#3623#3634#3588#3617
      end>
    ItemIndex = 0
    TabOrder = 5
    Height = 169
    Width = 389
  end
  object se_year: TcxSpinEdit
    Left = 50
    Top = 21
    Properties.MaxValue = 2599.000000000000000000
    Properties.MinValue = 2546.000000000000000000
    TabOrder = 1
    Value = 2558
    Width = 57
  end
  object cxLabel1: TcxLabel
    Left = 28
    Top = 22
    Caption = #3611#3637' :'
    Transparent = True
  end
  object cb_diag: TcxComboBox
    Left = 154
    Top = 21
    Properties.DropDownListStyle = lsEditFixedList
    Properties.Items.Strings = (
      #3650#3619#3588#3627#3621#3633#3585
      #3650#3619#3588#3619#3623#3617
      #3650#3619#3588#3649#3607#3619#3585
      #3607#3633#3657#3591#3627#3617#3604)
    TabOrder = 2
    Text = #3650#3619#3588#3627#3621#3633#3585
    Width = 68
  end
  object cxLabel2: TcxLabel
    Left = 124
    Top = 22
    Caption = #3650#3619#3588' :'
    Transparent = True
  end
  object b_ok: TcxButton
    Left = 120
    Top = 242
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 6
  end
  object b_cancel: TcxButton
    Left = 243
    Top = 242
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 7
  end
  object rbOPD: TcxRadioButton
    Left = 259
    Top = 23
    Width = 68
    Height = 17
    Caption = #3588#3609#3652#3586#3657#3609#3629#3585
    Checked = True
    TabOrder = 3
    TabStop = True
    Transparent = True
  end
  object rbIPD: TcxRadioButton
    Left = 348
    Top = 21
    Width = 67
    Height = 21
    Caption = #3588#3609#3652#3586#3657#3651#3609
    TabOrder = 4
    Transparent = True
  end
  object e_hospital_cd: THisButtonEdit
    Left = 97
    Top = 223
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
    Visible = False
    Width = 55
  end
  object e_hospital: TcxTextEdit
    Left = 158
    Top = 223
    Enabled = False
    Style.TextColor = clWindowText
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 10
    Visible = False
    Width = 260
  end
end
