object Datapumb: TDatapumb
  Left = 319
  Top = 140
  Width = 677
  Height = 454
  Caption = 'Datapumb'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 245
    Top = 397
    Width = 111
    Height = 13
    Caption = 'Source count 0 records'
    Transparent = True
  end
  object Label2: TLabel
    Left = 396
    Top = 397
    Width = 111
    Height = 13
    Caption = 'Source count 0 records'
    Transparent = True
  end
  object e_source: TEdit
    Left = 4
    Top = 5
    Width = 617
    Height = 21
    TabOrder = 0
    Text = 'e_source'
  end
  object BitBtn1: TBitBtn
    Left = 626
    Top = 4
    Width = 30
    Height = 22
    Caption = '...'
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object e_dist: TEdit
    Left = 4
    Top = 32
    Width = 617
    Height = 21
    TabOrder = 2
    Text = 'e_dist'
  end
  object BitBtn2: TBitBtn
    Left = 626
    Top = 31
    Width = 30
    Height = 22
    Caption = '...'
    TabOrder = 3
    OnClick = BitBtn2Click
  end
  object AdvMemo1: TAdvMemo
    Left = 3
    Top = 65
    Width = 617
    Height = 165
    Cursor = crIBeam
    ActiveLineSettings.ShowActiveLine = False
    ActiveLineSettings.ShowActiveLineIndicator = False
    AutoCompletion.Font.Charset = DEFAULT_CHARSET
    AutoCompletion.Font.Color = clWindowText
    AutoCompletion.Font.Height = -11
    AutoCompletion.Font.Name = 'MS Sans Serif'
    AutoCompletion.Font.Style = []
    AutoCorrect.Active = True
    AutoHintParameterPosition = hpBelowCode
    BorderStyle = bsSingle
    CodeFolding.Enabled = False
    CodeFolding.LineColor = clGray
    Ctl3D = False
    DelErase = True
    EnhancedHomeKey = False
    Gutter.DigitCount = 4
    Gutter.Font.Charset = DEFAULT_CHARSET
    Gutter.Font.Color = clWindowText
    Gutter.Font.Height = -13
    Gutter.Font.Name = 'Courier New'
    Gutter.Font.Style = []
    Font.Charset = THAI_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'CourierThai'
    Font.Style = []
    HiddenCaret = False
    Lines.Strings = (
      '')
    MarkerList.UseDefaultMarkerImageIndex = False
    MarkerList.DefaultMarkerImageIndex = -1
    MarkerList.ImageTransparentColor = 33554432
    PrintOptions.MarginLeft = 0
    PrintOptions.MarginRight = 0
    PrintOptions.MarginTop = 0
    PrintOptions.MarginBottom = 0
    PrintOptions.PageNr = False
    PrintOptions.PrintLineNumbers = False
    RightMarginColor = 14869218
    ScrollHint = False
    SelColor = clWhite
    SelBkColor = clNavy
    ShowRightMargin = True
    SmartTabs = False
    SyntaxStyles = AdvSQLMemoStyler1
    TabOrder = 4
    TabSize = 4
    TabStop = True
    TrimTrailingSpaces = False
    UndoLimit = 100
    UrlStyle.TextColor = clBlue
    UrlStyle.BkColor = clWhite
    UrlStyle.Style = [fsUnderline]
    UseStyler = True
    Version = '2.1.3.0'
    WordWrap = wwNone
  end
  object DBGrid1: TDBGrid
    Left = 3
    Top = 228
    Width = 617
    Height = 134
    DataSource = ds_source
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Button1: TButton
    Left = 5
    Top = 388
    Width = 75
    Height = 25
    Caption = 'Exec'
    TabOrder = 6
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 83
    Top = 388
    Width = 75
    Height = 25
    Caption = 'Start'
    TabOrder = 7
    OnClick = Button2Click
  end
  object e_filltable: TEdit
    Left = 541
    Top = 392
    Width = 121
    Height = 21
    TabOrder = 8
    Text = 'opm_pt_local'
  end
  object Button3: TButton
    Left = 161
    Top = 388
    Width = 75
    Height = 25
    Caption = 'Stop'
    TabOrder = 9
    OnClick = Button3Click
  end
  object CheckBox1: TCheckBox
    Left = 3
    Top = 365
    Width = 80
    Height = 17
    Caption = 'op_hn'
    TabOrder = 10
  end
  object conn_source: TADOConnection
    ConnectionString = 
      'Provider=IBMDADB2.1;Password="c1h=azn/a'#39'";Persist Security Info=' +
      'True;User ID=db2admin;Data Source=HIS_CHA;Location="";Extended P' +
      'roperties=""'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'IBMDADB2.1'
    Left = 106
    Top = 69
  end
  object conn_dist: TADOConnection
    ConnectionString = 
      'Provider=IBMDADB2.1;Password="c1h=azn/a'#39'";Persist Security Info=' +
      'True;User ID=db2admin;Data Source=HIS_CHA;Location="";Extended P' +
      'roperties=""'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'IBMDADB2.1'
    Left = 201
    Top = 69
  end
  object AdvSQLMemoStyler1: TAdvSQLMemoStyler
    AutoCompletion.Strings = (
      'SELECT'
      'WHERE')
    HintParameter.TextColor = clBlack
    HintParameter.BkColor = clInfoBk
    HintParameter.HintCharStart = '('
    HintParameter.HintCharEnd = ')'
    HintParameter.HintCharDelimiter = ';'
    HintParameter.HintCharWriteDelimiter = ','
    LineComment = '--'
    MultiCommentLeft = '{'
    MultiCommentRight = '}'
    CommentStyle.TextColor = clNavy
    CommentStyle.BkColor = clWhite
    CommentStyle.Style = [fsItalic]
    NumberStyle.TextColor = clFuchsia
    NumberStyle.BkColor = clWhite
    NumberStyle.Style = [fsBold]
    AllStyles = <
      item
        KeyWords.Strings = (
          'and'
          'begin'
          'begin'
          'break'
          'by'
          'close'
          'continue'
          'create'
          'deallocate'
          'declare'
          'delete'
          'delete'
          'do'
          'else'
          'end'
          'end'
          'exec'
          'fetch'
          'for'
          'from'
          'group'
          'having'
          'if'
          'inner'
          'insert'
          'join'
          'left'
          'like'
          'not'
          'on'
          'open'
          'or'
          'order'
          'outer'
          'proc'
          'procedure'
          'repeat'
          'return'
          'right'
          'rollback'
          'select'
          'set'
          'to'
          'trans'
          'transaction'
          'until'
          'update'
          'values'
          'where'
          'while'
          'while')
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        BGColor = clWhite
        StyleType = stKeyword
        BracketStart = #0
        BracketEnd = #0
        Info = 'SQL Standard Default'
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        BGColor = clWhite
        StyleType = stBracket
        BracketStart = '"'
        BracketEnd = '"'
        Info = 'Double Quote'
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clTeal
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        BGColor = clWhite
        StyleType = stSymbol
        BracketStart = #0
        BracketEnd = #0
        Symbols = ' ,;:.(){}[]=-*/^%<>#'#13#10
        Info = 'Symbols Delimiters'
      end>
    Description = 'SQL'
    Filter = 'SQL Files (*.sql)|*.sql'
    DefaultExtension = '.sql'
    StylerName = 'SQL'
    Extensions = 'sql'
    Left = 506
    Top = 65
  end
  object ado_source: TADOQuery
    Connection = conn_source
    Parameters = <>
    Left = 102
    Top = 153
  end
  object ds_source: TDataSource
    DataSet = ado_source
    Left = 201
    Top = 155
  end
  object adosto_dist: TADOStoredProc
    Connection = conn_dist
    ProcedureName = 'GENARATE_FULL'
    Parameters = <
      item
        Name = 'IN_COMPANY'
        Attributes = [paNullable]
        DataType = ftWideString
        Size = 20
        Value = '1'
      end
      item
        Name = 'IN_PB_RUN_CD'
        Attributes = [paNullable]
        DataType = ftWideString
        Size = 20
        Value = 'HN'
      end
      item
        Name = 'CX_TYPE'
        Attributes = [paNullable]
        DataType = ftWideString
        Size = 20
        Value = 'YYYYNNNNNN'
      end
      item
        Name = 'OUT_NO'
        Attributes = [paNullable]
        DataType = ftWideString
        Direction = pdOutput
        Size = 50
        Value = Null
      end>
    Left = 297
    Top = 157
  end
  object ado_dist: TADOQuery
    Connection = conn_dist
    Parameters = <>
    Left = 300
    Top = 73
  end
end
