object frmAutoFinanceShow: TfrmAutoFinanceShow
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3648#3621#3639#3629#3585#3611#3619#3632#3648#3616#3607#3586#3629#3591#3648#3629#3585#3626#3634#3619
  ClientHeight = 105
  ClientWidth = 412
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
  object Label3: TLabel
    Left = 33
    Top = 17
    Width = 78
    Height = 13
    Alignment = taRightJustify
    Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
    Transparent = True
  end
  object bOk: TcxButton
    Left = 122
    Top = 69
    Width = 75
    Height = 22
    Caption = #3605#3585#3621#3591
    TabOrder = 0
    OnClick = bOkClick
  end
  object bCancel: TcxButton
    Left = 231
    Top = 68
    Width = 75
    Height = 22
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 1
  end
  object e_type_cd: THisButtonEdit
    Tag = 1
    Left = 114
    Top = 14
    HISProperties.DataSource = ds_type
    HISProperties.Lookup = e_type
    HISProperties.FieldsName = 'FN_DOC_TYPE;FN_DOC_DES'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Department"'
    HISProperties.ReturnValue = 'FN_DOC_TYPE'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'FN_DOC_TYPE'
    HISProperties.NextEnter = False
    HISProperties.LookupField = 'FN_DOC_DES'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.CharCase = ecUpperCase
    Properties.ClickKey = 40
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    StyleFocused.Color = 15263999
    TabOrder = 2
    Width = 55
  end
  object e_type: TcxTextEdit
    Left = 171
    Top = 14
    Enabled = False
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 3
    Width = 210
  end
  object cbCloseFinance: TcxCheckBox
    Left = 113
    Top = 42
    Caption = #3611#3636#3604#3585#3634#3619#3648#3591#3636#3609#3629#3633#3605#3650#3609#3617#3633#3605#3636
    TabOrder = 4
    Transparent = True
    Width = 121
  end
  object cds_type: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 12
    Top = 54
  end
  object ds_type: TDataSource
    DataSet = cds_type
    Left = 54
    Top = 73
  end
  object cds_checked: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 338
    Top = 65
  end
end
