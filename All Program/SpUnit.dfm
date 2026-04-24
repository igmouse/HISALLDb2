object SpFrm: TSpFrm
  Left = 423
  Top = 315
  AlphaBlendValue = 10
  BorderIcons = [biMinimize, biMaximize]
  BorderStyle = bsNone
  ClientHeight = 174
  ClientWidth = 347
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
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 347
    Height = 174
    Align = alClient
    TabOrder = 0
    object Shader1: TShader
      Left = 1
      Top = 1
      Width = 345
      Height = 172
      Align = alClient
      Caption = 'Shader1sdfg'
      UseDockManager = False
      TabOrder = 0
      Direction = False
      Version = '1.2.1.1'
      object EllipsLabel1: TEllipsLabel
        Left = 87
        Top = 67
        Width = 184
        Height = 25
        Caption = 'L o a d i n g . . . . .'
        Font.Charset = THAI_CHARSET
        Font.Color = clWhite
        Font.Height = -21
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        EllipsType = etNone
        Version = '1.0.0.0'
      end
    end
  end
end
