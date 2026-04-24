object UpdateFinanceXlsxFrm: TUpdateFinanceXlsxFrm
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3629#3629#3585#3627#3609#3656#3623#3618' '#3648#3614#3636#3656#3617'/'#3605#3633#3604#3585#3634#3619#3648#3591#3636#3609
  ClientHeight = 128
  ClientWidth = 424
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object b_files: TcxButtonEdit
    Left = 32
    Top = 24
    Properties.Buttons = <
      item
        Default = True
        Kind = bkEllipsis
      end>
    Properties.OnButtonClick = b_filesPropertiesButtonClick
    TabOrder = 0
    Width = 361
  end
  object b_ok: TcxButton
    Left = 96
    Top = 72
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 1
  end
  object b_cancel: TcxButton
    Left = 248
    Top = 72
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 2
  end
  object OpenDialog1: TOpenDialog
    Left = 40
    Top = 48
  end
end
