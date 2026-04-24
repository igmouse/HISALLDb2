object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Change IP'
  ClientHeight = 163
  ClientWidth = 320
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
  object lb_ip: TListBox
    Left = 8
    Top = 8
    Width = 212
    Height = 147
    ItemHeight = 13
    TabOrder = 0
  end
  object b_save: TButton
    Left = 226
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 1
    OnClick = b_saveClick
  end
end
