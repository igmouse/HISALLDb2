object DailyIPDFrm: TDailyIPDFrm
  Left = 255
  Top = 144
  Caption = #3585#3634#3619#3648#3591#3636#3609#3651#3609
  ClientHeight = 557
  ClientWidth = 708
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pc_master: TcxPageControl
    Left = 0
    Top = 0
    Width = 708
    Height = 557
    Align = alClient
    ParentShowHint = False
    ShowHint = False
    TabOrder = 0
    Properties.ActivePage = ts_finipd
    Properties.CustomButtons.Buttons = <>
    Properties.NavigatorPosition = npLeftTop
    Properties.RotatedTabsMaxWidth = 50
    Properties.Style = 8
    ExplicitLeft = 56
    ExplicitTop = 192
    ClientRectBottom = 557
    ClientRectRight = 708
    ClientRectTop = 24
    object ts_finipd: TcxTabSheet
      Caption = #3591#3634#3609#3611#3619#3632#3592#3635#3623#3633#3609
      ImageIndex = 0
      inline FinIPDFra1: TFinIPDFra
        Left = 0
        Top = 0
        Width = 708
        Height = 533
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 708
        ExplicitHeight = 533
        inherited cxPageControl1: TcxPageControl
          Width = 708
          ExplicitWidth = 708
          ClientRectRight = 704
          inherited p_search: TcxTabSheet
            ExplicitWidth = 700
            inherited Label14: TLabel
              Width = 56
              ExplicitWidth = 56
            end
            inherited Label15: TLabel
              Width = 35
              ExplicitWidth = 35
            end
            inherited Label16: TLabel
              Width = 32
              ExplicitWidth = 32
            end
            inherited Label18: TLabel
              Width = 48
              ExplicitWidth = 48
            end
            inherited Label19: TLabel
              Width = 107
              ExplicitWidth = 107
            end
          end
        end
        inherited cxPageControl2: TcxPageControl
          Width = 708
          Height = 424
          ExplicitWidth = 708
          ExplicitHeight = 424
          ClientRectBottom = 424
          ClientRectRight = 708
          inherited cxTabSheet1: TcxTabSheet
            ExplicitWidth = 708
            ExplicitHeight = 424
            inherited Panel2: TPanel
              Top = 371
              Width = 708
              ExplicitTop = 371
              ExplicitWidth = 708
            end
            inherited g_main: TcxGrid
              Width = 708
              Height = 345
              ExplicitWidth = 708
              ExplicitHeight = 345
            end
            inherited p_sts: TPanel
              Top = 345
              Width = 708
              ExplicitTop = 345
              ExplicitWidth = 708
              inherited Label4: TLabel
                Width = 12
                ExplicitWidth = 12
              end
              inherited Label5: TLabel
                Width = 18
                ExplicitWidth = 18
              end
              inherited Label8: TLabel
                Width = 26
                ExplicitWidth = 26
              end
              inherited Label10: TLabel
                Width = 39
                ExplicitWidth = 39
              end
              inherited Label1: TLabel
                Width = 39
                ExplicitWidth = 39
              end
              inherited Label12: TLabel
                Width = 48
                ExplicitWidth = 48
              end
              inherited Label13: TLabel
                Width = 50
                ExplicitWidth = 50
              end
            end
          end
        end
        inherited cds_search: TClientDataSet
          Left = 167
          Top = 278
        end
        inherited cxStyleRepository1: TcxStyleRepository
          PixelsPerInch = 96
        end
        inherited cds_finkeep: TClientDataSet
          OnCalcFields = nil
        end
      end
    end
    object cxTabSheet1: TcxTabSheet
      Caption = #3619#3634#3618#3591#3634#3609
      ImageIndex = 1
      inline fraOPDReport1: TfraOPDReport
        Left = 0
        Top = 0
        Width = 708
        Height = 533
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 708
        ExplicitHeight = 533
        inherited al_finopd: TActionList
          State = asSuspendedEnabled
        end
        inherited ppReport1: TppReport
          inherited ppDetailBand1: TppDetailBand
            inherited ppDBText1: TppDBText
              SaveOrder = -1
            end
            inherited ppDBText2: TppDBText
              SaveOrder = -1
            end
          end
        end
      end
    end
  end
  object siLang1: TsiLang
    Version = '6.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDispatcher = dm_master.siLangDispatcher1
    LangDelim = 1
    LangNames.Strings = (
      'Thai'
      'English')
    Language = 'Thai'
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields')
    Left = 111
    Top = 217
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A0054004400610069006C007900490050004400460072006D00
      0100010E320E230E400E070E340E190E430E190E0100460069006E0061006300
      6500200049005000440001000D000A00740073005F00660069006E0069007000
      64000100070E320E190E1B0E230E300E080E330E270E310E190E010044006100
      69006C007900200049005000440001000D000A00630078005400610062005300
      680065006500740031000100230E320E220E070E320E190E010001000D000A00
      73007400480069006E00740073005F0055006E00690063006F00640065000D00
      0A0054004400610069006C007900490050004400460072006D00010001000100
      0D000A00700063005F006D00610073007400650072000100010001000D000A00
      740073005F00660069006E006900700064000100010001000D000A0046006900
      6E0049005000440046007200610031000100010001000D000A00630078005400
      610062005300680065006500740031000100010001000D000A00660072006100
      4F00500044005200650070006F007200740031000100010001000D000A007300
      740044006900730070006C00610079004C006100620065006C0073005F005500
      6E00690063006F00640065000D000A007300740046006F006E00740073005F00
      55006E00690063006F00640065000D000A0054004400610069006C0079004900
      50004400460072006D0001004D0053002000530061006E007300200053006500
      72006900660001004D0053002000530061006E00730020005300650072006900
      66000D000A00730074004D0075006C00740069004C0069006E00650073005F00
      55006E00690063006F00640065000D000A007300740044006C00670073004300
      61007000740069006F006E0073005F0055006E00690063006F00640065000D00
      0A005700610072006E0069006E00670001005700610072006E0069006E006700
      010001000D000A004500720072006F00720001004500720072006F0072000100
      01000D000A0049006E0066006F0072006D006100740069006F006E0001004900
      6E0066006F0072006D006100740069006F006E00010001000D000A0043006F00
      6E006600690072006D00010043006F006E006600690072006D00010001000D00
      0A0059006500730001002600590065007300010001000D000A004E006F000100
      26004E006F00010001000D000A004F004B0001004F004B00010001000D000A00
      430061006E00630065006C000100430061006E00630065006C00010001000D00
      0A00410062006F007200740001002600410062006F0072007400010001000D00
      0A00520065007400720079000100260052006500740072007900010001000D00
      0A00490067006E006F007200650001002600490067006E006F00720065000100
      01000D000A0041006C006C000100260041006C006C00010001000D000A004E00
      6F00200054006F00200041006C006C0001004E0026006F00200074006F002000
      41006C006C00010001000D000A00590065007300200054006F00200041006C00
      6C000100590065007300200074006F002000260041006C006C00010001000D00
      0A00480065006C00700001002600480065006C007000010001000D000A007300
      740053007400720069006E00670073005F0055006E00690063006F0064006500
      0D000A00730074004F00740068006500720053007400720069006E0067007300
      5F0055006E00690063006F00640065000D000A0054004400610069006C007900
      490050004400460072006D002E00480065006C007000460069006C0065000100
      010001000D000A00730074004C006F00630061006C00650073005F0055006E00
      690063006F00640065000D000A007300740043006F006C006C00650063007400
      69006F006E0073005F0055006E00690063006F00640065000D000A0073007400
      430068006100720053006500740073005F0055006E00690063006F0064006500
      0D000A0054004400610069006C007900490050004400460072006D0001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F0043004800410052005300450054000D000A00}
  end
end
