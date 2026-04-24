object frmLoadPatient: TfrmLoadPatient
  Left = 0
  Top = 0
  Caption = 'Load Patient'
  ClientHeight = 438
  ClientWidth = 741
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 401
    Width = 741
    Height = 37
    Align = alBottom
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 33
    ClientRectLeft = 4
    ClientRectRight = 737
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label1: TLabel
        Left = 244
        Top = 13
        Width = 54
        Height = 13
        Caption = 'Print Count'
      end
      object Label2: TLabel
        Left = 367
        Top = 11
        Width = 46
        Height = 13
        Caption = 'HN Count'
      end
      object bLoadFile: TcxButton
        Left = 5
        Top = 6
        Width = 75
        Height = 25
        Caption = #3648#3611#3636#3604#3649#3615#3657#3617
        TabOrder = 0
        OnClick = bLoadFileClick
      end
      object bImport: TcxButton
        Left = 84
        Top = 6
        Width = 75
        Height = 25
        Caption = #3609#3635#3648#3586#3657#3634
        Enabled = False
        TabOrder = 1
        OnClick = bImportClick
      end
      object cxCheckBox1: TcxCheckBox
        Left = 165
        Top = 8
        Caption = #3626#3656#3591#3605#3633#3623
        TabOrder = 2
        Transparent = True
        Visible = False
        Width = 53
      end
      object cxButton1: TcxButton
        Left = 490
        Top = 6
        Width = 75
        Height = 25
        Caption = 'Save files'
        TabOrder = 3
        Visible = False
        OnClick = bLoadFileClick
      end
      object sePrintStickerCount: TcxSpinEdit
        Left = 324
        Top = 8
        TabOrder = 4
        Value = 2
        Width = 34
      end
      object cbCheckPrintSticker: TcxCheckBox
        Left = 302
        Top = 8
        State = cbsChecked
        TabOrder = 5
        Transparent = True
        Width = 21
      end
      object seHNCount: TcxSpinEdit
        Left = 420
        Top = 8
        TabOrder = 6
        Value = 10
        Width = 34
      end
    end
  end
  object ssLoadXLS: TcxSpreadSheet
    Left = 0
    Top = 0
    Width = 741
    Height = 401
    Align = alClient
    DefaultStyle.Font.Name = 'Tahoma'
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -11
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    PainterType = ptOfficeXPStyle
  end
  object odLoad: TOpenDialog
    Filter = 'Excel File|*.xls'
    Left = 382
    Top = 43
  end
  object cdsTemp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 368
    Top = 256
  end
  object cdsTemp1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 460
    Top = 295
  end
end
