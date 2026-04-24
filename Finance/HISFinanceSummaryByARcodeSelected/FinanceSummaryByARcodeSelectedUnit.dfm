object FinanceSummaryByARcodeSelected: TFinanceSummaryByARcodeSelected
  Left = 0
  Top = 0
  Caption = #3651#3610#3626#3619#3640#3611#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618#3605#3634#3617#3610#3619#3636#3625#3633#3607' AR '#3649#3610#3610#3648#3621#3639#3629#3585
  ClientHeight = 412
  ClientWidth = 746
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object gFinance: TcxGrid
    Left = 0
    Top = 149
    Width = 746
    Height = 263
    Align = alClient
    TabOrder = 0
    object gFinanceDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_search
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_pay_amt'
          Column = gFinanceDBTableView1Column6
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_disc_amt'
          Column = gFinanceDBTableView1Column7
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_paid_amt'
          Column = gFinanceDBTableView1Column8
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderEndEllipsis = True
      OptionsView.Indicator = True
      object gFinanceDBTableView1Column5: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'sts'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'T'
        Properties.ValueUnchecked = 'X'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 119
      end
      object gFinanceDBTableView1Column2: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'fn_doc_type'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
      end
      object gFinanceDBTableView1Column1: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_no'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 94
      end
      object gFinanceDBTableView1Column3: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 92
      end
      object gFinanceDBTableView1Column4: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
        DataBinding.FieldName = 'ptName'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 206
      end
      object gFinanceDBTableView1Column6: TcxGridDBColumn
        Caption = #3619#3634#3618#3619#3633#3610
        DataBinding.FieldName = 'fn_pay_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 82
      end
      object gFinanceDBTableView1Column7: TcxGridDBColumn
        Caption = #3626#3656#3623#3609#3621#3604
        DataBinding.FieldName = 'fn_disc_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 79
      end
      object gFinanceDBTableView1Column8: TcxGridDBColumn
        Caption = #3607#3633#3657#3591#3627#3617#3604
        DataBinding.FieldName = 'fn_paid_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 82
      end
    end
    object gFinanceLevel1: TcxGridLevel
      GridView = gFinanceDBTableView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 746
    Height = 149
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 148
    ClientRectLeft = 1
    ClientRectRight = 745
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 66
        Top = 80
        Width = 27
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656' :'
      end
      object Label2: TLabel
        Left = 193
        Top = 80
        Width = 38
        Height = 13
        Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
      end
      object Label3: TLabel
        Left = 30
        Top = 11
        Width = 63
        Height = 13
        Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
      end
      object Label6: TLabel
        Left = 15
        Top = 34
        Width = 78
        Height = 13
        Alignment = taRightJustify
        Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
        Transparent = True
      end
      object Label5: TLabel
        Left = 31
        Top = 102
        Width = 62
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619' :'
      end
      object Label7: TLabel
        Left = 194
        Top = 102
        Width = 57
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3607#3635#3585#3634#3619' :'
      end
      object de_date: TcxDateEdit
        Left = 96
        Top = 76
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = de_datePropertiesChange
        TabOrder = 4
        Width = 92
      end
      object de_todate: TcxDateEdit
        Left = 235
        Top = 76
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 5
        Width = 92
      end
      object bSearch: TcxButton
        Left = 352
        Top = 8
        Width = 75
        Height = 21
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 12
        OnClick = bSearchClick
      end
      object bClear: TcxButton
        Left = 431
        Top = 8
        Width = 75
        Height = 21
        Caption = #3621#3657#3634#3591#3588#3656#3634
        TabOrder = 13
        OnClick = bClearClick
      end
      object cb_ar: THisButtonEdit
        Left = 97
        Top = 8
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ar
        HISProperties.FieldsName = 'ar_cd;ar_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'ar_cd'
        HISProperties.FieldsHeaderWidth = '60;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKeyValue = 'ar_cd'
        HISProperties.PrimaryKey = 'ar_cd'
        HISProperties.NextEnter = False
        HISProperties.LookupField = 'ar_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        TabOrder = 0
        Width = 71
      end
      object e_ar: TcxTextEdit
        Left = 167
        Top = 8
        TabStop = False
        Style.Color = 16444124
        Style.TextColor = clBlack
        TabOrder = 14
        Width = 181
      end
      object rb_byAssign: TcxRadioButton
        Left = 96
        Top = 56
        Width = 99
        Height = 17
        Caption = #3605#3634#3617#3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619
        TabOrder = 2
        Transparent = True
      end
      object rb_byDocumentDate: TcxRadioButton
        Left = 201
        Top = 56
        Width = 116
        Height = 18
        Caption = #3605#3634#3617#3623#3633#3609#3607#3637#3656#3629#3629#3585#3651#3610#3648#3626#3619#3655#3592
        Checked = True
        TabOrder = 3
        TabStop = True
        Transparent = True
      end
      object cb_doc_type: THisButtonEdit
        Left = 97
        Top = 31
        HISProperties.DataSource = dm_master.ds_fnm_document_type
        HISProperties.Lookup = cxTextEdit1
        HISProperties.FieldsName = 'fn_doc_type;fn_doc_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_doc_type'
        HISProperties.FieldsHeaderWidth = '30;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKeyValue = 'fn_doc_type'
        HISProperties.PrimaryKey = 'fn_doc_type'
        HISProperties.NextEnter = False
        HISProperties.LookupField = 'fn_doc_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        TabOrder = 1
        Text = '002'
        Width = 71
      end
      object cxTextEdit1: TcxTextEdit
        Left = 167
        Top = 31
        TabStop = False
        Style.Color = 16444124
        Style.TextColor = clBlack
        TabOrder = 15
        Width = 181
      end
      object bSelectAll: TcxButton
        Left = 97
        Top = 123
        Width = 75
        Height = 21
        Caption = #3648#3621#3639#3629#3585#3607#3633#3657#3591#3627#3617#3604
        TabOrder = 8
        OnClick = bSelectAllClick
      end
      object bDisselectAll: TcxButton
        Left = 175
        Top = 123
        Width = 85
        Height = 21
        Caption = #3652#3617#3656#3648#3621#3639#3629#3585#3607#3633#3657#3591#3627#3617#3604
        TabOrder = 9
        OnClick = bDisselectAllClick
      end
      object bGenarateDocumentType: TcxButton
        Left = 263
        Top = 123
        Width = 85
        Height = 21
        Caption = #3629#3629#3585#3648#3629#3585#3626#3634#3619
        TabOrder = 10
        OnClick = bGenarateDocumentTypeClick
      end
      object bPrint: TcxButton
        Left = 351
        Top = 123
        Width = 85
        Height = 21
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619
        Enabled = False
        TabOrder = 11
        OnClick = bPrintClick
      end
      object cb_preview: TcxCheckBox
        Left = 528
        Top = 123
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 16
        Transparent = True
        Width = 85
      end
      object de_doc_date: TcxDateEdit
        Left = 96
        Top = 99
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 6
        Width = 92
      end
      object de_AssignDate: TcxDateEdit
        Left = 253
        Top = 99
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 7
        Width = 92
      end
      object bPrintCancel: TcxButton
        Left = 532
        Top = 8
        Width = 75
        Height = 21
        Caption = #3627#3609#3633#3591#3626#3639#3629#3626#3635#3588#3633#3597
        TabOrder = 17
        OnClick = bPrintCancelClick
      end
      object b_printsum: TcxButton
        Left = 437
        Top = 123
        Width = 85
        Height = 21
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3619#3623#3617
        Enabled = False
        TabOrder = 18
        OnClick = bPrintClick
      end
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 105
    Top = 154
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 159
    Top = 190
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 70
    Top = 197
    PixelsPerInch = 96
    object cstCheck: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clTeal
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cstDefault: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object cds_genno: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = dm_master.socket_conn
    Left = 512
    Top = 26
  end
  object cds_insert: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 265
    Top = 154
  end
end
