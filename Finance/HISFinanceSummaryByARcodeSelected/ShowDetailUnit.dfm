object frmShowDetail: TfrmShowDetail
  Left = 0
  Top = 0
  Caption = 'frmShowDetail'
  ClientHeight = 135
  ClientWidth = 368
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
    Top = 12
    Width = 63
    Height = 13
    Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
  end
  object Label6: TLabel
    Left = 15
    Top = 34
    Width = 78
    Height = 13
    Alignment = taRightJustify
    Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
    Transparent = True
  end
  object cb_ar: THisButtonEdit
    Left = 96
    Top = 8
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
    Top = 8
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 1
    Width = 181
  end
  object cb_doc_type: THisButtonEdit
    Left = 96
    Top = 31
    HISProperties.DataSource = dm_master.ds_fnm_document_type
    HISProperties.Lookup = cxTextEdit1
    HISProperties.FieldsName = 'fn_doc_type;fn_doc_des'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'fn_doc_type'
    HISProperties.FieldsHeaderWidth = '30;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKeyValue = 'fn_doc_type'
    HISProperties.PrimaryKey = 'fn_doc_type'
    HISProperties.NextEnter = False
    HISProperties.LookupField = 'fn_doc_des'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    TabOrder = 2
    Width = 71
  end
  object cxTextEdit1: TcxTextEdit
    Left = 167
    Top = 31
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 3
    Width = 181
  end
end
