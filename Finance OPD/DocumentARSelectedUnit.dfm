object frmDocumentARSelected: TfrmDocumentARSelected
  Left = 0
  Top = 0
  Caption = #3627#3609#3633#3591#3626#3639#3629#3626#3635#3588#3633#3597'('#3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657')'
  ClientHeight = 482
  ClientWidth = 796
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object g_head: TcxGrid
    Left = 0
    Top = 90
    Width = 796
    Height = 203
    Align = alTop
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object g_headDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_head
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.ContentOdd = cxStyle1
      object g_headDBTableView1Column8: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3629#3629#3585
        DataBinding.FieldName = 'fn_doc_date'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 83
      end
      object g_headDBTableView1Column2: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_no'
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object g_headDBTableView1Column3: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'fn_sts'
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object g_headDBTableView1Column5: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657
        DataBinding.FieldName = 'ar_des'
        HeaderAlignmentHorz = taCenter
        Width = 245
      end
      object g_headDBTableView1Column6: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585
        DataBinding.FieldName = 'pb_user_now'
        HeaderAlignmentHorz = taCenter
        Width = 99
      end
    end
    object g_headLevel1: TcxGridLevel
      GridView = g_headDBTableView1
    end
  end
  object g_detail: TcxGrid
    Left = 0
    Top = 337
    Width = 796
    Height = 145
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_detail
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_paid_amt'
          Column = cxGridDBTableView1Column3
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_disc_amt'
          Column = cxGridDBTableView1Column5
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
      OptionsView.Indicator = True
      Styles.ContentOdd = cxStyle1
      object cxGridDBTableView1Column2: TcxGridDBColumn
        Caption = #3619#3634#3618#3585#3634#3619
        DataBinding.FieldName = 'pt_name'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 310
      end
      object cxGridDBTableView1Column3: TcxGridDBColumn
        Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_paid_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 109
      end
      object cxGridDBTableView1Column5: TcxGridDBColumn
        Caption = #3626#3656#3623#3609#3621#3604
        DataBinding.FieldName = 'fn_disc_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 293
    Width = 796
    Height = 44
    Align = alTop
    TabOrder = 2
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 43
    ClientRectLeft = 1
    ClientRectRight = 795
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object b_cancel: TcxButton
        Left = 10
        Top = 9
        Width = 75
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
        OnClick = b_cancelClick
      end
      object b_print_document: TcxButton
        Left = 579
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619
        LookAndFeel.Kind = lfOffice11
        TabOrder = 1
        OnClick = b_print_documentClick
      end
      object cb_preview: TcxCheckBox
        Left = 504
        Top = 11
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 2
        Transparent = True
        Width = 75
      end
      object cb_select_t_e: TcxCheckBox
        Left = 455
        Top = 11
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 3
        Transparent = True
        Visible = False
        Width = 44
      end
      object b_sumprint: TcxButton
        Left = 690
        Top = 9
        Width = 109
        Height = 25
        Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3619#3623#3617
        LookAndFeel.Kind = lfOffice11
        TabOrder = 4
        OnClick = b_sumprintClick
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 796
    Height = 90
    Align = alTop
    TabOrder = 3
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 89
    ClientRectLeft = 1
    ClientRectRight = 795
    ClientRectTop = 1
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 796
      ExplicitHeight = 90
      object Label3: TLabel
        Left = 52
        Top = 62
        Width = 63
        Height = 13
        Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
      end
      object deDoucumentDate: TcxDateEdit
        Left = 118
        Top = 12
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 0
        Width = 104
      end
      object cxLabel1: TcxLabel
        Left = 30
        Top = 13
        Caption = #3623#3633#3609#3607#3637#3656#3629#3629#3585#3648#3629#3585#3626#3634#3619' :'
        Transparent = True
      end
      object cxLabel2: TcxLabel
        Left = 45
        Top = 36
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619' :'
        Transparent = True
      end
      object eDocumentNumber: TcxTextEdit
        Left = 118
        Top = 36
        TabOrder = 1
        Width = 104
      end
      object bSearch: TcxButton
        Left = 225
        Top = 12
        Width = 75
        Height = 21
        Caption = #3588#3657#3609#3627#3634
        LookAndFeel.Kind = lfOffice11
        TabOrder = 3
        OnClick = bSearchClick
      end
      object bClear: TcxButton
        Left = 303
        Top = 12
        Width = 75
        Height = 21
        Caption = #3621#3657#3634#3591#3588#3656#3634
        LookAndFeel.Kind = lfOffice11
        TabOrder = 4
        OnClick = bClearClick
      end
      object cb_ar: THisButtonEdit
        Left = 118
        Top = 58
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
        TabOrder = 2
        Width = 71
      end
      object e_ar: TcxTextEdit
        Left = 188
        Top = 58
        TabStop = False
        Style.Color = 16444124
        Style.TextColor = clBlack
        TabOrder = 7
        Width = 181
      end
      object b_close: TcxButton
        Left = 455
        Top = 12
        Width = 75
        Height = 21
        Cancel = True
        Caption = #3611#3636#3604
        LookAndFeel.Kind = lfOffice11
        ModalResult = 2
        TabOrder = 8
        OnClick = b_closeClick
      end
    end
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_headAfterScroll
    Left = 151
    Top = 97
  end
  object ds_head: TDataSource
    DataSet = cds_head
    Left = 207
    Top = 97
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 138
    Top = 178
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 196
    Top = 177
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 427
    Top = 99
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 51
    Top = 171
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 16510691
    end
    object cxCancel: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clRed
      TextColor = clWhite
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 344
    Top = 101
  end
  object cds_sum: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 635
    Top = 9
  end
end
