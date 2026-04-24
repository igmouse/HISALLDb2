object FrmMain: TFrmMain
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 
    #3650#3611#3619#3649#3585#3619#3617#3605#3619#3623#3592#3626#3629#3610#3626#3636#3607#3608#3636' '#3626#3611#3594#3626'. '#3649#3621#3632' '#3611#3585#3626'. online ('#3648#3623#3629#3619#3660#3594#3633#3656#3609' 3) '#3651#3626#3656#3629#3633#3585#3625#3619 +
    #3605#3634#3617#3616#3634#3614#3651#3627#3657#3629#3633#3605#3650#3609#3617#3633#3605#3636
  ClientHeight = 616
  ClientWidth = 934
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object sPageControl1: TsPageControl
    Left = 0
    Top = 0
    Width = 934
    Height = 616
    ActivePage = sTabSheet2
    Align = alClient
    TabOrder = 0
    OnChange = sPageControl1Change
    object sTabSheet2: TsTabSheet
      Caption = #3605#3619#3623#3592#3626#3629#3610#3626#3636#3607#3608#3636' '#3611#3585#3626'.'
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 926
        Height = 41
        Align = alTop
        TabOrder = 0
        DesignSize = (
          926
          41)
        object Label22: TLabel
          Left = 313
          Top = 13
          Width = 105
          Height = 16
          Anchors = [akLeft, akRight]
          Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609' '
        end
        object img1: TImage
          Left = 820
          Top = 1
          Width = 105
          Height = 39
          Align = alRight
          Visible = False
          ExplicitLeft = 853
          ExplicitTop = -4
        end
        object b_getdata: TButton
          Left = 800
          Top = 10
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
          Anchors = [akRight]
          Caption = 'Check'
          TabOrder = 1
          OnClick = b_checkdataClick
        end
        object Edit1: TEdit
          Left = 424
          Top = 9
          Width = 145
          Height = 24
          Anchors = [akLeft, akRight]
          TabOrder = 2
          OnKeyDown = Edit1KeyDown
          OnKeyPress = Edit1KeyPress
        end
        object b_load: TButton
          Left = 16
          Top = 8
          Width = 49
          Height = 25
          Caption = 'Step1'
          TabOrder = 3
          Visible = False
          OnClick = b_loadClick
        end
        object Button1: TButton
          Left = 664
          Top = 8
          Width = 75
          Height = 25
          Anchors = [akRight]
          Caption = 'Print'
          TabOrder = 4
          OnClick = Button1Click
        end
        object b_step2: TButton
          Left = 65
          Top = 8
          Width = 49
          Height = 25
          Caption = 'Step2'
          TabOrder = 5
          Visible = False
          OnClick = b_step2Click
        end
        object b_step3: TButton
          Left = 114
          Top = 8
          Width = 49
          Height = 25
          Caption = 'Step3'
          TabOrder = 6
          Visible = False
          OnClick = b_step3Click
        end
        object Button4: TButton
          Left = 736
          Top = 10
          Width = 75
          Height = 25
          Caption = 'Find'
          TabOrder = 7
          Visible = False
          OnClick = Button4Click
        end
        object TextMemo: TMemo
          Left = 727
          Top = 1
          Width = 93
          Height = 39
          Align = alRight
          TabOrder = 8
          Visible = False
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 41
        Width = 926
        Height = 527
        Align = alClient
        TabOrder = 1
        object WebBrowser1: TWebBrowser
          Left = 1
          Top = 1
          Width = 924
          Height = 525
          Align = alClient
          TabOrder = 0
          OnProgressChange = WebBrowser1ProgressChange
          OnNavigateComplete2 = WebBrowser1NavigateComplete2
          OnDocumentComplete = WebBrowser1DocumentComplete
          ExplicitLeft = 0
          ExplicitTop = 0
          ControlData = {
            4C000000805F0000433600000000000000000000000000000000000000000000
            000000004C000000000000000000000001000000E0D057007335CF11AE690800
            2B2E12620A000000000000004C0000000114020000000000C000000000000046
            8000000000000000000000000000000000000000000000000000000000000000
            00000000000000000100000000000000000000000000000000000000}
        end
      end
      object ProgressBar1: TProgressBar
        Left = 0
        Top = 568
        Width = 926
        Height = 17
        Align = alBottom
        TabOrder = 2
      end
    end
    object sTabSheet1: TsTabSheet
      Caption = #3605#3619#3623#3626#3629#3610#3626#3636#3607#3608#3636' '#3626#3611#3626#3594'.'
      object sPanel2: TsPanel
        Left = 0
        Top = 0
        Width = 926
        Height = 80
        Align = alTop
        BevelOuter = bvLowered
        Caption = 'sPanel2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ShowCaption = False
        ParentFont = False
        TabOrder = 0
        object Label1: TLabel
          Left = 146
          Top = 12
          Width = 125
          Height = 19
          Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609
        end
        object Label2: TLabel
          Left = 405
          Top = 42
          Width = 44
          Height = 19
          Caption = 'Token'
        end
        object Label20: TLabel
          Left = 146
          Top = 42
          Width = 26
          Height = 19
          Caption = 'PID'
        end
        object BtSearch: TButton
          Left = 527
          Top = 10
          Width = 146
          Height = 25
          Caption = #3605#3619#3623#3592#3626#3629#3610#3626#3636#3607#3608#3636
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = BtSearchClick
        end
        object BtClear: TButton
          Left = 679
          Top = 10
          Width = 108
          Height = 25
          Caption = #3648#3588#3621#3637#3618#3586#3657#3629#3617#3641#3621
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = BtClearClick
        end
        object BtPrint: TButton
          Left = 679
          Top = 72
          Width = 108
          Height = 25
          Caption = #3614#3636#3617#3614#3660#3619#3634#3618#3585#3634#3619
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          Visible = False
          OnClick = BtPrintClick
        end
        object TxtPid: TEdit
          Left = 205
          Top = 42
          Width = 194
          Height = 24
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
        object TxtSearchCID: TMaskEdit
          Left = 291
          Top = 9
          Width = 214
          Height = 27
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          OnKeyPress = TxtSearchCIDKeyPress
        end
        object TxtToken: TEdit
          Left = 462
          Top = 42
          Width = 194
          Height = 24
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 5
        end
        object Button2: TButton
          Left = 793
          Top = 72
          Width = 108
          Height = 25
          Caption = #3614#3636#3617#3614#3660#3619#3634#3618#3585#3634#3619
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 6
          Visible = False
          OnClick = Button2Click
        end
        object Button3: TButton
          Left = 793
          Top = 10
          Width = 108
          Height = 25
          Caption = #3614#3636#3617#3614#3660#3619#3634#3618#3585#3634#3619
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 7
          OnClick = Button3Click
        end
        object Button5: TButton
          Left = 679
          Top = 41
          Width = 108
          Height = 25
          Caption = 'Refresh Token'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 8
          OnClick = Button5Click
        end
      end
      object sStatusBar1: TsStatusBar
        Left = 0
        Top = 566
        Width = 926
        Height = 19
        Panels = <
          item
            Width = 200
          end
          item
            Width = 150
          end
          item
            Width = 150
          end
          item
            Width = 100
          end
          item
            Width = 50
          end
          item
            Width = 50
          end>
      end
      object GroupBox1: TsGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 83
        Width = 920
        Height = 119
        Align = alTop
        Caption = #3586#3657#3629#3617#3641#3621#3607#3633#3656#3623#3652#3611
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentColor = False
        ParentFont = False
        TabOrder = 2
        object Label3: TLabel
          Left = 44
          Top = 25
          Width = 22
          Height = 16
          Caption = 'CID'
          Transparent = True
        end
        object Label5: TLabel
          Left = 259
          Top = 25
          Width = 74
          Height = 16
          Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
          Transparent = True
        end
        object Label7: TLabel
          Left = 43
          Top = 55
          Width = 23
          Height = 16
          Caption = #3648#3614#3624
          Transparent = True
        end
        object Label8: TLabel
          Left = 148
          Top = 55
          Width = 38
          Height = 16
          Caption = #3623#3633#3609#3648#3585#3636#3604
          Transparent = True
        end
        object Label9: TLabel
          Left = 390
          Top = 55
          Width = 48
          Height = 16
          Caption = #3648#3594#3639#3657#3629#3594#3634#3605#3636
          Transparent = True
        end
        object Label10: TLabel
          Left = 39
          Top = 85
          Width = 27
          Height = 16
          Caption = #3627#3617#3641#3656#3607#3637#3656
          Transparent = True
        end
        object Label11: TLabel
          Left = 148
          Top = 85
          Width = 33
          Height = 16
          Caption = #3605#3635#3610#3621
          Transparent = True
        end
        object Label12: TLabel
          Left = 390
          Top = 85
          Width = 36
          Height = 16
          Caption = #3629#3635#3648#3616#3629
          Transparent = True
        end
        object Label13: TLabel
          Left = 632
          Top = 85
          Width = 40
          Height = 16
          Caption = #3592#3633#3591#3627#3623#3633#3604
          Transparent = True
        end
        object TxtTitle: TEdit
          Left = 339
          Top = 22
          Width = 65
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 0
        end
        object TxtFirstname: TEdit
          Left = 410
          Top = 22
          Width = 250
          Height = 24
          ReadOnly = True
          TabOrder = 1
        end
        object TxtLastname: TEdit
          Left = 666
          Top = 22
          Width = 250
          Height = 24
          ReadOnly = True
          TabOrder = 2
        end
        object TxtSex: TEdit
          Left = 72
          Top = 52
          Width = 65
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 3
        end
        object TxtBirthdate: TEdit
          Left = 192
          Top = 52
          Width = 192
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 4
        end
        object TxtNation: TEdit
          Left = 446
          Top = 52
          Width = 141
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 5
        end
        object TxtMoo: TEdit
          Left = 72
          Top = 82
          Width = 65
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 6
        end
        object TxtAmphur: TEdit
          Left = 446
          Top = 82
          Width = 180
          Height = 24
          ReadOnly = True
          TabOrder = 7
        end
        object TxtProvince: TEdit
          Left = 678
          Top = 82
          Width = 238
          Height = 24
          ReadOnly = True
          TabOrder = 8
        end
        object TxtTumbon: TEdit
          Left = 192
          Top = 82
          Width = 192
          Height = 24
          ReadOnly = True
          TabOrder = 9
        end
        object TxtCID: TEdit
          Left = 72
          Top = 22
          Width = 163
          Height = 24
          ReadOnly = True
          TabOrder = 10
        end
      end
      object GroupBox2: TsGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 208
        Width = 920
        Height = 355
        Align = alClient
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentColor = False
        ParentFont = False
        TabOrder = 3
        object Label14: TLabel
          Left = 76
          Top = 63
          Width = 132
          Height = 16
          Caption = #3619#3627#3633#3626#3610#3633#3605#3619#3611#3619#3632#3585#3633#3609#3626#3640#3586#3616#3634#3614
          Transparent = True
        end
        object Label15: TLabel
          Left = 76
          Top = 30
          Width = 77
          Height = 16
          Caption = #3623#3633#3609#3648#3619#3636#3656#3617#3651#3594#3657#3626#3636#3607#3608#3636
          Transparent = True
        end
        object Label16: TLabel
          Left = 76
          Top = 123
          Width = 144
          Height = 16
          Caption = #3626#3636#3607#3608#3636#3627#3621#3633#3585#3651#3609#3585#3634#3619#3619#3633#3610#3610#3619#3636#3585#3634#3619
          Transparent = True
        end
        object Label18: TLabel
          Left = 76
          Top = 153
          Width = 95
          Height = 16
          Caption = #3611#3619#3632#3648#3616#3607#3626#3636#3607#3608#3636#3618#3656#3629#3618
          Transparent = True
        end
        object Label17: TLabel
          Left = 76
          Top = 183
          Width = 130
          Height = 16
          Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3607#3637#3656#3619#3633#3610#3626#3656#3591#3605#3656#3629
          Transparent = True
        end
        object Label19: TLabel
          Left = 76
          Top = 213
          Width = 117
          Height = 16
          Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3600#3617#3616#3641#3617#3636
          Transparent = True
        end
        object Label21: TLabel
          Left = 367
          Top = 30
          Width = 68
          Height = 16
          Caption = #3623#3633#3609#3627#3617#3604#3626#3636#3607#3608#3636
          Transparent = True
        end
        object Label4: TLabel
          Left = 76
          Top = 93
          Width = 110
          Height = 16
          Caption = #3592#3633#3591#3627#3623#3633#3604#3607#3637#3656#3621#3591#3607#3632#3648#3610#3637#3618#3609
          Transparent = True
        end
        object Label6: TLabel
          Left = 367
          Top = 63
          Width = 220
          Height = 16
          Caption = #3619#3627#3633#3626#3648#3588#3619#3639#3629#3586#3656#3634#3618#3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3607#3637#3656#3621#3591#3607#3632#3648#3610#3637#3618#3609
          Transparent = True
        end
        object Label23: TLabel
          Left = 76
          Top = 243
          Width = 110
          Height = 16
          Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
          Transparent = True
        end
        object Label24: TLabel
          Left = 182
          Top = 273
          Width = 38
          Height = 16
          Caption = 'model'
          Transparent = True
        end
        object Label25: TLabel
          Left = 276
          Top = 273
          Width = 221
          Height = 16
          Caption = #3592#3635#3609#3623#3609#3588#3619#3633#3657#3591#3607#3637#3656#3648#3611#3621#3637#3656#3618#3609#3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
          Transparent = True
        end
        object Image1: TImage
          Left = 767
          Top = 27
          Width = 149
          Height = 177
          Center = True
          Stretch = True
        end
        object Image2: TImage
          Left = 4
          Top = 30
          Width = 149
          Height = 177
          Center = True
          Stretch = True
          Visible = False
        end
        object TxtCardid: TEdit
          Left = 226
          Top = 60
          Width = 135
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 0
        end
        object Txtstartdate: TEdit
          Left = 159
          Top = 27
          Width = 181
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 1
        end
        object Txtmaininsclcode: TEdit
          Left = 226
          Top = 120
          Width = 114
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 2
        end
        object Txtmaininsclname: TEdit
          Left = 346
          Top = 120
          Width = 415
          Height = 24
          ReadOnly = True
          TabOrder = 3
        end
        object Txtsubinscl: TEdit
          Left = 226
          Top = 150
          Width = 114
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 4
        end
        object Txtsubinsclname: TEdit
          Left = 346
          Top = 150
          Width = 415
          Height = 24
          ReadOnly = True
          TabOrder = 5
        end
        object TxtHMain: TEdit
          Left = 226
          Top = 180
          Width = 114
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 6
        end
        object TxtHName: TEdit
          Left = 346
          Top = 180
          Width = 415
          Height = 24
          ReadOnly = True
          TabOrder = 7
        end
        object TxtHSub: TEdit
          Left = 226
          Top = 210
          Width = 114
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 8
        end
        object TxtHSubname: TEdit
          Left = 346
          Top = 210
          Width = 415
          Height = 24
          ReadOnly = True
          TabOrder = 9
        end
        object TxtExpdate: TEdit
          Left = 441
          Top = 27
          Width = 180
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 10
        end
        object TxtPurchaseprovince: TEdit
          Left = 226
          Top = 90
          Width = 114
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 11
        end
        object TxtPurchaseprovince_name: TEdit
          Left = 346
          Top = 90
          Width = 415
          Height = 24
          ReadOnly = True
          TabOrder = 12
        end
        object TxtMastercup_id: TEdit
          Left = 593
          Top = 60
          Width = 168
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 13
        end
        object TxtHmain_op: TEdit
          Left = 226
          Top = 240
          Width = 114
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 14
        end
        object TxtHmain_op_name: TEdit
          Left = 346
          Top = 240
          Width = 415
          Height = 24
          ReadOnly = True
          TabOrder = 15
        end
        object TxtPaid_model: TEdit
          Left = 226
          Top = 270
          Width = 33
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 16
        end
        object TxtCount_select: TEdit
          Left = 503
          Top = 270
          Width = 33
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 17
        end
        object ImageProgressBar: TProgressBar
          Left = 767
          Top = 217
          Width = 149
          Height = 17
          TabOrder = 18
        end
        object sCheckBox1: TsCheckBox
          Left = 798
          Top = 240
          Width = 84
          Height = 20
          Caption = #3604#3638#3591#3619#3641#3611#3616#3634#3614
          Checked = True
          State = cbChecked
          TabOrder = 19
        end
        object ReaderListBox: TListBox
          Left = 5
          Top = 299
          Width = 242
          Height = 46
          TabOrder = 20
          OnClick = ReaderListBoxClick
          OnDrawItem = ReaderListBoxDrawItem
        end
        object LogMemo: TMemo
          Left = 267
          Top = 299
          Width = 649
          Height = 46
          ScrollBars = ssVertical
          TabOrder = 21
        end
        object ReadButton: TButton
          Left = 572
          Top = 311
          Width = 149
          Height = 25
          Caption = #3629#3656#3634#3609#3610#3633#3605#3619' Smart card'
          TabOrder = 22
          Visible = False
          OnClick = ReadButtonClick
        end
        object DisconnectButton: TButton
          Left = 728
          Top = 311
          Width = 84
          Height = 25
          Caption = 'Disconnect'
          TabOrder = 23
          Visible = False
          OnClick = DisconnectButtonClick
        end
        object ConnectSharedButton: TButton
          Left = 818
          Top = 310
          Width = 112
          Height = 25
          Caption = 'ConnectShared'
          TabOrder = 24
          Visible = False
          OnClick = ConnectSharedButtonClick
        end
        object TxtSTATUS: TEdit
          Left = 5
          Top = 269
          Width = 28
          Height = 24
          Alignment = taCenter
          ReadOnly = True
          TabOrder = 25
          Visible = False
        end
      end
    end
  end
  object HTTPRIO1: THTTPRIO
    WSDLLocation = ' http://ucws.nhso.go.th:80/ucwstokenp1/UCWSTokenP1?wsdl'
    Service = 'UCWSTokenP1'
    Port = 'UCWSTokenP1Port'
    HTTPWebNode.UseUTF8InHeader = True
    HTTPWebNode.InvokeOptions = [soIgnoreInvalidCerts, soAutoCheckAccessPointViaUDDI]
    HTTPWebNode.WebNodeOptions = []
    Converter.Options = [soSendMultiRefObj, soTryAllSchema, soRootRefNodesToBody, soCacheMimeResponse, soUTF8EncodeXML]
    Left = 839
    Top = 210
  end
  object frxReport1: TfrxReport
    Version = '4.15.6'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42957.583928229200000000
    ReportOptions.LastChange = 43291.306691516210000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 766
    Top = 210
    Datasets = <>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = THAI_CHARSET
      Font.Color = clBlack
      Font.Height = -21
      Font.Name = 'TH SarabunPSK'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 145.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'Page1OnBeforePrint'
      object PageHeader1: TfrxPageHeader
        Height = 82.425170000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Child = frxReport1.Child1
        object Line1: TfrxLineView
          Left = 3.779530000000000000
          Top = 79.590600000000000000
          Width = 710.551640000000000000
          ShowHint = False
          Diagonal = True
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 532.913730000000000000
        Width = 718.110700000000000000
        object Memo26: TfrxMemoView
          Align = baRight
          Left = 623.622450000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          AutoWidth = True
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'TH SarabunPSK'
          Font.Style = []
          Memo.UTF8W = (
            '[ws_date_request] | [wsid] | [wsid_batch] | [ws_status]')
          ParentFont = False
        end
      end
      object Child1: TfrxChild
        Height = 83.149642910000000000
        Top = 124.724490000000000000
        Width = 718.110700000000000000
        Child = frxReport1.Child2
        Stretched = True
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Width = 204.094620000000000000
          Height = 26.456692913385800000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8W = (
            #3586#3657#3629#3617#3641#3621#3611#3619#3632#3594#3634#3585#3619' ('#3626#3611#3626#3594'.)')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 11.338590000000000000
          Top = 30.236240000000000000
          Width = 204.094620000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3648#3621#3586#3611#3619#3632#3592#3635#3605#3633#3623#3611#3619#3632#3594#3634#3594#3609' 13 '#3627#3621#3633#3585)
        end
        object frxMemoView1: TfrxMemoView
          Left = 219.212740000000000000
          Top = 30.236240000000000000
          Width = 204.094620000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[cid]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 11.338590000000000000
          Top = 56.692950000000000000
          Width = 411.968770000000000000
          Height = 26.456692910000000000
          ShowHint = False
          AllowHTMLTags = True
          Memo.UTF8W = (
            #3594#3639#3656#3629' <b>[fname]</b>  '#3609#3634#3617#3626#3585#3640#3621' <b>[lname]</b>')
        end
        object Memo5: TfrxMemoView
          Left = 453.543600000000000000
          Top = 56.692950000000000000
          Width = 211.653680000000000000
          Height = 26.456692910000000000
          ShowHint = False
          AllowHTMLTags = True
          Memo.UTF8W = (
            #3648#3614#3624' <b>[sex]</b>')
        end
        object Memo6: TfrxMemoView
          Left = 453.543600000000000000
          Top = 30.236240000000000000
          Width = 211.653680000000000000
          Height = 26.456692910000000000
          ShowHint = False
          AllowHTMLTags = True
          Memo.UTF8W = (
            #3648#3585#3636#3604' <b>[birthdate]</b>')
        end
      end
      object Child2: TfrxChild
        Height = 241.889902910000000000
        Top = 230.551330000000000000
        Width = 718.110700000000000000
        Stretched = True
        object Memo7: TfrxMemoView
          Left = 11.338590000000000000
          Width = 204.094620000000000000
          Height = 26.456692913385800000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8W = (
            #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 11.338590000000000000
          Top = 26.456710000000000000
          Width = 83.149660000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3623#3633#3609#3607#3637#3656#3629#3629#3585#3610#3633#3605#3619)
        end
        object Memo13: TfrxMemoView
          Left = 98.267780000000000000
          Top = 26.456710000000000000
          Width = 241.889920000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[startdate]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 404.409710000000000000
          Top = 26.456710000000000000
          Width = 94.488250000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3623#3633#3609#3610#3633#3605#3619#3627#3617#3604#3629#3634#3618#3640)
        end
        object Memo15: TfrxMemoView
          Left = 498.897960000000000000
          Top = 26.456710000000000000
          Width = 211.653680000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[expdate]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 11.338590000000000000
          Top = 79.370130000000000000
          Width = 158.740260000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3626#3636#3607#3608#3636#3627#3621#3633#3585#3651#3609#3585#3634#3619#3619#3633#3610#3610#3619#3636#3585#3634#3619)
        end
        object Memo17: TfrxMemoView
          Left = 170.078850000000000000
          Top = 79.370130000000000000
          Width = 430.866420000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[maininscl_name]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 11.338590000000000000
          Top = 132.283550000000000000
          Width = 158.740260000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3607#3637#3656#3619#3633#3610#3626#3656#3591#3605#3656#3629)
        end
        object Memo9: TfrxMemoView
          Left = 230.551330000000000000
          Top = 132.283550000000000000
          Width = 370.393940000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[hmain_name] ')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 11.338590000000000000
          Top = 105.826840000000000000
          Width = 158.740260000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3611#3619#3632#3648#3616#3607#3626#3636#3607#3608#3636#3618#3656#3629#3618)
        end
        object Memo19: TfrxMemoView
          Left = 170.078850000000000000
          Top = 105.826840000000000000
          Width = 430.866420000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[subinscl_name]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 11.338590000000000000
          Top = 158.740260000000000000
          Width = 158.740260000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3600#3617#3616#3641#3617#3636)
        end
        object Memo21: TfrxMemoView
          Left = 230.551330000000000000
          Top = 158.740260000000000000
          Width = 370.393940000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[hsub_name] ')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 11.338590000000000000
          Top = 52.913420000000000000
          Width = 120.944960000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3592#3633#3591#3627#3623#3633#3604#3607#3637#3656#3621#3591#3607#3632#3648#3610#3637#3618#3609)
        end
        object Memo11: TfrxMemoView
          Left = 132.283550000000000000
          Top = 52.913420000000000000
          Width = 260.787570000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[purchaseprovince_name]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 404.409710000000000000
          Top = 52.913420000000000000
          Width = 143.622140000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3619#3627#3633#3626#3610#3633#3605#3619#3611#3619#3632#3585#3633#3609#3626#3640#3586#3616#3634#3614)
        end
        object Memo23: TfrxMemoView
          Left = 548.031850000000000000
          Top = 52.913420000000000000
          Width = 162.519790000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[cardid]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 11.338590000000000000
          Top = 185.196970000000000000
          Width = 158.740260000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635)
        end
        object Memo25: TfrxMemoView
          Left = 230.551330000000000000
          Top = 185.196970000000000000
          Width = 370.393940000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[hmain_op_name] ')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 170.078850000000000000
          Top = 132.283550000000000000
          Width = 56.692950000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[hmain]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 170.078850000000000000
          Top = 158.740260000000000000
          Width = 56.692950000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[hsub]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 170.078850000000000000
          Top = 185.196970000000000000
          Width = 56.692950000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[hmain_op]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 170.078850000000000000
          Top = 211.653680000000000000
          Width = 52.913420000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            'model')
        end
        object Memo31: TfrxMemoView
          Left = 222.992270000000000000
          Top = 211.653680000000000000
          Width = 56.692950000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[paid_model]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 291.023810000000000000
          Top = 211.653680000000000000
          Width = 230.551330000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Memo.UTF8W = (
            #3592#3635#3609#3623#3609#3588#3619#3633#3657#3591#3607#3637#3656#3648#3611#3621#3637#3656#3618#3609#3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635)
        end
        object Memo33: TfrxMemoView
          Left = 521.575140000000000000
          Top = 211.653680000000000000
          Width = 56.692950000000000000
          Height = 26.456692910000000000
          ShowHint = False
          Font.Charset = THAI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'TH SarabunPSK'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[count_select]')
          ParentFont = False
        end
        object repPic: TfrxPictureView
          Left = 612.283860000000000000
          Top = 90.708720000000000000
          Width = 98.267780000000000000
          Height = 120.944960000000000000
          ShowHint = False
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
      end
    end
  end
  object sSkinManager1: TsSkinManager
    ButtonsOptions.OldGlyphsMode = True
    Active = False
    InternalSkins = <>
    SkinDirectory = 'C:\Software\Delphi 2010\AlphaControls v13.16 Stable\Skins\Skins'
    SkinName = 'Ubuntu'
    SkinInfo = 'N/A'
    ThirdParty.ThirdEdits = ' '
    ThirdParty.ThirdButtons = 'TButton'
    ThirdParty.ThirdBitBtns = ' '
    ThirdParty.ThirdCheckBoxes = ' '
    ThirdParty.ThirdGroupBoxes = ' '
    ThirdParty.ThirdListViews = ' '
    ThirdParty.ThirdPanels = ' '
    ThirdParty.ThirdGrids = ' '
    ThirdParty.ThirdTreeViews = ' '
    ThirdParty.ThirdComboBoxes = ' '
    ThirdParty.ThirdWWEdits = ' '
    ThirdParty.ThirdVirtualTrees = ' '
    ThirdParty.ThirdGridEh = ' '
    ThirdParty.ThirdPageControl = ' '
    ThirdParty.ThirdTabControl = ' '
    ThirdParty.ThirdToolBar = ' '
    ThirdParty.ThirdStatusBar = ' '
    ThirdParty.ThirdSpeedButton = ' '
    ThirdParty.ThirdScrollControl = ' '
    ThirdParty.ThirdUpDown = ' '
    ThirdParty.ThirdScrollBar = ' '
    ThirdParty.ThirdStaticText = ' '
    ThirdParty.ThirdNativePaint = ' '
    Left = 464
    Top = 336
  end
  object sSkinProvider1: TsSkinProvider
    AddedTitle.Font.Charset = DEFAULT_CHARSET
    AddedTitle.Font.Color = clNone
    AddedTitle.Font.Height = -11
    AddedTitle.Font.Name = 'Tahoma'
    AddedTitle.Font.Style = []
    SkinData.SkinSection = 'FORM'
    TitleButtons = <>
    Left = 464
    Top = 384
  end
  object CDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 528
    Top = 336
  end
  object ppReport1: TppReport
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    LanguageID = 'Default'
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    Left = 512
    Top = 72
    Version = '15.03'
    mmColumnWidth = 0
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 166952
      mmPrintPosition = 0
      object ppShape2: TppShape
        UserName = 'Shape2'
        mmHeight = 34131
        mmLeft = 4498
        mmTop = 28311
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppShape1: TppShape
        UserName = 'Shape1'
        mmHeight = 83079
        mmLeft = 4498
        mmTop = 68792
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel1: TppLabel
        UserName = 'Label1'
        Caption = #3648#3621#3586#3611#3619#3632#3592#3635#3605#3633#3623#3611#3619#3632#3594#3634#3594#3609' 13 '#3627#3621#3633#3585':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 65089
        mmTop = 31751
        mmWidth = 55298
        BandType = 0
        LayerName = Foreground
      end
      object ppIDno: TppLabel
        UserName = 'IDno'
        Caption = 'IDno'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 121445
        mmTop = 31751
        mmWidth = 9261
        BandType = 0
        LayerName = Foreground
      end
      object ppName: TppLabel
        UserName = 'Name'
        Caption = #3594#3639#3656#3629' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 7144
        mmTop = 41276
        mmWidth = 6615
        BandType = 0
        LayerName = Foreground
      end
      object ppSex: TppLabel
        UserName = 'Name1'
        Caption = #3648#3614#3624' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 83872
        mmTop = 41276
        mmWidth = 8202
        BandType = 0
        LayerName = Foreground
      end
      object ppBirth: TppLabel
        UserName = 'Name2'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 7144
        mmTop = 48949
        mmWidth = 7673
        BandType = 0
        LayerName = Foreground
      end
      object ppSts: TppLabel
        UserName = 'Sts'
        Caption = #3626#3606#3634#3609#3632' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 83872
        mmTop = 48949
        mmWidth = 12965
        BandType = 0
        LayerName = Foreground
      end
      object ppPrtNow: TppLabel
        UserName = 'PrtNow'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 7144
        mmTop = 56886
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel2: TppLabel
        UserName = 'PrtNow1'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 9868950
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 4498
        mmTop = 63236
        mmWidth = 18521
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel12: TppLabel
        UserName = 'Label12'
        Caption = #3592#3635#3609#3623#3609#3588#3619#3633#3657#3591#3607#3637#3656#3648#3611#3621#3637#3656#3618#3609#3627#3609#3656#3629#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 15080
        mmTop = 138378
        mmWidth = 65088
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel13: TppLabel
        UserName = 'Label101'
        Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3619#3632#3592#3635
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 48683
        mmTop = 145258
        mmWidth = 31485
        BandType = 0
        LayerName = Foreground
      end
      object pp1: TppLabel
        UserName = 'Label3'
        Caption = #3594#3639#3656#3629' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 72232
        mmWidth = 5292
        BandType = 0
        LayerName = Foreground
      end
      object pp2: TppLabel
        UserName = 'Label2'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 79905
        mmWidth = 6350
        BandType = 0
        LayerName = Foreground
      end
      object pp3: TppLabel
        UserName = 'Label5'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 87314
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object pp4: TppLabel
        UserName = 'Label13'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 94193
        mmWidth = 14817
        BandType = 0
        LayerName = Foreground
      end
      object pp5: TppLabel
        UserName = 'Label14'
        Caption = #3594#3639#3656#3629' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 102659
        mmWidth = 5292
        BandType = 0
        LayerName = Foreground
      end
      object pp6: TppLabel
        UserName = 'Label15'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 110332
        mmWidth = 6350
        BandType = 0
        LayerName = Foreground
      end
      object pp7: TppLabel
        UserName = 'Label16'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 117741
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object pp8: TppLabel
        UserName = 'Label102'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 124620
        mmWidth = 14817
        BandType = 0
        LayerName = Foreground
      end
      object pp9: TppLabel
        UserName = 'Label17'
        Caption = #3648#3585#3636#3604' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 131499
        mmWidth = 6350
        BandType = 0
        LayerName = Foreground
      end
      object pp10: TppLabel
        UserName = 'Label18'
        Caption = #3586#3657#3629#3617#3641#3621' '#3603'. '#3623#3633#3609#3607#3637#3656' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4234
        mmLeft = 84931
        mmTop = 138907
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object pp11: TppLabel
        UserName = 'Label19'
        Caption = #3586#3657#3629#3617#3641#3621#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 145787
        mmWidth = 14817
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel14: TppLabel
        UserName = 'Label20'
        Caption = #3586#3657#3629#3617#3641#3621#3611#3619#3632#3594#3634#3585#3619' ( '#3626#3611#3626#3594'. )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 9868950
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        Transparent = True
        mmHeight = 5027
        mmLeft = 4498
        mmTop = 22226
        mmWidth = 44979
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel3: TppLabel
        UserName = 'Name3'
        Caption = #3592#3657#3591#3627#3623#3633#3604#3607#3637#3656#3621#3591#3607#3632#3648#3610#3637#3618#3609#3619#3633#3585#3625#3634
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 37306
        mmTop = 71703
        mmWidth = 42862
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Caption = #3626#3636#3607#3608#3636#3585#3634#3619#3619#3633#3585#3625#3634#3614#3618#3634#3610#3634#3621
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 41539
        mmTop = 79376
        mmWidth = 38629
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel5: TppLabel
        UserName = 'PrtNow2'
        Caption = #3626#3636#3607#3608#3636#3607#3637#3656#3651#3594#3657#3648#3610#3636#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5028
        mmLeft = 58472
        mmTop = 86784
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel6: TppLabel
        UserName = 'Label6'
        Caption = #3619#3627#3633#3626#3610#3633#3605#3619#3611#3619#3632#3585#3633#3609#3626#3640#3586#3616#3634#3614
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 41539
        mmTop = 93664
        mmWidth = 38629
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3651#3594#3657#3626#3636#3607#3608#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 54239
        mmTop = 102130
        mmWidth = 25929
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        Caption = #3623#3633#3609#3627#3617#3604#3626#3636#3607#3608#3636#3618#3656#3629#3618
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 52122
        mmTop = 109803
        mmWidth = 28046
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3611#3600#3617#3616#3641#3617#3636
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 46566
        mmTop = 117212
        mmWidth = 33602
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        Caption = #3627#3609#3656#3623#3618#3610#3619#3636#3585#3634#3619#3607#3637#3656#3619#3633#3610#3585#3634#3619#3626#3656#3591#3605#3656#3629
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 35718
        mmTop = 124091
        mmWidth = 44450
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        Anchors = [atLeft, atRight]
        AutoSize = False
        Caption = 'model'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Tahoma'
        Font.Size = 12
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5027
        mmLeft = 64822
        mmTop = 130969
        mmWidth = 15346
        BandType = 0
        LayerName = Foreground
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 40481
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine2: TppLine
        UserName = 'Line2'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 47361
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine3: TppLine
        UserName = 'Line3'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 55562
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine4: TppLine
        UserName = 'Line4'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 78317
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine5: TppLine
        UserName = 'Line5'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 85459
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine6: TppLine
        UserName = 'Line6'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 92868
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine7: TppLine
        UserName = 'Line7'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 100807
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine8: TppLine
        UserName = 'Line8'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 108480
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine9: TppLine
        UserName = 'Line9'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 116153
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine10: TppLine
        UserName = 'Line10'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 123030
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine11: TppLine
        UserName = 'Line101'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 130174
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine12: TppLine
        UserName = 'Line12'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 137055
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine13: TppLine
        UserName = 'Line13'
        Weight = 0.750000000000000000
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 144462
        mmWidth = 188384
        BandType = 0
        LayerName = Foreground
      end
      object ppLine14: TppLine
        UserName = 'Line11'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 21960
        mmLeft = 82551
        mmTop = 40482
        mmWidth = 9790
        BandType = 0
        LayerName = Foreground
      end
      object ppLine15: TppLine
        UserName = 'Line15'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 83079
        mmLeft = 82551
        mmTop = 68792
        mmWidth = 1852
        BandType = 0
        LayerName = Foreground
      end
      object ppImage1: TppImage
        UserName = 'Image1'
        AlignHorizontal = ahCenter
        AlignVertical = avCenter
        MaintainAspectRatio = False
        mmHeight = 20373
        mmLeft = 132292
        mmTop = 3704
        mmWidth = 60590
        BandType = 0
        LayerName = Foreground
      end
    end
    object ppDetailBand1: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppFooterBand1: TppFooterBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 3000
    OnTimer = Timer1Timer
    Left = 424
    Top = 168
  end
  object Timer2: TTimer
    Enabled = False
    Interval = 3000
    OnTimer = Timer2Timer
    Left = 424
    Top = 224
  end
  object UniQ1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SKC
    Left = 208
    Top = 80
  end
  object SKC: TSocketConnection
    ServerName = 'AppFinOPDHybitLoadBalanceBDEServIII7.Data'
    Host = '192.168.200.8'
    Port = 5555
    Left = 176
    Top = 16
  end
end
