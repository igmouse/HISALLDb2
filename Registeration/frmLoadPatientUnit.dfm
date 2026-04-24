object frmLoadPatient: TfrmLoadPatient
  Left = 0
  Top = 0
  Caption = 'frmLoadPatient'
  ClientHeight = 438
  ClientWidth = 741
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 395
    Width = 741
    Height = 43
    ActivePage = cxTabSheet1
    Align = alBottom
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 43
    ClientRectRight = 741
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object bLoadFile: TcxButton
        Left = 7
        Top = 6
        Width = 75
        Height = 25
        Caption = 'Load files'
        TabOrder = 0
        OnClick = bLoadFileClick
      end
      object cxLabel1: TcxLabel
        Left = 205
        Top = 6
        Caption = 'cxLabel1'
      end
    end
  end
  object ssLoadXLS: TcxSpreadSheet
    Left = 0
    Top = 0
    Width = 741
    Height = 395
    Align = alClient
    DefaultStyle.Font.Name = 'Tahoma'
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -11
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    PainterType = ptOfficeXPStyle
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 350
    ExplicitHeight = 200
  end
end
