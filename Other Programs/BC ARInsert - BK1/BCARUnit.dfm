object frmBCAR: TfrmBCAR
  Left = 431
  Top = 164
  Width = 398
  Height = 172
  Caption = #3648#3586#3657#3634' BC AR'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 31
    Top = 18
    Width = 47
    Height = 13
    Caption = #3594#3639#3656#3629#3610#3619#3636#3625#3633#3607' :'
  end
  object Label2: TLabel
    Left = 54
    Top = 228
    Width = 43
    Height = 13
    Caption = #3608#3609#3634#3588#3634#3619' :'
    Visible = False
  end
  object Label3: TLabel
    Left = 277
    Top = 206
    Width = 53
    Height = 13
    Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3597#3594#3637' :'
    Visible = False
  end
  object Label4: TLabel
    Left = 69
    Top = 252
    Width = 28
    Height = 13
    Caption = #3626#3634#3586#3634' :'
    Visible = False
  end
  object Label5: TLabel
    Left = 32
    Top = 45
    Width = 45
    Height = 13
    Caption = #3618#3629#3604#3619#3623#3617' :'
  end
  object Label6: TLabel
    Left = 189
    Top = 44
    Width = 19
    Height = 13
    Caption = #3610#3634#3607
  end
  object Label7: TLabel
    Left = 32
    Top = 277
    Width = 66
    Height = 13
    Caption = #3611#3619#3632#3648#3616#3607#3610#3633#3597#3594#3637' :'
    Visible = False
  end
  object Label8: TLabel
    Left = 19
    Top = 69
    Width = 58
    Height = 13
    Caption = #3626#3656#3623#3609#3621#3604#3619#3623#3617' :'
  end
  object Label9: TLabel
    Left = 189
    Top = 68
    Width = 19
    Height = 13
    Caption = #3610#3634#3607
  end
  object e_bank_no: TcxTextEdit
    Left = 334
    Top = 203
    TabOrder = 0
    Visible = False
    OnKeyDown = e_bank_noKeyDown
    Width = 140
  end
  object e_name: TcxTextEdit
    Left = 81
    Top = 16
    Properties.ReadOnly = True
    Style.Color = 16773087
    TabOrder = 4
    Width = 279
  end
  object be_accounttype_cd: THisButtonEdit
    Left = 101
    Top = 273
    HISProperties.DataSource = frmBCAR.ds_accounttype
    HISProperties.Lookup = e_accounttype
    HISProperties.FieldsName = 'code;name'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'code'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'code'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'name'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
        Kind = bkEllipsis
      end>
    TabOrder = 3
    Visible = False
    Width = 57
  end
  object be_branch_cd: THisButtonEdit
    Left = 101
    Top = 249
    HISProperties.DataSource = frmBCAR.ds_branch
    HISProperties.Lookup = e_branch
    HISProperties.FieldsName = 'code;name'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'code'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'code'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'name'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
        Kind = bkEllipsis
      end>
    TabOrder = 2
    Visible = False
    Width = 57
  end
  object e_accounttype: TcxTextEdit
    Left = 160
    Top = 273
    Properties.ReadOnly = True
    Style.Color = 16773087
    TabOrder = 5
    Visible = False
    Width = 220
  end
  object e_branch: TcxTextEdit
    Left = 160
    Top = 249
    Properties.ReadOnly = True
    Style.Color = 16773087
    TabOrder = 6
    Visible = False
    Width = 220
  end
  object b_ok: TcxButton
    Left = 89
    Top = 97
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 7
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 236
    Top = 97
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 8
  end
  object ce_total: TcxCurrencyEdit
    Left = 81
    Top = 41
    Properties.ReadOnly = True
    Style.Color = 16773087
    TabOrder = 9
    Width = 106
  end
  object be_bank_cd: THisButtonEdit
    Left = 101
    Top = 225
    HISProperties.DataSource = frmBCAR.ds_bank
    HISProperties.Lookup = e_bank
    HISProperties.FieldsName = 'code;name'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'code'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'code'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'name'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
        Kind = bkEllipsis
      end>
    TabOrder = 1
    Visible = False
    Width = 57
  end
  object e_bank: TcxTextEdit
    Left = 160
    Top = 225
    Properties.ReadOnly = True
    Style.Color = 16773087
    TabOrder = 10
    Visible = False
    Width = 220
  end
  object ce_disc: TcxCurrencyEdit
    Left = 81
    Top = 65
    Properties.ReadOnly = True
    Style.Color = 16773087
    TabOrder = 11
    Width = 106
  end
end
