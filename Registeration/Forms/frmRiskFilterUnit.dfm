object frmRiskFilter: TfrmRiskFilter
  Left = 0
  Top = 0
  Caption = #3588#3633#3604#3585#3619#3629#3591#3588#3623#3634#3617#3648#3626#3637#3618#3591
  ClientHeight = 516
  ClientWidth = 569
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 482
    Width = 569
    Height = 34
    ActivePage = cxTabSheet1
    Align = alBottom
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 34
    ClientRectRight = 569
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 12
        Top = 9
        Width = 56
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3610#3619#3636#3585#3634#3619' :'
      end
      object bSave: TcxButton
        Left = 175
        Top = 6
        Width = 75
        Height = 21
        Caption = #3610#3633#3609#3607#3638#3585
        TabOrder = 0
        OnClick = bSaveClick
      end
      object deVisitDate: TcxDateEdit
        Left = 70
        Top = 6
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 1
        Width = 103
      end
    end
  end
  inline frameRiskFilter1: TframeRiskFilter
    Left = 0
    Top = 0
    Width = 569
    Height = 482
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 569
    ExplicitHeight = 482
    inherited sbMain: THISScrollBox
      Width = 569
      Height = 482
      ExplicitWidth = 569
      ExplicitHeight = 482
    end
  end
end
