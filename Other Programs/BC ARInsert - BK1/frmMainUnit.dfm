object frmMain: TfrmMain
  Left = 221
  Top = 405
  Width = 766
  Height = 308
  Caption = 'frmMain'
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
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 758
    Height = 156
    ActivePage = cxTabSheet1
    Align = alTop
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 156
    ClientRectRight = 758
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 71
        Top = 33
        Width = 47
        Height = 13
        Caption = #3594#3639#3656#3629#3610#3619#3636#3625#3633#3607' :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 74
        Top = 58
        Width = 43
        Height = 13
        Caption = #3608#3609#3634#3588#3634#3619' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 64
        Top = 10
        Width = 53
        Height = 13
        Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3597#3594#3637' :'
        Transparent = True
      end
      object Label4: TLabel
        Left = 89
        Top = 82
        Width = 28
        Height = 13
        Caption = #3626#3634#3586#3634' :'
        Transparent = True
      end
      object Label5: TLabel
        Left = 72
        Top = 130
        Width = 45
        Height = 13
        Caption = #3618#3629#3604#3619#3623#3617' :'
        Transparent = True
      end
      object Label6: TLabel
        Left = 263
        Top = 130
        Width = 19
        Height = 13
        Caption = #3610#3634#3607
        Transparent = True
      end
      object Label7: TLabel
        Left = 52
        Top = 107
        Width = 66
        Height = 13
        Caption = #3611#3619#3632#3648#3616#3607#3610#3633#3597#3594#3637' :'
        Transparent = True
      end
      object e_bank_no: TcxTextEdit
        Left = 121
        Top = 7
        TabOrder = 0
        Width = 140
      end
      object e_name: TcxTextEdit
        Left = 121
        Top = 31
        Properties.ReadOnly = True
        Style.Color = 16773087
        TabOrder = 1
        Width = 279
      end
      object be_accounttype_cd: THisButtonEdit
        Left = 121
        Top = 103
        HISProperties.DataSource = frmCreditCard.ds_accounttype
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
        TabOrder = 2
        Width = 57
      end
      object be_branch_cd: THisButtonEdit
        Left = 121
        Top = 79
        HISProperties.DataSource = frmCreditCard.ds_branch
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
        TabOrder = 3
        Width = 57
      end
      object e_accounttype: TcxTextEdit
        Left = 180
        Top = 103
        Properties.ReadOnly = True
        Style.Color = 16773087
        TabOrder = 4
        Width = 220
      end
      object e_branch: TcxTextEdit
        Left = 180
        Top = 79
        Properties.ReadOnly = True
        Style.Color = 16773087
        TabOrder = 5
        Width = 220
      end
      object ce_total: TcxCurrencyEdit
        Left = 121
        Top = 127
        Properties.ReadOnly = True
        Style.Color = 16773087
        TabOrder = 6
        Width = 137
      end
      object be_bank_cd: THisButtonEdit
        Left = 121
        Top = 55
        HISProperties.DataSource = frmCreditCard.ds_bank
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
        TabOrder = 7
        Width = 57
      end
      object e_bank: TcxTextEdit
        Left = 180
        Top = 55
        Properties.ReadOnly = True
        Style.Color = 16773087
        TabOrder = 8
        Width = 220
      end
    end
  end
end
