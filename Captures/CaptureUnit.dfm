object frmCapture: TfrmCapture
  Left = 300
  Top = 113
  Caption = #3606#3656#3634#3618#3616#3634#3614
  ClientHeight = 451
  ClientWidth = 546
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object VideoWindow1: TVideoWindow
    Left = 0
    Top = 0
    Width = 546
    Height = 350
    OnPaint = VideoWindow1Paint
    FilterGraph = FilterGraph1
    VMROptions.Mode = vmrWindowed
    Color = clBlack
    Align = alClient
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 350
    Width = 546
    Height = 101
    Align = alBottom
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = ''
    ClientRectBottom = 101
    ClientRectRight = 546
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Pic1: TImage
        Left = 3
        Top = 4
        Width = 105
        Height = 94
        OnClick = Pic1Click
      end
      object Pic2: TImage
        Tag = 1
        Left = 113
        Top = 4
        Width = 105
        Height = 94
        OnClick = Pic1Click
      end
      object Pic3: TImage
        Tag = 2
        Left = 223
        Top = 4
        Width = 105
        Height = 94
        OnClick = Pic1Click
      end
      object Pic4: TImage
        Tag = 3
        Left = 333
        Top = 4
        Width = 105
        Height = 94
        OnClick = Pic1Click
      end
      object b_capture: TcxButton
        Left = 448
        Top = 4
        Width = 92
        Height = 30
        Caption = #3606#3656#3634#3618#3616#3634#3614
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
        OnClick = b_captureClick
      end
      object b_ok: TcxButton
        Left = 448
        Top = 35
        Width = 92
        Height = 30
        Caption = #3605#3585#3621#3591
        LookAndFeel.Kind = lfOffice11
        ModalResult = 1
        TabOrder = 1
        OnClick = b_okClick
      end
      object b_cancel: TcxButton
        Left = 448
        Top = 66
        Width = 92
        Height = 30
        Cancel = True
        Caption = #3618#3585#3648#3621#3636#3585
        LookAndFeel.Kind = lfOffice11
        ModalResult = 2
        TabOrder = 2
      end
    end
  end
  object FilterGraph1: TFilterGraph
    Mode = gmCapture
    GraphEdit = True
    LinearVolume = True
    Left = 68
    Top = 50
  end
  object SampleGrabber1: TSampleGrabber
    FilterGraph = FilterGraph1
    MediaType.data = {
      7669647300001000800000AA00389B717DEB36E44F52CE119F530020AF0BA770
      FFFFFFFF0000000001000000809F580556C3CE11BF0100AA0055595A00000000
      0000000000000000}
    Left = 68
    Top = 103
  end
  object Filter1: TFilter
    BaseFilter.data = {00000000}
    FilterGraph = FilterGraph1
    Left = 128
    Top = 50
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 150
    OnTimer = Timer1Timer
    Left = 311
    Top = 232
  end
end
