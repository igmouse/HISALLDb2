object frmSale: TfrmSale
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Sale'
  ClientHeight = 100
  ClientWidth = 454
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 43
    Top = 20
    Width = 40
    Height = 13
    Alignment = taRightJustify
    Caption = #3594#3639#3656#3629#3648#3595#3621' :'
  end
  object e_doctor_cd: THisButtonEdit
    Tag = 1
    Left = 87
    Top = 17
    HISProperties.DataSource = dm_master.ds_emp
    HISProperties.Lookup = e_doctor_des
    HISProperties.FieldsName = 'em_cd;em_name'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'em_cd'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'em_cd'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'em_name'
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
    Left = 185
    Top = 17
    TabStop = False
    Enabled = False
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.BorderColor = clBtnShadow
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 1
    Width = 249
  end
  object bOk: TcxButton
    Left = 129
    Top = 55
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 2
    OnClick = bOkClick
  end
  object bCancel: TcxButton
    Left = 266
    Top = 55
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
