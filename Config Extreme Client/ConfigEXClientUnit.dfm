object FrmConfigEXClient: TFrmConfigEXClient
  Left = 418
  Top = 196
  Caption = 'Config Load Banlance Client'
  ClientHeight = 464
  ClientWidth = 705
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pc_config: TcxPageControl
    Left = 0
    Top = 0
    Width = 705
    Height = 426
    ActivePage = tb_tab1
    Align = alClient
    TabOrder = 0
    ClientRectBottom = 426
    ClientRectRight = 705
    ClientRectTop = 24
    object tb_tab1: TcxTabSheet
      Caption = ' C l i e n t '
      ImageIndex = 0
      object Label1: TLabel
        Left = 54
        Top = 12
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'List Client :'
      end
      object Label2: TLabel
        Left = 47
        Top = 42
        Width = 58
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 1 :'
      end
      object Label3: TLabel
        Left = 72
        Top = 66
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 1 :'
      end
      object Label4: TLabel
        Left = 399
        Top = 411
        Width = 52
        Height = 13
        Alignment = taRightJustify
        Caption = 'Database :'
        Visible = False
      end
      object Label5: TLabel
        Left = 456
        Top = 435
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'User Name :'
        Visible = False
      end
      object Label6: TLabel
        Left = 463
        Top = 458
        Width = 52
        Height = 13
        Alignment = taRightJustify
        Caption = 'Password :'
        Visible = False
      end
      object Label7: TLabel
        Left = 23
        Top = 255
        Width = 81
        Height = 13
        Alignment = taRightJustify
        Caption = 'Default Hospital :'
      end
      object Label8: TLabel
        Left = 37
        Top = 232
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Label Depart :'
      end
      object Label9: TLabel
        Left = 49
        Top = 277
        Width = 55
        Height = 13
        Alignment = taRightJustify
        Caption = 'Lable user :'
      end
      object Label10: TLabel
        Left = 23
        Top = 300
        Width = 81
        Height = 13
        Alignment = taRightJustify
        Caption = 'Lable Password :'
      end
      object Label11: TLabel
        Left = 69
        Top = 323
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Image :'
      end
      object Label12: TLabel
        Left = 265
        Top = 53
        Width = 68
        Height = 13
        Alignment = taRightJustify
        Caption = 'Broker Name :'
      end
      object Label13: TLabel
        Left = 42
        Top = 369
        Width = 62
        Height = 13
        Alignment = taRightJustify
        Caption = 'Report path :'
      end
      object Label14: TLabel
        Left = 34
        Top = 346
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = 'Timer Interval :'
      end
      object Label15: TLabel
        Left = 243
        Top = 15
        Width = 20
        Height = 86
        Caption = '}'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -64
        Font.Name = 'Angsana New'
        Font.Style = []
        ParentFont = False
      end
      object Label26: TLabel
        Left = 333
        Top = 231
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Nurse code :'
      end
      object Label27: TLabel
        Left = 322
        Top = 255
        Width = 71
        Height = 13
        Alignment = taRightJustify
        Caption = 'Hospital code :'
      end
      object Label29: TLabel
        Left = 46
        Top = 89
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 2 :'
      end
      object Label30: TLabel
        Left = 71
        Top = 112
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 2 :'
      end
      object Label31: TLabel
        Left = 254
        Top = 89
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 3 :'
      end
      object Label32: TLabel
        Left = 279
        Top = 112
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 3 :'
      end
      object Label33: TLabel
        Left = 464
        Top = 89
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 4 :'
      end
      object Label34: TLabel
        Left = 489
        Top = 112
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 4 :'
      end
      object Label35: TLabel
        Left = 46
        Top = 135
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 5 :'
      end
      object Label36: TLabel
        Left = 71
        Top = 158
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 5 :'
      end
      object Label37: TLabel
        Left = 254
        Top = 135
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 6 :'
      end
      object Label38: TLabel
        Left = 279
        Top = 158
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 6 :'
      end
      object Label39: TLabel
        Left = 464
        Top = 135
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 7 :'
      end
      object Label40: TLabel
        Left = 489
        Top = 158
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 7 :'
      end
      object Label41: TLabel
        Left = 46
        Top = 180
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 8 :'
      end
      object Label42: TLabel
        Left = 71
        Top = 203
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 8 :'
      end
      object Label43: TLabel
        Left = 254
        Top = 180
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 9 :'
      end
      object Label44: TLabel
        Left = 279
        Top = 203
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 9 :'
      end
      object Label45: TLabel
        Left = 459
        Top = 180
        Width = 64
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server 10 :'
      end
      object Label46: TLabel
        Left = 484
        Top = 203
        Width = 39
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port 10 :'
      end
      object cb_client: TcxComboBox
        Left = 108
        Top = 9
        Properties.OnChange = cb_clientPropertiesChange
        Style.Color = 12177407
        TabOrder = 0
        Width = 131
      end
      object e_ip_server1: TcxTextEdit
        Left = 108
        Top = 39
        Style.Color = 15263999
        TabOrder = 1
        Width = 131
      end
      object e_port1: TcxTextEdit
        Left = 108
        Top = 62
        Style.Color = 15263999
        TabOrder = 2
        Width = 131
      end
      object e_database: TcxTextEdit
        Left = 453
        Top = 408
        Style.Color = 14606014
        TabOrder = 4
        Visible = False
        Width = 131
      end
      object e_user: TcxTextEdit
        Left = 518
        Top = 432
        Style.Color = 16761343
        TabOrder = 5
        Visible = False
        Width = 127
      end
      object e_password: TcxTextEdit
        Left = 518
        Top = 455
        Style.Color = 16761343
        TabOrder = 6
        Visible = False
        Width = 127
      end
      object e_lable_depart: TcxTextEdit
        Left = 108
        Top = 229
        Style.Color = 16761343
        TabOrder = 7
        Width = 192
      end
      object e_defhospital: TcxTextEdit
        Left = 108
        Top = 252
        Style.Color = 16761343
        TabOrder = 8
        Width = 192
      end
      object e_lable_user: TcxTextEdit
        Left = 108
        Top = 275
        Style.Color = 16761343
        TabOrder = 9
        Width = 192
      end
      object e_lable_password: TcxTextEdit
        Left = 108
        Top = 298
        Style.Color = 16761343
        TabOrder = 10
        Width = 192
      end
      object e_image: TcxTextEdit
        Left = 108
        Top = 321
        Style.Color = 16761343
        TabOrder = 11
        Width = 192
      end
      object e_REPORTS_PATH: TcxTextEdit
        Left = 108
        Top = 367
        Style.Color = 16761343
        TabOrder = 13
        Width = 192
      end
      object e_TimerInterval: TcxTextEdit
        Left = 108
        Top = 344
        Style.Color = 16761343
        TabOrder = 12
        Width = 192
      end
      object cb_broker: TcxComboBox
        Left = 337
        Top = 50
        Style.Color = 16763594
        StyleFocused.Color = clWindow
        TabOrder = 3
        Width = 186
      end
      object b_loading: TcxButton
        Left = 525
        Top = 51
        Width = 59
        Height = 19
        Caption = 'Load'
        TabOrder = 14
        OnClick = b_loadingClick
      end
      object e_nurse_cd: TcxTextEdit
        Left = 398
        Top = 228
        Style.Color = 16761343
        TabOrder = 15
        Width = 79
      end
      object e_hos_cd: TcxTextEdit
        Left = 398
        Top = 252
        Style.Color = 16761343
        TabOrder = 16
        Width = 79
      end
      object ce_nurse: TcxCurrencyEdit
        Left = 481
        Top = 228
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = 16761343
        TabOrder = 17
        Width = 47
      end
      object ce_hos: TcxCurrencyEdit
        Left = 481
        Top = 252
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = 16761343
        TabOrder = 18
        Width = 47
      end
      object e_ip_server2: TcxTextEdit
        Left = 108
        Top = 86
        Style.Color = 15263999
        TabOrder = 19
        Width = 131
      end
      object e_port2: TcxTextEdit
        Left = 108
        Top = 109
        Style.Color = 15263999
        TabOrder = 20
        Width = 131
      end
      object e_ip_server3: TcxTextEdit
        Left = 316
        Top = 86
        Style.Color = 15263999
        TabOrder = 21
        Width = 131
      end
      object e_port3: TcxTextEdit
        Left = 316
        Top = 109
        Style.Color = 15263999
        TabOrder = 22
        Width = 131
      end
      object e_ip_server4: TcxTextEdit
        Left = 526
        Top = 86
        Style.Color = 15263999
        TabOrder = 23
        Width = 131
      end
      object e_port4: TcxTextEdit
        Left = 526
        Top = 109
        Style.Color = 15263999
        TabOrder = 24
        Width = 131
      end
      object cbENABLE_LOADBALANCE: TcxCheckBox
        Left = 245
        Top = 9
        Caption = 'ENABLE LOADBALANCE'
        TabOrder = 25
        Transparent = True
        Width = 162
      end
      object e_ip_server5: TcxTextEdit
        Left = 108
        Top = 132
        Style.Color = 15263999
        TabOrder = 26
        Width = 131
      end
      object e_port5: TcxTextEdit
        Left = 108
        Top = 155
        Style.Color = 15263999
        TabOrder = 27
        Width = 131
      end
      object e_ip_server6: TcxTextEdit
        Left = 316
        Top = 132
        Style.Color = 15263999
        TabOrder = 28
        Width = 131
      end
      object e_port6: TcxTextEdit
        Left = 316
        Top = 155
        Style.Color = 15263999
        TabOrder = 29
        Width = 131
      end
      object e_ip_server7: TcxTextEdit
        Left = 526
        Top = 132
        Style.Color = 15263999
        TabOrder = 30
        Width = 131
      end
      object e_port7: TcxTextEdit
        Left = 526
        Top = 155
        Style.Color = 15263999
        TabOrder = 31
        Width = 131
      end
      object e_ip_server8: TcxTextEdit
        Left = 108
        Top = 177
        Style.Color = 15263999
        TabOrder = 32
        Width = 131
      end
      object e_port8: TcxTextEdit
        Left = 108
        Top = 200
        Style.Color = 15263999
        TabOrder = 33
        Width = 131
      end
      object e_ip_server9: TcxTextEdit
        Left = 316
        Top = 177
        Style.Color = 15263999
        TabOrder = 34
        Width = 131
      end
      object e_port9: TcxTextEdit
        Left = 316
        Top = 200
        Style.Color = 15263999
        TabOrder = 35
        Width = 131
      end
      object e_ip_server10: TcxTextEdit
        Left = 526
        Top = 177
        Style.Color = 15263999
        TabOrder = 36
        Width = 131
      end
      object e_port10: TcxTextEdit
        Left = 526
        Top = 200
        Style.Color = 15263999
        TabOrder = 37
        Width = 131
      end
      object cbKShop: TcxCheckBox
        Left = 415
        Top = 8
        Caption = 'K-Shop'
        Style.TextColor = clRed
        TabOrder = 38
        Transparent = True
        Width = 75
      end
      object cbDefaultFinance: TcxCheckBox
        Left = 488
        Top = 8
        Caption = 'Default '#3588#3656#3634#3610#3619#3636#3585#3634#3619#3607#3634#3591#3585#3634#3619#3649#3614#3607#3618#3660
        Style.TextColor = clRed
        TabOrder = 39
        Transparent = True
        Width = 192
      end
    end
    object tb_tab2: TcxTabSheet
      Caption = ' P r i n t e r '
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label16: TLabel
        Left = 45
        Top = 18
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Requst Card :'
        Transparent = True
      end
      object Label17: TLabel
        Left = 38
        Top = 66
        Width = 72
        Height = 13
        Alignment = taRightJustify
        Caption = 'OPD Receive :'
        Transparent = True
      end
      object Label18: TLabel
        Left = 32
        Top = 89
        Width = 78
        Height = 13
        Alignment = taRightJustify
        Caption = 'OPD Expenses :'
        Transparent = True
      end
      object Label19: TLabel
        Left = 54
        Top = 111
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'OPD Extra :'
        Transparent = True
      end
      object Label20: TLabel
        Left = 60
        Top = 134
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'OPD Invt :'
        Transparent = True
      end
      object Label21: TLabel
        Left = 43
        Top = 158
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'IPD Receive :'
        Transparent = True
      end
      object Label22: TLabel
        Left = 37
        Top = 181
        Width = 73
        Height = 13
        Alignment = taRightJustify
        Caption = 'IPD Expenses :'
        Transparent = True
      end
      object Label23: TLabel
        Left = 59
        Top = 203
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'IPD Extra :'
        Transparent = True
      end
      object Label24: TLabel
        Left = 65
        Top = 226
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'IPD Invt :'
        Transparent = True
      end
      object Label25: TLabel
        Left = 22
        Top = 42
        Width = 88
        Height = 13
        Alignment = taRightJustify
        Caption = 'Regiteration Card :'
        Transparent = True
      end
      object e_PRT_REG: TcxTextEdit
        Left = 113
        Top = 15
        TabOrder = 0
        Width = 154
      end
      object e_PRT_OPD_FN_RECEIVE: TcxTextEdit
        Left = 113
        Top = 63
        TabOrder = 1
        Width = 154
      end
      object e_PRT_OPD_FN_EXPENSES: TcxTextEdit
        Left = 113
        Top = 86
        TabOrder = 2
        Width = 154
      end
      object e_PRT_OPD_FN_EXTRA: TcxTextEdit
        Left = 113
        Top = 109
        TabOrder = 3
        Width = 154
      end
      object e_PRT_OPD_FN_INVT: TcxTextEdit
        Left = 113
        Top = 132
        TabOrder = 4
        Width = 154
      end
      object e_PRT_IPD_FN_RECEIVE: TcxTextEdit
        Left = 113
        Top = 155
        TabOrder = 5
        Width = 154
      end
      object e_PRT_IPD_FN_EXPENSES: TcxTextEdit
        Left = 113
        Top = 178
        TabOrder = 6
        Width = 154
      end
      object e_PRT_IPD_FN_EXTRA: TcxTextEdit
        Left = 113
        Top = 202
        TabOrder = 7
        Width = 154
      end
      object e_PRT_IPD_FN_INVT: TcxTextEdit
        Left = 113
        Top = 224
        TabOrder = 8
        Width = 154
      end
      object e_prt_reg_card: TcxTextEdit
        Left = 113
        Top = 39
        TabOrder = 9
        Width = 154
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 426
    Width = 705
    Height = 38
    Align = alBottom
    TabOrder = 1
    object b_load: TcxButton
      Left = 7
      Top = 6
      Width = 75
      Height = 25
      Caption = 'L o a d'
      TabOrder = 0
      OnClick = b_loadClick
    end
    object b_save: TcxButton
      Left = 93
      Top = 6
      Width = 75
      Height = 25
      Caption = 'S a v e'
      TabOrder = 1
      OnClick = b_saveClick
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Config Files (*.ini)|*.ini'
    Left = 619
    Top = 62
  end
  object sc_server: TSocketConnection
    Left = 622
    Top = 126
  end
end
