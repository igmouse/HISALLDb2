object frmMessageBox: TfrmMessageBox
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Message Box'
  ClientHeight = 237
  ClientWidth = 440
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object bClose: TcxButton
    Left = 177
    Top = 204
    Width = 75
    Height = 25
    Caption = #3611#3636#3604
    TabOrder = 0
    OnClick = bCloseClick
  end
  object mmDetail: TcxMemo
    Left = 8
    Top = 8
    TabOrder = 1
    Height = 180
    Width = 424
  end
end
