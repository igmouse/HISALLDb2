object frmSummaryReport36: TfrmSummaryReport36
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = '26. Summary Report'
  ClientHeight = 114
  ClientWidth = 428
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
    Left = 43
    Top = 40
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 207
    Top = 40
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object Label3: TLabel
    Left = 206
    Top = 11
    Width = 39
    Height = 13
    Caption = #3648#3619#3637#3618#3591#3605#3634#3617
    Visible = False
  end
  object de_date: TcxDateEdit
    Left = 80
    Top = 37
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object de_dateto: TcxDateEdit
    Left = 250
    Top = 37
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object b_ok: TcxButton
    Left = 104
    Top = 75
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 2
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 232
    Top = 75
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
  object cb_checkdischange: TcxCheckBox
    Left = 44
    Top = 8
    Caption = #3607#3633#3657#3591#3627#3617#3604'('#3618#3633#3591#3652#3617#3656' Dischaged)'
    Properties.OnChange = cb_checkdischangePropertiesChange
    TabOrder = 4
    Transparent = True
    Visible = False
    Width = 157
  end
  object cxComboBox1: TcxComboBox
    Left = 250
    Top = 8
    Properties.Items.Strings = (
      #3605#3634#3617#3623#3633#3609#3607#3637#3656
      #3605#3634#3617#3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619)
    TabOrder = 5
    Text = #3605#3634#3617#3623#3633#3609#3607#3637#3656
    Visible = False
    Width = 121
  end
end
