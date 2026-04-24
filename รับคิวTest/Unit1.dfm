object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 391
  ClientWidth = 751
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
  object Label1: TLabel
    Left = 288
    Top = 129
    Width = 31
    Height = 13
    Caption = 'Label1'
  end
  object Button1: TButton
    Left = 176
    Top = 185
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object MediaPlayer1: TMediaPlayer
    Left = 376
    Top = 112
    Width = 253
    Height = 30
    AutoRewind = False
    DoubleBuffered = True
    Shareable = True
    ParentDoubleBuffered = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnNotify = MediaPlayer1Notify
  end
  object Edit1: TEdit
    Left = 120
    Top = 72
    Width = 289
    Height = 21
    TabOrder = 2
    Text = #3627#3657#3629#3591#3605#3619#3623#3592#3607#3637#3656'|u|t|5'
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 10
    OnTimer = Timer1Timer
    Left = 328
    Top = 192
  end
end
