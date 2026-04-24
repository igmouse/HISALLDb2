object frmAuthorization: TfrmAuthorization
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Authorization'
  ClientHeight = 157
  ClientWidth = 360
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 16
  object cxLabel1: TcxLabel
    Left = 35
    Top = 26
    AutoSize = False
    Caption = 'User :'
    Properties.Alignment.Horz = taRightJustify
    Transparent = True
    Height = 20
    Width = 84
    AnchorX = 119
  end
  object cxLabel2: TcxLabel
    Left = 35
    Top = 63
    AutoSize = False
    Caption = 'Password :'
    Properties.Alignment.Horz = taRightJustify
    Transparent = True
    Height = 20
    Width = 84
    AnchorX = 119
  end
  object e_username: TcxTextEdit
    Left = 125
    Top = 25
    TabOrder = 0
    Width = 191
  end
  object e_password: TcxTextEdit
    Left = 125
    Top = 62
    Properties.EchoMode = eemPassword
    TabOrder = 1
    Width = 191
  end
  object b_cancel: TcxButton
    Left = 218
    Top = 107
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object b_ok: TcxButton
    Left = 74
    Top = 107
    Width = 75
    Height = 25
    Caption = 'OK'
    TabOrder = 2
    OnClick = b_okClick
  end
end
