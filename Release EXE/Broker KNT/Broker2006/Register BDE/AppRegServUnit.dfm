object AppRegServFrm: TAppRegServFrm
  Left = 350
  Top = 179
  Width = 340
  Height = 246
  Caption = 'Reg Server (BDE)'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMinimized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object sb_main: TStatusBar
    Left = 0
    Top = 191
    Width = 332
    Height = 21
    Panels = <
      item
        Text = 'Client : 0'
        Width = 70
      end
      item
        Text = 'Allocate Memory : 0'
        Width = 50
      end>
  end
  object lv_connect: TcxListView
    Left = 0
    Top = 70
    Width = 332
    Height = 121
    Align = alClient
    Columns = <
      item
        AutoSize = True
        Caption = 'User Name'
      end
      item
        Caption = 'Department'
        Width = 100
      end
      item
        Caption = 'IP'
        Width = 100
      end>
    PopupMenu = ppm_main
    Style.BorderStyle = cbsOffice11
    Style.HotTrack = True
    Style.LookAndFeel.Kind = lfOffice11
    Style.LookAndFeel.NativeStyle = False
    Style.Shadow = False
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 1
    ViewStyle = vsReport
  end
  object m_systeminfo: TcxMemo
    Left = 0
    Top = 0
    Align = alTop
    Lines.Strings = (
      'm_systeminfo')
    Properties.ReadOnly = True
    Properties.ScrollBars = ssVertical
    TabOrder = 2
    Height = 70
    Width = 332
  end
  object t_main: TTimer
    OnTimer = t_mainTimer
    Left = 213
    Top = 89
  end
  object ppm_main: TPopupMenu
    Left = 37
    Top = 88
    object mi_item: TMenuItem
      Caption = 'Disconnect'
      OnClick = mi_itemClick
    end
  end
end
