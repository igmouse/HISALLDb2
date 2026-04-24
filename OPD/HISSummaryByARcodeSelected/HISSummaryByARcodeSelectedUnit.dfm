object frmHISSummaryByARcodeSelected: TfrmHISSummaryByARcodeSelected
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3651#3610#3626#3619#3640#3611#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618#3605#3634#3617#3610#3619#3636#3625#3633#3607' AR '#3649#3610#3610#3648#3621#3639#3629#3585'('#3618#3633#3591#3652#3617#3656#3652#3604#3657#3648#3585#3655#3610#3648#3591#3636#3609')'
  ClientHeight = 133
  ClientWidth = 422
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
    Left = 46
    Top = 5
    Width = 63
    Height = 13
    Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
    Visible = False
  end
  object Label1: TLabel
    Left = 77
    Top = 47
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 204
    Top = 47
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object cb_ar: THisButtonEdit
    Left = 113
    Top = 2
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
    TabOrder = 2
    Visible = False
    Width = 71
  end
  object e_ar: TcxTextEdit
    Left = 183
    Top = 2
    TabStop = False
    Style.Color = 16444124
    Style.TextColor = clBlack
    TabOrder = 5
    Visible = False
    Width = 181
  end
  object de_date: TcxDateEdit
    Left = 107
    Top = 43
    Properties.SaveTime = False
    Properties.ShowTime = False
    Properties.OnChange = de_datePropertiesChange
    TabOrder = 0
    Width = 92
  end
  object de_todate: TcxDateEdit
    Left = 246
    Top = 43
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 92
  end
  object b_ok: TcxButton
    Left = 118
    Top = 89
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 3
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 222
    Top = 89
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 4
  end
end
