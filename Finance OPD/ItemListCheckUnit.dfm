object FrmFinanceItemListCheck: TFrmFinanceItemListCheck
  Left = 0
  Top = 0
  Caption = #3619#3634#3618#3585#3634#3619#3648#3585#3655#3610#3648#3591#3636#3609
  ClientHeight = 638
  ClientWidth = 1048
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object g_main: TcxGrid
    Left = 0
    Top = 0
    Width = 1048
    Height = 638
    Align = alClient
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object g_mainDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_finkeep
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_balanced'
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_disc_amt_pay'
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_servchr_amt_pay'
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_paid'
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_amt'
          Column = tv_fn_amt_pay
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object tv_op_vt_no: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
        DataBinding.FieldName = 'op_vt_no'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tv_recno: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'recno'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tv_op_asgn_no: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
        DataBinding.FieldName = 'op_asgn_no'
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tv_fn_cd: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_cd'
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tv_fn_desthi: TcxGridDBColumn
        Caption = #3588#3635#3629#3608#3636#3610#3634#3618
        DataBinding.FieldName = 'fn_desthi'
        HeaderAlignmentHorz = taCenter
        Width = 193
      end
      object tv_fn_trn_date: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656
        DataBinding.FieldName = 'datetime'
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tv_fn_amt_pay: TcxGridDBColumn
        Caption = #3618#3629#3604#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_amt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        HeaderAlignmentHorz = taCenter
        Width = 107
      end
      object tv_pb_dep_des: TcxGridDBColumn
        Caption = #3649#3612#3609#3585
        DataBinding.FieldName = 'pb_dep_des'
        HeaderAlignmentHorz = taCenter
        Width = 258
      end
      object tv_dr_des: TcxGridDBColumn
        Caption = #3649#3614#3607#3618#3660
        DataBinding.FieldName = 'dr_des'
        HeaderAlignmentHorz = taCenter
        Width = 188
      end
      object tv_username: TcxGridDBColumn
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585
        DataBinding.FieldName = 'user_name'
        HeaderAlignmentHorz = taCenter
        Width = 192
      end
      object g_mainDBTableView1Column1: TcxGridDBColumn
        DataBinding.FieldName = 'op_asgn_date'
        Visible = False
      end
      object g_mainDBTableView1Column2: TcxGridDBColumn
        DataBinding.FieldName = 'op_vt_date'
        Visible = False
      end
    end
    object g_mainLevel1: TcxGridLevel
      GridView = g_mainDBTableView1
    end
  end
  object cds_finkeep: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 81
    Top = 159
  end
  object ds_finkeep: TDataSource
    DataSet = cds_finkeep
    Left = 105
    Top = 184
  end
end
