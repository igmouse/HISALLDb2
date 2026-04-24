object frmFinanceSummaryOPDByAccountingReceivableCode: TfrmFinanceSummaryOPDByAccountingReceivableCode
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3651#3610#3626#3619#3640#3611#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618#3605#3634#3617#3610#3619#3636#3625#3633#3607' AR'
  ClientHeight = 228
  ClientWidth = 379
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
  object Label1: TLabel
    Left = 67
    Top = 85
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 194
    Top = 85
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object Label3: TLabel
    Left = 31
    Top = 19
    Width = 63
    Height = 13
    Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
  end
  object Label6: TLabel
    Left = 16
    Top = 41
    Width = 78
    Height = 13
    Alignment = taRightJustify
    Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
    Transparent = True
  end
  object Label7: TLabel
    Left = 37
    Top = 154
    Width = 57
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656#3607#3635#3585#3634#3619' :'
  end
  object de_date: TcxDateEdit
    Left = 97
    Top = 81
    Properties.SaveTime = False
    Properties.ShowTime = False
    Properties.OnChange = de_datePropertiesChange
    TabOrder = 4
    Width = 92
  end
  object de_todate: TcxDateEdit
    Left = 236
    Top = 81
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 5
    Width = 92
  end
  object b_ok: TcxButton
    Left = 107
    Top = 184
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 7
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 209
    Top = 184
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 8
  end
  object cb_ar: THisButtonEdit
    Left = 97
    Top = 15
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
    Top = 15
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 9
    Width = 181
  end
  object rb_byAssign: TcxRadioButton
    Left = 97
    Top = 62
    Width = 99
    Height = 17
    Caption = #3605#3634#3617#3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619
    Checked = True
    TabOrder = 2
    TabStop = True
    Transparent = True
  end
  object rb_byDocumentDate: TcxRadioButton
    Left = 202
    Top = 61
    Width = 116
    Height = 18
    Caption = #3605#3634#3617#3623#3633#3609#3607#3637#3656#3629#3629#3585#3651#3610#3648#3626#3619#3655#3592
    TabOrder = 3
    Transparent = True
  end
  object cxPageControl1: TcxPageControl
    Left = 8
    Top = 104
    Width = 341
    Height = 51
    ActivePage = cxTabSheet1
    HideTabs = True
    TabOrder = 10
    ClientRectBottom = 50
    ClientRectLeft = 1
    ClientRectRight = 340
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 341
      ExplicitHeight = 51
      object Label4: TLabel
        Left = 18
        Top = 5
        Width = 68
        Height = 13
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619' :'
      end
      object Label5: TLabel
        Left = 24
        Top = 27
        Width = 62
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619' :'
      end
      object e_doc_no: TcxTextEdit
        Left = 89
        Top = 2
        Enabled = False
        TabOrder = 0
        Width = 121
      end
      object de_doc_date: TcxDateEdit
        Left = 89
        Top = 24
        Enabled = False
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 1
        Width = 121
      end
      object rb_runable: TcxRadioButton
        Left = 218
        Top = 4
        Width = 84
        Height = 17
        Caption = #3648#3588#3619#3639#3656#3629#3591#3619#3633#3609#3651#3627#3657
        Checked = True
        TabOrder = 2
        TabStop = True
        OnClick = rb_keyClick
        Transparent = True
      end
      object rb_key: TcxRadioButton
        Left = 218
        Top = 27
        Width = 84
        Height = 17
        Caption = #3588#3637#3618#3660#3648#3629#3591
        TabOrder = 3
        OnClick = rb_keyClick
        Transparent = True
      end
    end
  end
  object cb_doc_type: THisButtonEdit
    Left = 97
    Top = 38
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
    TabOrder = 1
    Width = 71
  end
  object cxTextEdit1: TcxTextEdit
    Left = 168
    Top = 38
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 11
    Width = 180
  end
  object de_AssignDate: TcxDateEdit
    Left = 97
    Top = 151
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 6
    Width = 121
  end
end
