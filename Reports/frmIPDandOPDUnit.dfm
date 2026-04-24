object FrmIPDAndOPDReport: TFrmIPDAndOPDReport
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3586#3657#3629#3617#3641#3621
  ClientHeight = 174
  ClientWidth = 424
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
    Left = 39
    Top = 83
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 223
    Top = 84
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object Label3: TLabel
    Left = 43
    Top = 53
    Width = 21
    Height = 13
    Alignment = taRightJustify
    Caption = #3594#3639#3656#3629' :'
  end
  object de_date: TcxDateEdit
    Left = 69
    Top = 80
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 3
    OnExit = de_dateExit
    Width = 121
  end
  object de_todate: TcxDateEdit
    Left = 263
    Top = 80
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 4
    Width = 121
  end
  object b_ok: TcxButton
    Left = 106
    Top = 121
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 5
  end
  object b_cancel: TcxButton
    Left = 248
    Top = 121
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 6
  end
  object rb_opd: TcxRadioButton
    Left = 68
    Top = 16
    Width = 61
    Height = 17
    Caption = 'OPD'
    TabOrder = 0
    TabStop = True
    Transparent = True
  end
  object rb_ipd: TcxRadioButton
    Left = 153
    Top = 16
    Width = 53
    Height = 17
    Caption = 'IPD'
    Checked = True
    TabOrder = 1
    TabStop = True
    Transparent = True
  end
  object e_emp_cd: THisButtonEdit
    Tag = 1
    Left = 69
    Top = 50
    HISProperties.DataSource = dm_master.ds_emp
    HISProperties.Lookup = e_emp_des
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
    TabOrder = 2
    Width = 96
  end
  object e_emp_des: TcxTextEdit
    Left = 167
    Top = 50
    TabStop = False
    Enabled = False
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.BorderColor = clBtnShadow
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 7
    Width = 217
  end
end
