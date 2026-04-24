object frmReprint: TfrmReprint
  Left = 0
  Top = 0
  Caption = 'Reprint'
  ClientHeight = 752
  ClientWidth = 1037
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 1037
    Height = 105
    Align = alTop
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.NativeStyle = True
    ClientRectBottom = 101
    ClientRectLeft = 4
    ClientRectRight = 1033
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object de_start: TcxDateEdit
        Left = 91
        Top = 15
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 0
        Width = 121
      end
      object cxLabel1: TcxLabel
        Left = 61
        Top = 16
        Caption = #3623#3633#3609#3607#3637#3656
        Transparent = True
      end
      object cxLabel2: TcxLabel
        Left = 229
        Top = 16
        Caption = #3606#3638#3591
        Transparent = True
      end
      object de_end: TcxDateEdit
        Left = 259
        Top = 15
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 1
        Width = 121
      end
      object b_search: TcxButton
        Left = 558
        Top = 13
        Width = 75
        Height = 25
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 8
        OnClick = b_searchClick
      end
      object rb_opd: TcxRadioButton
        Left = 401
        Top = 17
        Width = 41
        Height = 17
        Caption = 'OPD'
        Checked = True
        TabOrder = 3
        TabStop = True
        GroupIndex = 1
        Transparent = True
      end
      object rb_ipd: TcxRadioButton
        Left = 457
        Top = 17
        Width = 41
        Height = 17
        Caption = 'IPD'
        TabOrder = 4
        GroupIndex = 1
        Transparent = True
      end
      object rb_all: TcxRadioButton
        Left = 504
        Top = 17
        Width = 41
        Height = 17
        Caption = 'ALL'
        TabOrder = 5
        GroupIndex = 1
        Transparent = True
      end
      object b_print: TcxButton
        Left = 644
        Top = 13
        Width = 75
        Height = 25
        Caption = #3614#3636#3617#3614#3660
        TabOrder = 9
        OnClick = b_printClick
      end
      object cb_select_t_e: TcxCheckBox
        Left = 898
        Top = 15
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 10
        Transparent = True
        Width = 45
      end
      object cb_preview: TcxCheckBox
        Left = 824
        Top = 15
        Caption = 'Preview'
        TabOrder = 11
        Transparent = True
        Width = 67
      end
      object cb_allprint: TcxCheckBox
        Left = 750
        Top = 15
        Caption = 'ALL Print'
        State = cbsChecked
        TabOrder = 12
        Transparent = True
        Width = 67
      end
      object e_folder: TcxTextEdit
        Left = 91
        Top = 69
        Enabled = False
        TabOrder = 13
        Width = 430
      end
      object cxLabel3: TcxLabel
        Left = 32
        Top = 70
        Caption = #3585#3634#3619#3592#3633#3604#3648#3585#3655#3610' '
        Transparent = True
      end
      object b_folder: TcxButton
        Left = 525
        Top = 67
        Width = 75
        Height = 25
        Caption = #3588#3657#3609#3649#3615#3657#3617
        TabOrder = 15
        OnClick = b_folderClick
      end
      object cb_print_pdf: TcxCheckBox
        Left = 750
        Top = 42
        Caption = 'PDF'
        TabOrder = 16
        Transparent = True
        Width = 67
      end
      object cxLabel4: TcxLabel
        Left = 20
        Top = 43
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        Transparent = True
      end
      object e_doc_no: TcxTextEdit
        Left = 91
        Top = 42
        TabOrder = 2
        Width = 121
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 105
    Width = 1037
    Height = 647
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_search
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'amount'
          Column = t_amount
          DisplayText = '#,##0.00'
        end
        item
          Format = '#,###'
          Kind = skCount
          FieldName = 'op_hn_local'
          Column = t_lhn
          DisplayText = '#,###'
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.Indicator = True
      object t_DocumentNo: TcxGridDBColumn
        Caption = 'Document No.'
        DataBinding.FieldName = 'FN_DOC_NO'
        HeaderAlignmentHorz = taCenter
        Width = 112
      end
      object t_lhn: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object t_an: TcxGridDBColumn
        Caption = 'AN'
        DataBinding.FieldName = 'ip_an'
        HeaderAlignmentHorz = taCenter
        Width = 113
      end
      object t_patient: TcxGridDBColumn
        Caption = 'Patient name'
        DataBinding.FieldName = 'patientname'
        HeaderAlignmentHorz = taCenter
        Width = 207
      end
      object t_amount: TcxGridDBColumn
        Caption = 'Amount'
        DataBinding.FieldName = 'amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Width = 116
      end
      object t_cancel: TcxGridDBColumn
        Caption = 'Cancel'
        DataBinding.FieldName = 'FN_PAY_STS'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 651
    Top = 194
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 662
    Top = 251
  end
  object cds_sum: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 595
    Top = 218
  end
  object OpenDialog1: TOpenDialog
    Options = [ofHideReadOnly, ofCreatePrompt, ofEnableSizing]
    Left = 640
    Top = 56
  end
end
