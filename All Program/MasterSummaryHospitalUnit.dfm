inherited MasterSummaryHospital: TMasterSummaryHospital
  inherited g_master: TcxGrid
    ExplicitWidth = 705
    ExplicitHeight = 321
    inherited g_masterDBTableView1: TcxGridDBTableView
      object g_masterDBTableView1SummaryCD: TcxGridDBColumn
        Caption = #3619#3627#3633#3626
        DataBinding.FieldName = 'fn_summary_cd'
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object g_masterDBTableView1SummaryDES: TcxGridDBColumn
        Caption = #3588#3635#3629#3608#3636#3610#3634#3618
        DataBinding.FieldName = 'fn_summary_des'
        HeaderAlignmentHorz = taCenter
        Width = 321
      end
    end
  end
  inherited Panel1: TPanel
    ExplicitTop = 321
    ExplicitWidth = 705
    inherited Label1: TLabel
      Left = 380
      ExplicitLeft = 380
    end
    inherited Label2: TLabel
      Left = 321
      ExplicitLeft = 321
    end
  end
  inherited cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
  end
end
