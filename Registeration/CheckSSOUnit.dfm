object FrmCheckSSO: TFrmCheckSSO
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3605#3619#3623#3592#3626#3629#3610#3626#3636#3607#3608#3636' '#3611#3619#3632#3585#3633#3609#3626#3633#3591#3588#3617' online'
  ClientHeight = 590
  ClientWidth = 944
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 944
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      944
      41)
    object Label1: TLabel
      Left = 281
      Top = 13
      Width = 105
      Height = 16
      Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609' '
    end
    object img1: TImage
      Left = 838
      Top = 1
      Width = 105
      Height = 39
      Align = alRight
      Visible = False
      ExplicitLeft = 853
      ExplicitTop = -4
    end
    object b_getdata: TButton
      Left = 664
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Get'
      TabOrder = 0
      Visible = False
      OnClick = b_getdataClick
    end
    object b_checkdata: TButton
      Left = 583
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Check'
      TabOrder = 1
      Visible = False
      OnClick = b_checkdataClick
    end
    object TxtSearchCID: TEdit
      Left = 392
      Top = 9
      Width = 145
      Height = 24
      Enabled = False
      TabOrder = 2
      OnKeyPress = TxtSearchCIDKeyPress
    end
    object b_load: TButton
      Left = 16
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Refesh'
      TabOrder = 3
      OnClick = b_loadClick
    end
    object Button1: TButton
      Left = 552
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight]
      Caption = 'Print'
      TabOrder = 4
      OnClick = Button1Click
    end
    object TextMemo: TMemo
      Left = 745
      Top = 1
      Width = 93
      Height = 39
      Align = alRight
      TabOrder = 5
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 944
    Height = 549
    Align = alClient
    Caption = 'Panel2'
    TabOrder = 1
    object WebBrowser1: TWebBrowser
      Left = 1
      Top = 1
      Width = 942
      Height = 530
      Align = alClient
      TabOrder = 0
      OnProgressChange = WebBrowser1ProgressChange
      OnBeforeNavigate2 = WebBrowser1BeforeNavigate2
      OnNavigateComplete2 = WebBrowser1NavigateComplete2
      OnDocumentComplete = WebBrowser1DocumentComplete
      ExplicitWidth = 944
      ExplicitHeight = 532
      ControlData = {
        4C0000005C610000C73600000000000000000000000000000000000000000000
        000000004C000000000000000000000001000000E0D057007335CF11AE690800
        2B2E12620A000000000000004C0000000114020000000000C000000000000046
        8000000000000000000000000000000000000000000000000000000000000000
        00000000000000000100000000000000000000000000000000000000}
    end
    object ProgressBar1: TProgressBar
      Left = 1
      Top = 531
      Width = 942
      Height = 17
      Align = alBottom
      TabOrder = 1
    end
  end
  object CDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 464
    Top = 288
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = Timer1Timer
    Left = 424
    Top = 168
  end
  object Timer2: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = Timer2Timer
    Left = 424
    Top = 224
  end
  object Timer3: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = Timer3Timer
    Left = 424
    Top = 296
  end
  object Timer4: TTimer
    Enabled = False
    Interval = 5
    OnTimer = Timer4Timer
    Left = 424
    Top = 352
  end
end
