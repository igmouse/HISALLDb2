object FrmDocumentPay: TFrmDocumentPay
  Left = 0
  Top = 0
  Caption = #3619#3632#3610#3640#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
  ClientHeight = 245
  ClientWidth = 553
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object g_cash: TcxGrid
    Left = 18
    Top = 30
    Width = 517
    Height = 133
    TabOrder = 5
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object g_cashDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_cash
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_paying'
          Column = vt_fn_paying
        end
        item
          Format = 'Sum :'
          Kind = skCount
          FieldName = 'fn_bank_no'
          Column = vt_fn_bank_no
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
      OptionsView.GroupRowStyle = grsOffice11
      OptionsView.Indicator = True
      object vt_fn_pay_name: TcxGridDBColumn
        Caption = #3594#3639#3656#3629#3612#3641#3657#3606#3639#3629#3610#3633#3605#3619
        DataBinding.FieldName = 'fn_pay_name'
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object vt_fn_paid_des: TcxGridDBColumn
        DataBinding.FieldName = 'fn_paid_cd'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'fn_paid_cd'
        Properties.ListColumns = <
          item
            FieldName = 'fn_paid_des'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = ds_paiddes
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 113
      end
      object vt_fn_bank_no: TcxGridDBColumn
        Caption = #3610#3633#3605#3619
        DataBinding.FieldName = 'fn_bank_no'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 188
      end
      object vt_fn_paying: TcxGridDBColumn
        Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_paying'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object vt_fn_type: TcxGridDBColumn
        DataBinding.FieldName = 'fn_type'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.ListColumns = <
          item
            FieldName = 'fn_type'
          end>
        Properties.ListSource = ds_paiddes
      end
    end
    object g_cashLevel1: TcxGridLevel
      GridView = g_cashDBTableView1
    end
  end
  object cb_bank: TcxDBLookupComboBox
    Left = 134
    Top = 8
    DataBinding.DataField = 'fn_paid_cd'
    DataBinding.DataSource = ds_cash
    Enabled = False
    Properties.KeyFieldNames = 'fn_paid_cd'
    Properties.ListColumns = <
      item
        FieldName = 'fn_paid_des'
      end>
    Properties.ListSource = ds_paiddes
    Style.LookAndFeel.Kind = lfOffice11
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.Color = 14277119
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 1
    OnExit = cb_bankExit
    Width = 115
  end
  object e_bank_no: TcxDBTextEdit
    Left = 248
    Top = 8
    DataBinding.DataField = 'fn_bank_no'
    DataBinding.DataSource = ds_cash
    Enabled = False
    Style.LookAndFeel.Kind = lfOffice11
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.Color = 14277119
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 2
    Width = 188
  end
  object b_add: TcxButton
    Left = 20
    Top = 166
    Width = 75
    Height = 21
    Action = at_add
    LookAndFeel.Kind = lfOffice11
    TabOrder = 6
  end
  object b_del: TcxButton
    Left = 172
    Top = 166
    Width = 75
    Height = 21
    Action = at_del
    Enabled = False
    LookAndFeel.Kind = lfOffice11
    TabOrder = 7
  end
  object b_edit: TcxButton
    Left = 96
    Top = 166
    Width = 75
    Height = 21
    Action = at_edit
    LookAndFeel.Kind = lfOffice11
    TabOrder = 8
  end
  object b_save: TcxButton
    Left = 324
    Top = 166
    Width = 75
    Height = 21
    Action = at_save
    Enabled = False
    LookAndFeel.Kind = lfOffice11
    TabOrder = 4
  end
  object b_cancel: TcxButton
    Left = 248
    Top = 166
    Width = 75
    Height = 21
    Action = at_cancel
    LookAndFeel.Kind = lfOffice11
    TabOrder = 9
  end
  object cb_pay_name: TcxDBTextEdit
    Left = 29
    Top = 7
    DataBinding.DataField = 'fn_pay_name'
    DataBinding.DataSource = ds_cash
    Enabled = False
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.BorderStyle = ebsOffice11
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 0
    Width = 106
  end
  object ce_paids: TcxDBCurrencyEdit
    Left = 433
    Top = 8
    DataBinding.DataField = 'fn_paying'
    DataBinding.DataSource = ds_cash
    Enabled = False
    Style.LookAndFeel.Kind = lfOffice11
    Style.LookAndFeel.NativeStyle = False
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.TextColor = clBlack
    StyleFocused.Color = 14277119
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 3
    Width = 83
  end
  object b_ok: TcxButton
    Left = 294
    Top = 196
    Width = 173
    Height = 41
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 10
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object b_cancel1: TcxButton
    Left = 90
    Top = 196
    Width = 173
    Height = 41
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 11
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object md_cash: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 313
    Top = 54
    object md_cashfn_pay_name: TStringField
      FieldName = 'fn_pay_name'
      Size = 30
    end
    object md_cashfn_pay_cd: TStringField
      DisplayLabel = #3611#3619#3632#3648#3616#3607#3585#3634#3619#3594#3635#3619#3632
      FieldName = 'fn_paid_cd'
      Size = 80
    end
    object md_cashfn_bank_no: TStringField
      DisplayLabel = #3619#3627#3633#3626#3610#3633#3605#3619
      FieldName = 'fn_bank_no'
    end
    object md_cashfn_paid: TCurrencyField
      FieldName = 'fn_paying'
      DisplayFormat = '#,##0.00'
    end
    object md_cashfn_type: TStringField
      FieldName = 'fn_type'
      Size = 10
    end
    object md_cashstatus: TStringField
      FieldName = 'Status'
    end
  end
  object ds_cash: TDataSource
    DataSet = md_cash
    Left = 388
    Top = 55
  end
  object al_main: TActionList
    Left = 451
    Top = 58
    object at_add: TAction
      Caption = #3648#3614#3636#3656#3617'(F5)'
      ShortCut = 116
      OnExecute = at_addExecute
    end
    object at_edit: TAction
      Caption = #3649#3585#3657#3652#3586'(F6)'
      ShortCut = 117
      OnExecute = at_editExecute
    end
    object at_del: TAction
      Caption = #3621#3610'(F7)'
      ShortCut = 118
      OnExecute = at_delExecute
    end
    object at_cancel: TAction
      Caption = #3618#3585#3648#3621#3636#3585'(F8)'
      Enabled = False
      ShortCut = 119
      OnExecute = at_cancelExecute
    end
    object at_save: TAction
      Caption = #3610#3633#3609#3607#3638#3585'(F10)'
      ShortCut = 121
      OnExecute = at_saveExecute
    end
    object at_print: TAction
      Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3635#3588#3633#3597' (F12)'
    end
    object at_exit: TAction
      Caption = #3629#3629#3585' (Esc)'
    end
    object at_rg_add: TAction
      Caption = 'at_rg_add'
      ShortCut = 113
    end
    object at_rg_edit: TAction
      Caption = #3649#3585#3657#3652#3586#3626#3636#3607#3608#3636#3660' F3'
      ShortCut = 114
    end
  end
  object ds_ar: TDataSource
    DataSet = cds_ar
    Left = 252
    Top = 78
  end
  object cds_ar: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 100
    Top = 27
  end
  object cds_paiddes: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 137
    Top = 86
  end
  object ds_paiddes: TDataSource
    DataSet = cds_paiddes
    Left = 188
    Top = 111
  end
end
