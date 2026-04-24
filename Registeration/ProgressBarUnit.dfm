object frmProgressBar: TfrmProgressBar
  Left = 458
  Top = 176
  BorderStyle = bsNone
  Caption = 'frmProgressBar'
  ClientHeight = 190
  ClientWidth = 330
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 330
    Height = 190
    Align = alClient
    TabOrder = 0
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 1
      Width = 328
      Height = 188
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = cxTabSheet1
      Properties.CustomButtons.Buttons = <>
      Properties.HideTabs = True
      LookAndFeel.Kind = lfOffice11
      LookAndFeel.NativeStyle = False
      ClientRectBottom = 188
      ClientRectRight = 328
      ClientRectTop = 0
      object cxTabSheet1: TcxTabSheet
        Caption = 'cxTabSheet1'
        ImageIndex = 0
        object Label1: TLabel
          Left = 9
          Top = 153
          Width = 53
          Height = 13
          Caption = 'Loading :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object l_loading: TLabel
          Left = 63
          Top = 154
          Width = 32
          Height = 13
          Caption = 'XXXX'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object AdvWiiProgressBar1: TAdvWiiProgressBar
          Left = 272
          Top = 131
          Width = 50
          Height = 50
          Appearance.BlockBorderColorActive = clNone
          Appearance.BlockColor = clRed
          Padding = 4
        end
        object pb_progress: TcxProgressBar
          Left = 6
          Top = 8
          Properties.Max = 28.000000000000000000
          Properties.OverloadValue = 22.000000000000000000
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          TabOrder = 0
          Visible = False
          Width = 315
        end
        object mm_list: TcxMemo
          Left = 6
          Top = 4
          ParentFont = False
          Style.Color = 16763594
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -11
          Style.Font.Name = 'MS Sans Serif'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 1
          Height = 125
          Width = 315
        end
      end
    end
  end
end
