object frmMessageWaiting: TfrmMessageWaiting
  Left = 455
  Top = 279
  BorderStyle = bsNone
  Caption = 'frmMessageWaiting'
  ClientHeight = 82
  ClientWidth = 511
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object RzPanel1: TRzPanel
    Left = 0
    Top = 0
    Width = 511
    Height = 82
    Align = alClient
    BorderOuter = fsFlatBold
    BorderShadow = clWhite
    Color = clWhite
    TabOrder = 0
    object RzLabel1: TRzLabel
      Left = 188
      Top = 23
      Width = 153
      Height = 33
      Caption = 'Waiting........'
      Font.Charset = THAI_CHARSET
      Font.Color = clNavy
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
  end
end
