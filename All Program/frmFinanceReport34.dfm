object FrmFinanceReport341: TFrmFinanceReport341
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'FrmFinanceReport341'
  ClientHeight = 197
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
  object Label1: TLabel
    Left = 59
    Top = 76
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 223
    Top = 76
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object Label3: TLabel
    Left = 37
    Top = 44
    Width = 49
    Height = 13
    Alignment = taRightJustify
    Caption = #3594#3639#3656#3629#3649#3614#3607#3618#3660' :'
  end
  object Label4: TLabel
    Left = 8
    Top = 107
    Width = 78
    Height = 13
    Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
  end
  object de_date: TcxDateEdit
    Left = 96
    Top = 73
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object de_dateto: TcxDateEdit
    Left = 266
    Top = 73
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object b_ok: TcxButton
    Left = 109
    Top = 147
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 2
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 237
    Top = 147
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
  object cb_checkdischange: TcxCheckBox
    Left = 76
    Top = 8
    Caption = #3618#3585#3648#3621#3636#3585
    TabOrder = 4
    Transparent = True
    Visible = False
    Width = 69
  end
  object e_doctor_cd: THisButtonEdit
    Tag = 1
    Left = 96
    Top = 40
    HISProperties.DataSource = dm_master.ds_dr
    HISProperties.Lookup = e_doctor_des
    HISProperties.FieldsName = 'em_cd;em_des'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Description"'
    HISProperties.ReturnValue = 'em_cd'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'em_cd'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'em_des'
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
    TabOrder = 5
    Width = 96
  end
  object e_doctor_des: TcxTextEdit
    Left = 194
    Top = 40
    TabStop = False
    Enabled = False
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.BorderColor = clBtnShadow
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 6
    Width = 193
  end
  object cb_type: TcxComboBox
    Left = 96
    Top = 104
    Properties.DropDownListStyle = lsFixedList
    Properties.Items.Strings = (
      #3607#3633#3657#3591#3627#3617#3604
      #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609
      #3651#3610#3649#3592#3657#3591#3627#3609#3637#3657
      #3651#3610#3649#3592#3657#3591#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618)
    TabOrder = 7
    Text = #3607#3633#3657#3591#3627#3617#3604
    Width = 121
  end
end
