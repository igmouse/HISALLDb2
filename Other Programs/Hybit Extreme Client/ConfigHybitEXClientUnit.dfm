object FrmConfigHybitEXClient: TFrmConfigHybitEXClient
  Left = 387
  Top = 236
  Width = 699
  Height = 439
  Caption = 'Config Hybit Extreme Client'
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
    Width = 691
    Height = 372
    ActivePage = tb_tab1
    Align = alClient
    TabOrder = 0
    ClientRectBottom = 372
    ClientRectRight = 691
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
        Left = 55
        Top = 35
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'IP Server :'
      end
      object Label3: TLabel
        Left = 80
        Top = 58
        Width = 25
        Height = 13
        Alignment = taRightJustify
        Caption = 'Port :'
      end
      object Label4: TLabel
        Left = 376
        Top = 287
        Width = 52
        Height = 13
        Alignment = taRightJustify
        Caption = 'Database :'
        Visible = False
      end
      object Label5: TLabel
        Left = 433
        Top = 310
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'User Name :'
        Visible = False
      end
      object Label6: TLabel
        Left = 440
        Top = 333
        Width = 52
        Height = 13
        Alignment = taRightJustify
        Caption = 'Password :'
        Visible = False
      end
      object Label7: TLabel
        Left = 23
        Top = 106
        Width = 81
        Height = 13
        Alignment = taRightJustify
        Caption = 'Default Hospital :'
      end
      object Label8: TLabel
        Left = 37
        Top = 83
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Label Depart :'
      end
      object Label9: TLabel
        Left = 49
        Top = 128
        Width = 55
        Height = 13
        Alignment = taRightJustify
        Caption = 'Lable user :'
      end
      object Label10: TLabel
        Left = 23
        Top = 151
        Width = 81
        Height = 13
        Alignment = taRightJustify
        Caption = 'Lable Password :'
      end
      object Label11: TLabel
        Left = 69
        Top = 174
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Image :'
      end
      object Label12: TLabel
        Left = 265
        Top = 46
        Width = 68
        Height = 13
        Alignment = taRightJustify
        Caption = 'Broker Name :'
      end
      object Label13: TLabel
        Left = 42
        Top = 289
        Width = 62
        Height = 13
        Alignment = taRightJustify
        Caption = 'Report path :'
        Visible = False
      end
      object Label14: TLabel
        Left = 34
        Top = 266
        Width = 70
        Height = 13
        Alignment = taRightJustify
        Caption = 'Timer Interval :'
        Visible = False
      end
      object Label15: TLabel
        Left = 243
        Top = 8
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
        Left = 347
        Top = 130
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Nurse code :'
        Visible = False
      end
      object Label27: TLabel
        Left = 336
        Top = 154
        Width = 71
        Height = 13
        Alignment = taRightJustify
        Caption = 'Hospital code :'
        Visible = False
      end
      object Label28: TLabel
        Left = 496
        Top = 110
        Width = 23
        Height = 13
        Caption = #3619#3634#3588#3634
        Visible = False
      end
      object cb_client: TcxComboBox
        Left = 108
        Top = 9
        Properties.OnChange = cb_clientPropertiesChange
        TabOrder = 0
        Width = 131
      end
      object e_ip_server: TcxTextEdit
        Left = 108
        Top = 32
        TabOrder = 1
        Width = 131
      end
      object e_port: TcxTextEdit
        Left = 108
        Top = 55
        TabOrder = 2
        Width = 131
      end
      object e_database: TcxTextEdit
        Left = 431
        Top = 284
        TabOrder = 4
        Visible = False
        Width = 131
      end
      object e_user: TcxTextEdit
        Left = 495
        Top = 307
        TabOrder = 5
        Visible = False
        Width = 127
      end
      object e_password: TcxTextEdit
        Left = 495
        Top = 330
        TabOrder = 6
        Visible = False
        Width = 127
      end
      object e_lable_depart: TcxTextEdit
        Left = 108
        Top = 80
        TabOrder = 7
        Width = 192
      end
      object e_defhospital: TcxTextEdit
        Left = 108
        Top = 103
        TabOrder = 8
        Width = 192
      end
      object e_lable_user: TcxTextEdit
        Left = 108
        Top = 126
        TabOrder = 9
        Width = 192
      end
      object e_lable_password: TcxTextEdit
        Left = 108
        Top = 149
        TabOrder = 10
        Width = 192
      end
      object e_image: TcxTextEdit
        Left = 108
        Top = 172
        TabOrder = 11
        Width = 192
      end
      object e_REPORTS_PATH: TcxTextEdit
        Left = 108
        Top = 287
        TabOrder = 13
        Visible = False
        Width = 192
      end
      object e_TimerInterval: TcxTextEdit
        Left = 108
        Top = 264
        TabOrder = 12
        Visible = False
        Width = 192
      end
      object cb_broker: TcxComboBox
        Left = 337
        Top = 43
        TabOrder = 3
        Width = 186
      end
      object b_loading: TcxButton
        Left = 525
        Top = 44
        Width = 59
        Height = 19
        Caption = 'Load'
        TabOrder = 14
        OnClick = b_loadingClick
      end
      object e_nurse_cd: TcxTextEdit
        Left = 412
        Top = 127
        TabOrder = 15
        Visible = False
        Width = 79
      end
      object e_hos_cd: TcxTextEdit
        Left = 412
        Top = 151
        TabOrder = 16
        Visible = False
        Width = 79
      end
      object ce_nurse: TcxCurrencyEdit
        Left = 495
        Top = 127
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 17
        Visible = False
        Width = 47
      end
      object ce_hos: TcxCurrencyEdit
        Left = 495
        Top = 151
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 18
        Visible = False
        Width = 47
      end
    end
    object tb_tab2: TcxTabSheet
      Caption = ' P r i n t e r '
      ImageIndex = 1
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
    Top = 372
    Width = 691
    Height = 38
    Align = alBottom
    TabOrder = 1
    object b_load: TcxButton
      Left = 7
      Top = 7
      Width = 75
      Height = 25
      Caption = 'L o a d'
      TabOrder = 0
      OnClick = b_loadClick
    end
    object b_save: TcxButton
      Left = 93
      Top = 7
      Width = 75
      Height = 25
      Caption = 'S a v e'
      TabOrder = 1
      OnClick = b_saveClick
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Config Files (*.ini)|*.ini'
    Left = 302
    Top = 31
  end
  object sc_server: TSocketConnection
    Left = 364
    Top = 50
  end
end
