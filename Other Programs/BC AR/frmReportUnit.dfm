object frmReport: TfrmReport
  Left = 395
  Top = 32
  BorderStyle = bsDialog
  Caption = #3619#3634#3618#3591#3634#3609
  ClientHeight = 117
  ClientWidth = 496
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 11
    Top = 13
    Width = 44
    Height = 13
    Caption = #3605#3633#3623#3648#3621#3639#3629#3585' :'
    Transparent = True
  end
  object Label2: TLabel
    Left = 184
    Top = 14
    Width = 20
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656
    Transparent = True
  end
  object Label3: TLabel
    Left = 339
    Top = 14
    Width = 11
    Height = 13
    Caption = #3606#3638#3591
    Transparent = True
  end
  object Label4: TLabel
    Left = 26
    Top = 39
    Width = 28
    Height = 13
    Caption = #3594#3609#3636#3604' :'
    Transparent = True
  end
  object cb_select_show: TcxComboBox
    Tag = 1
    Left = 56
    Top = 10
    Properties.DropDownListStyle = lsFixedList
    Properties.Items.Strings = (
      #3618#3633#3591#3652#3617#3656#3652#3604#3657#3626#3656#3591
      #3626#3656#3591#3649#3621#3657#3623
      #3607#3633#3657#3591#3627#3617#3604)
    TabOrder = 0
    Text = #3618#3633#3591#3652#3617#3656#3652#3604#3657#3626#3656#3591
    Width = 121
  end
  object de_start: TcxDateEdit
    Tag = 1
    Left = 211
    Top = 10
    Properties.SaveTime = False
    Properties.ShowTime = False
    Properties.OnChange = de_startPropertiesChange
    TabOrder = 1
    Width = 121
  end
  object de_end: TcxDateEdit
    Tag = 1
    Left = 357
    Top = 10
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 2
    Width = 121
  end
  object b_ok: TcxButton
    Left = 151
    Top = 74
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object b_cancel: TcxButton
    Left = 270
    Top = 74
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 4
  end
  object cb_design: TcxCheckBox
    Left = 190
    Top = 38
    Caption = 'Design'
    TabOrder = 5
    Transparent = True
    Width = 66
  end
  object cb_type: TcxComboBox
    Tag = 1
    Left = 56
    Top = 36
    Properties.DropDownListStyle = lsFixedList
    Properties.Items.Strings = (
      #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609
      #3651#3610#3649#3592#3657#3591#3627#3609#3637#3657
      #3651#3610#3649#3592#3657#3591#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
      #3651#3610#3594#3635#3619#3632#3627#3609#3637#3657
      #3651#3610#3648#3626#3619#3655#3592' Extra'
      #3648#3591#3636#3609#3613#3634#3585
      #3648#3591#3636#3609#3617#3633#3604#3592#3635)
    TabOrder = 6
    Text = #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609
    Width = 121
  end
end
