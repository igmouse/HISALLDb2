object Form9: TForm9
  Left = 0
  Top = 0
  Caption = 'Form9'
  ClientHeight = 152
  ClientWidth = 385
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 30
    Top = 34
    Width = 63
    Height = 13
    Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
  end
  object cb_ar: THisButtonEdit
    Left = 97
    Top = 31
    HISProperties.DataSource = dm_master.ds_ar_code
    HISProperties.Lookup = e_ar
    HISProperties.FieldsName = 'ar_cd;ar_des'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'ar_cd'
    HISProperties.FieldsHeaderWidth = '60;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKeyValue = 'ar_cd'
    HISProperties.PrimaryKey = 'ar_cd'
    HISProperties.NextEnter = False
    HISProperties.LookupField = 'ar_des'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    TabOrder = 0
    Width = 71
  end
  object e_ar: TcxTextEdit
    Left = 167
    Top = 31
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 1
    Width = 181
  end
end
