object frmSaveAs: TfrmSaveAs
  Left = 0
  Top = 0
  Caption = 'Save as'
  ClientHeight = 164
  ClientWidth = 596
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
  object e_filename: TcxTextEdit
    Left = 48
    Top = 40
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -21
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 0
    Width = 497
  end
  object b_ok: TcxButton
    Left = 184
    Top = 112
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object b_cancel: TcxButton
    Left = 336
    Top = 112
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object cxLabel1: TcxLabel
    Left = 48
    Top = 17
    Caption = 'FileName'
    Transparent = True
  end
end
