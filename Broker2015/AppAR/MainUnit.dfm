object frmAppAR: TfrmAppAR
  Left = 0
  Top = 0
  Caption = 'Application AR'
  ClientHeight = 217
  ClientWidth = 689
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
  object lv_connect: TListView
    Left = 0
    Top = 0
    Width = 689
    Height = 198
    Align = alClient
    BevelInner = bvNone
    Columns = <
      item
        Caption = 'Id'
        Width = 60
      end
      item
        Caption = 'User Name'
        Width = 150
      end
      item
        Caption = 'Database'
        Width = 150
      end
      item
        Caption = 'Server Name'
        Width = 150
      end
      item
        Caption = 'IP'
        Width = 150
      end>
    ParentShowHint = False
    ShowHint = False
    TabOrder = 0
    ViewStyle = vsReport
    ExplicitWidth = 590
    ExplicitHeight = 214
  end
  object sb_main: TStatusBar
    Left = 0
    Top = 198
    Width = 689
    Height = 19
    Panels = <
      item
        Width = 150
      end
      item
        Width = 50
      end>
    ExplicitTop = 214
    ExplicitWidth = 590
  end
  object ApplicationEvents1: TApplicationEvents
    OnMinimize = ApplicationEvents1Minimize
    OnRestore = ApplicationEvents1Restore
    Left = 119
    Top = 49
  end
  object ti_tray: TTrayIcon
    Hint = 'Application AR 2015'
    BalloonHint = 'Application AR 2015'
    BalloonTitle = 'Application AR 2015'
    BalloonFlags = bfInfo
    PopupMenu = ppm_main
    Visible = True
    OnDblClick = ti_trayDblClick
    Left = 197
    Top = 50
  end
  object t_main: TTimer
    OnTimer = t_mainTimer
    Left = 263
    Top = 49
  end
  object ppm_main: TPopupMenu
    Left = 319
    Top = 48
    object Open1: TMenuItem
      Caption = '&Open'
      Default = True
      OnClick = Open1Click
    end
    object mi_exit: TMenuItem
      Caption = 'Exit'
      OnClick = mi_exitClick
    end
  end
end
