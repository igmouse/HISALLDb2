object FrmMain: TFrmMain
  Left = 0
  Top = 0
  Caption = 'Different Nation id'
  ClientHeight = 475
  ClientWidth = 1015
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object cxGrid1: TcxGrid
    Left = 0
    Top = 0
    Width = 1015
    Height = 434
    Align = alClient
    TabOrder = 0
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      OnCustomDrawCell = cxGrid1DBTableView1CustomDrawCell
      DataController.DataSource = Ds1
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = 'ID_EXCEL'
        DataBinding.FieldName = 'ID_NEW'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 161
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = 'ID_HIS'
        DataBinding.FieldName = 'ID_OLD'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 176
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621
        DataBinding.FieldName = 'NAME'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 186
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' '#3592#3634#3585' service  (ID Excel True)'
        DataBinding.FieldName = 'CHKNAME'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 239
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' '#3592#3634#3585' service (ID_HIS)'
        DataBinding.FieldName = 'CHKNAME2'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 239
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 434
    Width = 1015
    Height = 41
    Align = alBottom
    TabOrder = 1
    object Gauge1: TGauge
      Left = 15
      Top = 12
      Width = 329
      Height = 17
      ForeColor = clRed
      Progress = 50
    end
    object Label1: TLabel
      Left = 440
      Top = 12
      Width = 49
      Height = 16
      Caption = 'Different'
    end
    object Button1: TButton
      Left = 696
      Top = 6
      Width = 75
      Height = 25
      Caption = #3605#3619#3623#3592#3626#3629#3610
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 608
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Export'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 352
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Connect'
      TabOrder = 2
      OnClick = Button3Click
    end
  end
  object cxGrid2: TcxGrid
    Left = 210
    Top = 216
    Width = 287
    Height = 200
    TabOrder = 2
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = Ds2
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object cxGridDBColumn1: TcxGridDBColumn
        Caption = 'ID_EXCEL'
        DataBinding.FieldName = 'ID_NEW'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 161
      end
      object cxGridDBColumn2: TcxGridDBColumn
        Caption = 'ID_HIS'
        DataBinding.FieldName = 'ID_OLD'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 176
      end
      object cxGridDBColumn3: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621
        DataBinding.FieldName = 'NAME'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 186
      end
      object cxGridDBColumn4: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' '#3592#3634#3585' service  (Excel True)'
        DataBinding.FieldName = 'CHKNAME'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 239
      end
      object cxGridDBColumn5: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' '#3592#3634#3585' ID_HIS'
        DataBinding.FieldName = 'CHKNAME2'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 239
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object cxGrid3: TcxGrid
    Left = 522
    Top = 216
    Width = 287
    Height = 200
    TabOrder = 3
    object cxGridDBTableView2: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = Ds3
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object cxGridDBColumn6: TcxGridDBColumn
        Caption = 'ID_EXCEL'
        DataBinding.FieldName = 'ID_NEW'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 161
      end
      object cxGridDBColumn7: TcxGridDBColumn
        Caption = 'ID_HIS'
        DataBinding.FieldName = 'ID_OLD'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 176
      end
      object cxGridDBColumn8: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621
        DataBinding.FieldName = 'NAME'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 186
      end
      object cxGridDBColumn9: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' '#3592#3634#3585' service  (Excel True)'
        DataBinding.FieldName = 'CHKNAME'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 239
      end
      object cxGridDBColumn10: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' '#3592#3634#3585' ID_HIS'
        DataBinding.FieldName = 'CHKNAME2'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 239
      end
    end
    object cxGridLevel2: TcxGridLevel
      GridView = cxGridDBTableView2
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
    Left = 415
    Top = 146
  end
  object dxMemData1: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 112
    Top = 304
  end
  object UniConnection1: TUniConnection
    ProviderName = 'DB2'
    Database = 'HIS_CLUS'
    Username = 'db2admin'
    Server = '192.168.200.7'
    LoginPrompt = False
    Left = 384
    Top = 240
    EncryptedPassword = '97FFB6FF8CFFC8FFC9FFC9FFC9FFCDFFCBFFCDFFCBFF'
  end
  object DB2UniProvider1: TDB2UniProvider
    Left = 488
    Top = 240
  end
  object Ds1: TDataSource
    DataSet = UniQ1
    Left = 456
    Top = 312
  end
  object Dsp1: TDataSetProvider
    DataSet = UniQM
    Left = 312
    Top = 304
  end
  object UniQM: TUniQuery
    Connection = UniConnection1
    SQL.Strings = (
      
        'select id_new, id_old, name, CAST('#39#39' AS CHAR(150)) chkname, CAST' +
        '('#39#39' AS CHAR(150)) chkname2 from opt_nationid_true')
    CachedUpdates = True
    Options.SetFieldsReadOnly = False
    Options.RequiredFields = False
    Options.CacheCalcFields = True
    Left = 248
    Top = 304
    object UniQMID_NEW: TStringField
      FieldName = 'ID_NEW'
      Size = 13
    end
    object UniQMID_OLD: TStringField
      FieldName = 'ID_OLD'
      Size = 13
    end
    object UniQMNAME: TStringField
      FieldName = 'NAME'
      Size = 150
    end
    object UniQMCHKNAME: TStringField
      FieldName = 'CHKNAME'
      Size = 150
    end
    object UniQMCHKNAME2: TStringField
      FieldName = 'CHKNAME2'
      FixedChar = True
      Size = 150
    end
  end
  object UniQ1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'Dsp1'
    Left = 368
    Top = 312
  end
  object SaveDialog1: TSaveDialog
    Left = 456
    Top = 392
  end
  object UniQM2: TUniQuery
    Connection = UniConnection1
    SQL.Strings = (
      
        'select id_new, id_old, name, CAST('#39#39' AS CHAR(150)) chkname, CAST' +
        '('#39#39' AS CHAR(150)) chkname2 from opt_nationid_true where 0=1')
    CachedUpdates = True
    Options.SetFieldsReadOnly = False
    Options.RequiredFields = False
    Options.CacheCalcFields = True
    Left = 112
    Top = 56
    object StringField1: TStringField
      FieldName = 'ID_NEW'
      Size = 13
    end
    object StringField2: TStringField
      FieldName = 'ID_OLD'
      Size = 13
    end
    object StringField3: TStringField
      FieldName = 'NAME'
      Size = 150
    end
    object StringField4: TStringField
      FieldName = 'CHKNAME'
      Size = 150
    end
    object StringField5: TStringField
      FieldName = 'CHKNAME2'
      FixedChar = True
      Size = 150
    end
  end
  object Dsp2: TDataSetProvider
    DataSet = UniQM2
    Left = 176
    Top = 56
  end
  object UniWhiteLine: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'Dsp2'
    Left = 232
    Top = 64
  end
  object Ds2: TDataSource
    DataSet = UniWhiteLine
    Left = 320
    Top = 64
  end
  object UniRedLine: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'Dsp3'
    Left = 232
    Top = 152
  end
  object Ds3: TDataSource
    DataSet = UniRedLine
    Left = 320
    Top = 152
  end
  object Dsp3: TDataSetProvider
    DataSet = UniQM3
    Left = 176
    Top = 144
  end
  object UniQM3: TUniQuery
    Connection = UniConnection1
    SQL.Strings = (
      
        'select id_new, id_old, name, CAST('#39#39' AS CHAR(150)) chkname, CAST' +
        '('#39#39' AS CHAR(150)) chkname2 from opt_nationid_true where 0=1')
    CachedUpdates = True
    Options.SetFieldsReadOnly = False
    Options.RequiredFields = False
    Options.CacheCalcFields = True
    Left = 112
    Top = 144
    object StringField6: TStringField
      FieldName = 'ID_NEW'
      Size = 13
    end
    object StringField7: TStringField
      FieldName = 'ID_OLD'
      Size = 13
    end
    object StringField8: TStringField
      FieldName = 'NAME'
      Size = 150
    end
    object StringField9: TStringField
      FieldName = 'CHKNAME'
      Size = 150
    end
    object StringField10: TStringField
      FieldName = 'CHKNAME2'
      FixedChar = True
      Size = 150
    end
  end
end
