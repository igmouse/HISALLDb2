object frmChangeAR: TfrmChangeAR
  Left = 246
  Top = 104
  Width = 529
  Height = 370
  ActiveControl = e_doc_no
  Caption = 'Change AR'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 13
    Top = 38
    Width = 30
    Height = 13
    Caption = 'Type :'
  end
  object Label2: TLabel
    Left = 173
    Top = 38
    Width = 43
    Height = 13
    Caption = 'Doc No :'
  end
  object Label3: TLabel
    Left = 13
    Top = 281
    Width = 43
    Height = 13
    Caption = 'Doc No :'
  end
  object Label4: TLabel
    Left = 169
    Top = 282
    Width = 21
    Height = 13
    Caption = 'AR :'
  end
  object Label5: TLabel
    Left = 34
    Top = 257
    Width = 22
    Height = 13
    Caption = 'HN :'
  end
  object Label6: TLabel
    Left = 15
    Top = 11
    Width = 93
    Height = 13
    Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621'/'#3588#3621#3637#3609#3636#3585' :'
  end
  object g_search: TcxGrid
    Left = 11
    Top = 63
    Width = 503
    Height = 181
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    object g_searchDBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = ds_search
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object g_searchDBTableView1Column1: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object g_searchDBTableView1Column5: TcxGridDBColumn
        Caption = 'AN'
        DataBinding.FieldName = 'ip_an'
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object g_searchDBTableView1Column4: TcxGridDBColumn
        Caption = 'PN'
        DataBinding.FieldName = 'op_asgn_no'
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object g_searchDBTableView1Column6: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
        DataBinding.FieldName = 'Pt_name'
        HeaderAlignmentHorz = taCenter
        Width = 156
      end
      object g_searchDBTableView1Column7: TcxGridDBColumn
        Caption = 'AR'
        DataBinding.FieldName = 'ar_des'
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object g_searchDBTableView1Column2: TcxGridDBColumn
        Caption = 'VD'
        DataBinding.FieldName = 'op_vt_no'
        HeaderAlignmentHorz = taCenter
      end
      object g_searchDBTableView1Column3: TcxGridDBColumn
        Caption = 'VN'
        DataBinding.FieldName = 'op_vt_no'
        HeaderAlignmentHorz = taCenter
      end
      object g_searchDBTableView1Column8: TcxGridDBColumn
      end
    end
    object g_searchLevel1: TcxGridLevel
      GridView = g_searchDBTableView1
    end
  end
  object e_doc_no: TcxTextEdit
    Left = 218
    Top = 34
    TabOrder = 1
    Width = 121
  end
  object cb_type: TcxComboBox
    Left = 45
    Top = 34
    Properties.Items.Strings = (
      #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609
      #3651#3610#3649#3592#3657#3591#3627#3609#3637#3657
      #3651#3610#3649#3592#3657#3591#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618)
    TabOrder = 2
    Text = #3651#3610#3649#3592#3657#3591#3627#3609#3637#3657
    Width = 121
  end
  object b_search: TcxButton
    Left = 341
    Top = 34
    Width = 84
    Height = 21
    Caption = #3588#3657#3609#3627#3634
    TabOrder = 3
    OnClick = b_searchClick
  end
  object b_edit: TcxButton
    Left = 59
    Top = 307
    Width = 75
    Height = 24
    Caption = #3649#3585#3657#3652#3586
    TabOrder = 4
    OnClick = b_editClick
  end
  object b_save: TcxButton
    Left = 212
    Top = 307
    Width = 75
    Height = 24
    Caption = #3610#3633#3609#3607#3638#3585
    Enabled = False
    TabOrder = 5
    OnClick = b_saveClick
  end
  object e_doc_no1: TcxTextEdit
    Left = 59
    Top = 278
    Enabled = False
    StyleDisabled.Color = 16707051
    StyleDisabled.TextColor = clBlack
    TabOrder = 6
    Width = 104
  end
  object e_ar: TcxTextEdit
    Left = 261
    Top = 278
    Enabled = False
    StyleDisabled.Color = 16774378
    StyleDisabled.TextColor = clBlack
    TabOrder = 7
    Width = 246
  end
  object e_op_hn: TcxTextEdit
    Left = 59
    Top = 254
    Enabled = False
    StyleDisabled.Color = 16707051
    StyleDisabled.TextColor = clBlack
    TabOrder = 8
    OnKeyDown = e_op_hnKeyDown
    Width = 104
  end
  object hbe_hospital: THisButtonEdit
    Left = 111
    Top = 8
    HISProperties.DataSource = ds_hospital
    HISProperties.Lookup = e_hos
    HISProperties.FieldsName = 'pb_cmp_cd;pb_cmp_des'
    HISProperties.FieldsCaption = #3619#3627#3633#3626';'#3588#3635#3629#3608#3636#3610#3634#3618
    HISProperties.FieldsEngCaption = 'Code;Description'
    HISProperties.ReturnValue = 'pb_cmp_cd'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKeyValue = 'pb_cmp_cd'
    HISProperties.PrimaryKey = 'pb_cmp_cd'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'pb_cmp_des'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    TabOrder = 9
    Width = 67
  end
  object e_hos: TcxTextEdit
    Left = 179
    Top = 8
    Enabled = False
    StyleDisabled.Color = 16774378
    StyleDisabled.TextColor = clBlack
    TabOrder = 10
    Text = 'e_doc_no1'
    Width = 246
  end
  object hbe_ar: THisButtonEdit
    Left = 193
    Top = 278
    HISProperties.DataSource = ds_ar
    HISProperties.Lookup = e_ar
    HISProperties.FieldsName = 'code;name1'
    HISProperties.FieldsCaption = #3619#3627#3633#3626';'#3588#3635#3629#3608#3636#3610#3634#3618
    HISProperties.FieldsEngCaption = 'Code;Description'
    HISProperties.ReturnValue = 'code'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKeyValue = 'code'
    HISProperties.PrimaryKey = 'code'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'name1'
    HISProperties.DefaultSearch = 1
    Enabled = False
    Properties.Buttons = <
      item
        Default = True
      end>
    StyleDisabled.Color = 16707051
    StyleDisabled.TextColor = clBlack
    TabOrder = 11
    Width = 67
  end
  object e_ptname: TcxTextEdit
    Left = 165
    Top = 254
    Enabled = False
    StyleDisabled.Color = 16707051
    StyleDisabled.TextColor = clBlack
    TabOrder = 12
    Width = 342
  end
  object b_cancel: TcxButton
    Left = 136
    Top = 307
    Width = 75
    Height = 24
    Caption = #3618#3585#3648#3621#3636#3585
    Enabled = False
    TabOrder = 13
    OnClick = b_cancelClick
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SC
    AfterScroll = cds_searchAfterScroll
    Left = 117
    Top = 106
  end
  object SC: TSocketConnection
    ServerGUID = '{93F08F6C-243B-452B-865B-7218A0192B59}'
    ServerName = 'AppFinOPDHybitLoadBalanceBDEServIII7.Data'
    Host = '127.0.0.1'
    Port = 5555
    Left = 41
    Top = 83
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SC
    Left = 210
    Top = 107
  end
  object cds_ar: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SC
    Left = 280
    Top = 107
  end
  object cds_hospital: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SC
    Left = 362
    Top = 105
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 125
    Top = 152
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    Left = 107
    Top = 64
  end
  object ds_hospital: TDataSource
    DataSet = cds_hospital
    Left = 381
    Top = 145
  end
  object ds_ar: TDataSource
    DataSet = cds_ar
    Left = 292
    Top = 138
  end
end
