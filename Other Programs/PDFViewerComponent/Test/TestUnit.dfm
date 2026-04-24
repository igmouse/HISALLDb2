object Form32: TForm32
  Left = 0
  Top = 0
  Caption = 'Form32'
  ClientHeight = 436
  ClientWidth = 728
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 728
    Height = 105
    Align = alTop
    Caption = 'Panel1'
    TabOrder = 0
    ExplicitWidth = 655
    object Label1: TLabel
      Left = 40
      Top = 10
      Width = 31
      Height = 13
      Caption = 'Label1'
    end
    object Label2: TLabel
      Left = 8
      Top = 48
      Width = 31
      Height = 13
      Caption = 'Label2'
    end
    object Button1: TButton
      Left = 388
      Top = 39
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 0
      OnClick = Button1Click
    end
    object bFirst: TcxButton
      Left = 64
      Top = 39
      Width = 75
      Height = 25
      Caption = 'First'
      TabOrder = 1
    end
    object bPrev: TcxButton
      Left = 145
      Top = 39
      Width = 75
      Height = 25
      Caption = 'Prev'
      TabOrder = 2
    end
    object bNext: TcxButton
      Left = 226
      Top = 39
      Width = 75
      Height = 25
      Caption = 'Next'
      TabOrder = 3
    end
    object bLast: TcxButton
      Left = 307
      Top = 39
      Width = 75
      Height = 25
      Caption = 'Last'
      TabOrder = 4
    end
    object cxLabel1: TcxLabel
      Left = 208
      Top = 8
      Caption = 'cxLabel1'
      PopupMenu = PopupMenu1
      OnClick = cxLabel1Click
    end
    object Button2: TButton
      Left = 448
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button2'
      TabOrder = 6
      OnClick = Button2Click
    end
    object cxLabel2: TcxLabel
      Left = 77
      Top = 8
      Caption = 'cxLabel1'
    end
    object Button3: TButton
      Left = 469
      Top = 39
      Width = 75
      Height = 25
      Caption = 'Button2'
      TabOrder = 8
      OnClick = Button3Click
    end
    object Button4: TButton
      Left = 105
      Top = 72
      Width = 75
      Height = 25
      Caption = '1'
      TabOrder = 9
      OnClick = Button4Click
    end
    object Button5: TButton
      Left = 181
      Top = 72
      Width = 75
      Height = 25
      Caption = '2'
      TabOrder = 10
      OnClick = Button5Click
    end
    object Button6: TButton
      Left = 257
      Top = 72
      Width = 75
      Height = 25
      Caption = '3'
      TabOrder = 11
      OnClick = Button6Click
    end
    object Button7: TButton
      Left = 29
      Top = 72
      Width = 75
      Height = 25
      Caption = '0'
      TabOrder = 12
      OnClick = Button7Click
    end
  end
  object PdfView: TWPViewPDF
    Left = 0
    Top = 105
    Width = 728
    Height = 331
    ViewControls = [wpVertScrollBar, wpHorzScrollBar, wpPropertyPanel, wpNavigationPanel, wpViewPanel]
    ViewOptions = [wpSelectPage, wpPageMultiSelection, wpShowPageSelection, wpHighlightFields, wpViewThumbnails, wpAllowPageDragging, wpInteractiveThumbnails, wpThumbnailAtozoomToSquareWH]
    SecurityOptions = []
    AllowMovePages = False
    OnChangeViewPage = WPViewPDF1ChangeViewPage
    Align = alClient
    ExplicitWidth = 655
    ExplicitHeight = 313
  end
  object xButtonViewer1: TxButtonViewer
    Left = 40
    Top = 136
    Width = 172
    Height = 217
    TabOrder = 2
    IsVisibleButton = True
    ButtonWidth = 80
    ButtonHeigth = 25
    ButtonBetween = 3
    ButtonIndentTop = 3
    ButtonIndentLeft = 5
    TypeId = 0
  end
  object PopupMenu1: TPopupMenu
    Left = 576
    Top = 8
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = False
    SkinName = 'McSkin'
    Left = 552
    Top = 56
  end
  object xPDFViewer1: TxPDFViewer
    Left = 432
    Top = 80
  end
end
