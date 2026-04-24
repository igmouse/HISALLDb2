object Form32: TForm32
  Left = 0
  Top = 0
  Caption = 'Form32'
  ClientHeight = 496
  ClientWidth = 913
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  inline fraPDFViewer1: TfraPDFViewer
    Left = 0
    Top = 41
    Width = 913
    Height = 455
    Align = alClient
    TabOrder = 0
    ExplicitTop = 41
    ExplicitWidth = 913
    ExplicitHeight = 455
    inherited cxPageControl3: TcxPageControl
      Width = 913
      Height = 455
      ExplicitWidth = 913
      ExplicitHeight = 455
      ClientRectBottom = 454
      ClientRectRight = 912
      inherited cxTabSheet3: TcxTabSheet
        ExplicitLeft = 1
        ExplicitTop = 1
        ExplicitWidth = 911
        ExplicitHeight = 453
        inherited cxPageControl5: TcxPageControl
          Width = 911
          ExplicitWidth = 911
          ClientRectRight = 910
          inherited cxTabSheet5: TcxTabSheet
            ExplicitWidth = 909
            inherited lStatus: TcxLabel
              Style.IsFontAssigned = True
              AnchorX = 237
              AnchorY = 13
            end
            inherited deVisitDate: TcxDateEdit
              Style.IsFontAssigned = True
              ExplicitHeight = 27
            end
            inherited eFindText: TcxTextEdit
              Style.IsFontAssigned = True
              ExplicitHeight = 27
            end
          end
        end
        inherited cxPageControl6: TcxPageControl
          Top = 432
          Width = 911
          ExplicitTop = 432
          ExplicitWidth = 911
          inherited cxTabSheet7: TcxTabSheet
            inherited grpPageButtons: TToolBar
              inherited btnFirstPage: TToolButton
                ExplicitWidth = 20
              end
              inherited btnPrevPage: TToolButton
                ExplicitWidth = 20
              end
              inherited btnNextPage: TToolButton
                ExplicitWidth = 20
              end
              inherited btnLastPage: TToolButton
                ExplicitWidth = 20
              end
            end
          end
        end
        inherited PdfView: TWPViewPDF
          Width = 911
          Height = 400
          ExplicitWidth = 911
          ExplicitHeight = 400
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 913
    Height = 41
    Align = alTop
    TabOrder = 1
    object Edit1: TEdit
      Left = 72
      Top = 10
      Width = 121
      Height = 21
      TabOrder = 0
      Text = '2013000001'
    end
    object Button1: TButton
      Left = 199
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 1
      OnClick = Button1Click
    end
  end
end
