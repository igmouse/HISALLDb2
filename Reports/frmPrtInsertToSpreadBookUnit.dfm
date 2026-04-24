object frmPrtInsertToSpreadBook: TfrmPrtInsertToSpreadBook
  Left = 0
  Top = 0
  BorderIcons = [biMinimize, biMaximize]
  BorderStyle = bsDialog
  Caption = 'Indicator'
  ClientHeight = 56
  ClientWidth = 493
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object ssb: TcxSpreadSheetBook
    Left = 125
    Top = 27
    Width = 248
    Height = 78
    Visible = False
    DefaultStyle.Font.Name = 'Tahoma'
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -11
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    PainterType = ptOfficeXPStyle
  end
  object ProgressBar1: TProgressBar
    Left = 16
    Top = 15
    Width = 462
    Height = 25
    Smooth = True
    TabOrder = 1
  end
  object cdsSpreadBook: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 59
    Top = 16
  end
end
