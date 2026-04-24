object frmShowImage: TfrmShowImage
  Left = 320
  Top = 145
  Caption = #3619#3641#3611#3616#3634#3614
  ClientHeight = 400
  ClientWidth = 611
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 375
    Width = 611
    Height = 25
    ActivePage = cxTabSheet1
    Align = alBottom
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 25
    ClientRectRight = 611
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      DesignSize = (
        611
        25)
      object bPrint: TcxButton
        Left = 3
        Top = 3
        Width = 75
        Height = 20
        Caption = #3614#3636#3617#3614#3660
        TabOrder = 0
        OnClick = bPrintClick
      end
      object bClose: TcxButton
        Left = 533
        Top = 3
        Width = 75
        Height = 20
        Anchors = [akRight, akBottom]
        Caption = #3611#3636#3604
        TabOrder = 1
        OnClick = bCloseClick
      end
    end
  end
  object im_id: TcxImage
    Left = 0
    Top = 0
    Align = alClient
    TabOrder = 1
    Height = 375
    Width = 611
  end
  object pdPrint: TPrintDialog
    Left = 69
    Top = 56
  end
  object psdPrint: TPrinterSetupDialog
    Left = 147
    Top = 58
  end
end
