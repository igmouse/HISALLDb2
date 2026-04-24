object frmGenSummaryReport: TfrmGenSummaryReport
  Left = 0
  Top = 0
  Caption = 'Load Patient'
  ClientHeight = 710
  ClientWidth = 1155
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
    Top = 673
    Width = 1155
    Height = 37
    Align = alBottom
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ExplicitTop = 401
    ExplicitWidth = 741
    ClientRectBottom = 33
    ClientRectLeft = 4
    ClientRectRight = 1151
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 5
      ExplicitTop = -20
      ExplicitWidth = 733
      object Label1: TLabel
        Left = 828
        Top = 8
        Width = 54
        Height = 13
        Caption = 'Print Count'
        Visible = False
      end
      object Label2: TLabel
        Left = 951
        Top = 6
        Width = 46
        Height = 13
        Caption = 'HN Count'
        Visible = False
      end
      object bLoadFile: TcxButton
        Left = 5
        Top = 3
        Width = 75
        Height = 25
        Caption = #3648#3611#3636#3604#3649#3615#3657#3617
        TabOrder = 0
        OnClick = bLoadFileClick
      end
      object bImport: TcxButton
        Left = 668
        Top = 1
        Width = 75
        Height = 25
        Caption = #3609#3635#3648#3586#3657#3634
        Enabled = False
        TabOrder = 1
        Visible = False
        OnClick = bImportClick
      end
      object cxCheckBox1: TcxCheckBox
        Left = 749
        Top = 3
        Caption = #3626#3656#3591#3605#3633#3623
        TabOrder = 2
        Transparent = True
        Visible = False
        Width = 53
      end
      object cxButton1: TcxButton
        Left = 1074
        Top = 1
        Width = 75
        Height = 25
        Caption = 'Save files'
        TabOrder = 3
        Visible = False
        OnClick = bLoadFileClick
      end
      object sePrintStickerCount: TcxSpinEdit
        Left = 908
        Top = 3
        TabOrder = 4
        Value = 2
        Visible = False
        Width = 34
      end
      object cbCheckPrintSticker: TcxCheckBox
        Left = 886
        Top = 3
        State = cbsChecked
        TabOrder = 5
        Transparent = True
        Width = 21
      end
      object seHNCount: TcxSpinEdit
        Left = 1004
        Top = 3
        TabOrder = 6
        Value = 10
        Visible = False
        Width = 34
      end
      object cxButton2: TcxButton
        Left = 86
        Top = 3
        Width = 75
        Height = 25
        Caption = 'Print'
        TabOrder = 7
        OnClick = cxButton2Click
      end
    end
  end
  object ssLoadXLS: TcxSpreadSheet
    Left = 0
    Top = 0
    Width = 1155
    Height = 673
    Align = alClient
    DefaultStyle.Font.Name = 'Tahoma'
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -11
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    PainterType = ptOfficeXPStyle
    ExplicitLeft = 88
    ExplicitTop = -56
    ExplicitWidth = 741
    ExplicitHeight = 401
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
