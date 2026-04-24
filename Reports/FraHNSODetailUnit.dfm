object fraNHSODetail: TfraNHSODetail
  Left = 0
  Top = 0
  Caption = #3619#3634#3618#3585#3634#3619#3607#3637#3656#3592#3632#3626#3656#3591#3651#3627#3657' '#3626#3611#3626#3594'.'
  ClientHeight = 164
  ClientWidth = 433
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
    Left = 25
    Top = 36
    Width = 78
    Height = 13
    Alignment = taRightJustify
    Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
    Transparent = True
  end
  object Label2: TLabel
    Left = 39
    Top = 79
    Width = 63
    Height = 13
    Alignment = taRightJustify
    Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
    Transparent = True
  end
  object de_date: TcxDateEdit
    Left = 106
    Top = 11
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    OnExit = de_dateExit
    Width = 102
  end
  object de_todate: TcxDateEdit
    Left = 255
    Top = 11
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 102
  end
  object cxLabel1: TcxLabel
    Left = 31
    Top = 12
    AutoSize = False
    Caption = #3605#3633#3657#3591#3649#3605#3656#3623#3633#3609#3607#3637#3656' :'
    Properties.Alignment.Horz = taRightJustify
    Transparent = True
    Height = 21
    Width = 73
    AnchorX = 104
  end
  object cxLabel2: TcxLabel
    Left = 214
    Top = 12
    AutoSize = False
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
    Transparent = True
    Height = 17
    Width = 41
  end
  object bOK: TcxButton
    Left = 121
    Top = 129
    Width = 75
    Height = 23
    Caption = #3605#3585#3621#3591
    TabOrder = 6
    OnClick = bOKClick
  end
  object bCancel: TcxButton
    Left = 230
    Top = 129
    Width = 75
    Height = 23
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 7
  end
  object cxLabel3: TcxLabel
    Left = 71
    Top = 99
    AutoSize = False
    Caption = #3626#3636#3607#3608#3636#3660' :'
    Transparent = True
    Height = 17
    Width = 32
  end
  object cb_rigth: THisButtonEdit
    Left = 106
    Top = 98
    HISProperties.DataSource = dm_master.ds_pay
    HISProperties.Lookup = e_rigth
    HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'fn_pay_cd'
    HISProperties.FieldsHeaderWidth = '30;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKeyValue = 'fn_pay_cd'
    HISProperties.PrimaryKey = 'fn_pay_cd'
    HISProperties.NextEnter = False
    HISProperties.LookupField = 'fn_pay_des'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    TabOrder = 5
    Width = 71
  end
  object e_rigth: TcxTextEdit
    Left = 176
    Top = 98
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 11
    Width = 181
  end
  object cb_doc_type: THisButtonEdit
    Left = 106
    Top = 33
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
    Left = 176
    Top = 33
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 12
    Width = 181
  end
  object cb_ar: THisButtonEdit
    Left = 106
    Top = 76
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
    TabOrder = 3
    Width = 71
  end
  object e_ar: TcxTextEdit
    Left = 176
    Top = 76
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 13
    Width = 181
  end
  object cb_state: TcxCheckBox
    Left = 106
    Top = 55
    Caption = #3585#3635#3627#3609#3604#3648#3629#3591
    TabOrder = 14
    Transparent = True
    OnClick = cb_stateClick
    Width = 75
  end
  object e_ar_cd: TcxTextEdit
    Left = 106
    Top = 76
    TabOrder = 4
    Text = 'PP%'
    Visible = False
    Width = 140
  end
  object e_rigth_cd: TcxTextEdit
    Left = 106
    Top = 98
    TabOrder = 15
    Text = #3613', H'
    Visible = False
    Width = 140
  end
  object cxLabel4: TcxLabel
    Left = 252
    Top = 100
    Caption = 'Format : '#3613', H'
    Transparent = True
    Visible = False
  end
  object cxLabel5: TcxLabel
    Left = 252
    Top = 77
    Caption = 'Format : PP% -> PP01, PP02, ect..'
    Transparent = True
    Visible = False
  end
  object cbPrintExcel: TcxCheckBox
    Left = 13
    Top = 125
    Caption = #3614#3636#3617#3614#3660' Excel'
    TabOrder = 18
    Width = 82
  end
end
