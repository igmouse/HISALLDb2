object frmARChange: TfrmARChange
  Left = 418
  Top = 223
  ActiveControl = e_ar_cd
  Caption = 'AR Change'
  ClientHeight = 120
  ClientWidth = 385
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object b_cancel: TcxButton
    Tag = 1
    Left = 210
    Top = 73
    Width = 77
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 0
  end
  object b_ok: TcxButton
    Tag = 1
    Left = 96
    Top = 73
    Width = 77
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
  object e_ar_cd: THisButtonEdit
    Left = 31
    Top = 27
    HISProperties.DataSource = frmBCAR.ds_copy_ar
    HISProperties.Lookup = e_ar
    HISProperties.FieldsName = 'code;name1'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'code'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'code'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'name1'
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
    TabOrder = 1
    Width = 73
  end
  object e_ar: TcxTextEdit
    Left = 106
    Top = 27
    Enabled = False
    StyleDisabled.Color = 16708826
    StyleDisabled.TextColor = clBlack
    TabOrder = 3
    Width = 251
  end
end
