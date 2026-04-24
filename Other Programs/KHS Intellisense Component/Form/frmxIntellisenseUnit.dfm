object FrmxIntellisense: TFrmxIntellisense
  Left = 0
  Top = 0
  Caption = 'Intellisense'
  ClientHeight = 182
  ClientWidth = 601
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object lbSense: TcxListBox
    Left = 0
    Top = 33
    Width = 601
    Height = 149
    Align = alClient
    ItemHeight = 20
    Items.Strings = (
      'Chana Janpho'
      'A1'
      'asdf'
      'asdfa'
      'sd'
      'f adsfgas'
      'dg'
      ' as'
      'd'
      'asd'
      ' a'
      'sd'
      'asd'
      'f'
      'a sd'
      'as'
      'dg '
      'asd'
      'g'
      'a sdga'
      'sdg'
      'asdf'
      'as'
      'dgadg')
    ListStyle = lbOwnerDrawFixed
    ParentFont = False
    Style.Color = clInfoBk
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -16
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.HotTrack = True
    Style.IsFontAssigned = True
    TabOrder = 0
    OnDblClick = lbSenseDblClick
    OnDrawItem = lbSenseDrawItem
    OnKeyDown = lbSenseKeyDown
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 601
    Height = 33
    Align = alTop
    ParentShowHint = False
    ShowHint = False
    TabOrder = 1
    Visible = False
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 29
    ClientRectLeft = 4
    ClientRectRight = 597
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object lStatus: TcxLabel
        AlignWithMargins = True
        Left = 3
        Top = 3
        Align = alClient
        AutoSize = False
        Caption = 'lStatus'
        Transparent = True
        Height = 19
        Width = 587
      end
    end
  end
end
