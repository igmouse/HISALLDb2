object frmVideoCapture: TfrmVideoCapture
  Left = 384
  Top = 75
  Caption = 'Video Capture'
  ClientHeight = 555
  ClientWidth = 611
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object VideoWindow: TVideoWindow
    Left = 0
    Top = 0
    Width = 611
    Height = 460
    FilterGraph = FilterGraph
    VMROptions.Mode = vmrWindowed
    VMROptions.Streams = 1
    VMROptions.Preferences = []
    Color = clBlack
    PopupMenu = pp_device
    Align = alClient
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 460
    Width = 611
    Height = 95
    ActivePage = cxTabSheet1
    Align = alBottom
    HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    TabOrder = 1
    ClientRectBottom = 95
    ClientRectRight = 611
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 437
        Top = 13
        Width = 27
        Height = 13
        Caption = #3616#3634#3614#3607#3637#3656
        Transparent = True
      end
      object Label2: TLabel
        Left = 525
        Top = 13
        Width = 51
        Height = 13
        Caption = #3648#3621#3639#3629#3585#3616#3634#3614#3607#3637#3656
        Transparent = True
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 107
        Height = 95
        Align = alLeft
        BevelInner = bvLowered
        BevelWidth = 2
        BorderWidth = 2
        TabOrder = 0
        object img1: TImage
          Tag = 1
          Left = 6
          Top = 6
          Width = 95
          Height = 83
          Align = alClient
          Proportional = True
          Stretch = True
          OnClick = img1Click
          ExplicitHeight = 81
        end
      end
      object Panel1: TPanel
        Left = 321
        Top = 0
        Width = 107
        Height = 95
        Align = alLeft
        BevelInner = bvLowered
        BevelWidth = 2
        BorderWidth = 2
        TabOrder = 1
        object img4: TImage
          Tag = 4
          Left = 6
          Top = 6
          Width = 95
          Height = 83
          Align = alClient
          Proportional = True
          Stretch = True
          OnClick = img1Click
          ExplicitHeight = 81
        end
      end
      object Panel2: TPanel
        Left = 107
        Top = 0
        Width = 107
        Height = 95
        Align = alLeft
        BevelInner = bvLowered
        BevelWidth = 2
        BorderWidth = 2
        TabOrder = 2
        object img2: TImage
          Tag = 2
          Left = 6
          Top = 6
          Width = 95
          Height = 83
          Align = alClient
          Proportional = True
          Stretch = True
          OnClick = img1Click
          ExplicitHeight = 81
        end
      end
      object Panel3: TPanel
        Left = 214
        Top = 0
        Width = 107
        Height = 95
        Align = alLeft
        BevelInner = bvLowered
        BevelWidth = 2
        BorderWidth = 2
        TabOrder = 3
        object img3: TImage
          Tag = 3
          Left = 6
          Top = 6
          Width = 95
          Height = 83
          Align = alClient
          Proportional = True
          Stretch = True
          OnClick = img1Click
          ExplicitHeight = 81
        end
      end
      object b_ok: TcxButton
        Left = 524
        Top = 37
        Width = 81
        Height = 25
        Caption = #3605#3585#3621#3591
        LookAndFeel.Kind = lfOffice11
        TabOrder = 4
        OnClick = b_okClick
      end
      object b_cancel: TcxButton
        Left = 524
        Top = 65
        Width = 81
        Height = 25
        Cancel = True
        Caption = #3618#3585#3648#3621#3636#3585
        LookAndFeel.Kind = lfOffice11
        ModalResult = 2
        TabOrder = 5
      end
      object b_capture: TcxButton
        Left = 435
        Top = 36
        Width = 81
        Height = 25
        Caption = 'Capture'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 6
        OnClick = b_captureClick
      end
      object b_clear: TcxButton
        Left = 435
        Top = 64
        Width = 81
        Height = 25
        Caption = 'Clear'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 7
        OnClick = b_clearClick
      end
    end
  end
  object Filter: TFilter
    BaseFilter.data = {00000000}
    FilterGraph = FilterGraph
    Left = 42
    Top = 117
  end
  object FilterGraph: TFilterGraph
    Mode = gmCapture
    GraphEdit = True
    LinearVolume = True
    Left = 43
    Top = 52
  end
  object SampleGrabber: TSampleGrabber
    FilterGraph = FilterGraph
    MediaType.data = {
      7669647300001000800000AA00389B717DEB36E44F52CE119F530020AF0BA770
      FFFFFFFF0000000001000000809F580556C3CE11BF0100AA0055595A00000000
      0000000000000000}
    Left = 127
    Top = 53
  end
  object pp_device: TPopupMenu
    Left = 315
    Top = 206
  end
end
