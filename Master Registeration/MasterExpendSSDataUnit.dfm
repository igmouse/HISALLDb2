inherited MasterExpendSSData: TMasterExpendSSData
  inherited g_master: TcxGrid
    ExplicitWidth = 610
    ExplicitHeight = 286
    inherited g_masterDBTableView1: TcxGridDBTableView
      object g_masterDBTableView1FN_EXPSSDATA_CD: TcxGridDBColumn
        Caption = 'SSData'
        DataBinding.FieldName = 'FN_EXPGRP_CD'
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object g_masterDBTableView1FN_EXPSSDATA_DES: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'FN_EXPGRP_DES'
        HeaderAlignmentHorz = taCenter
        Width = 289
      end
    end
  end
  inherited Panel1: TPanel
    ExplicitTop = 286
    ExplicitWidth = 610
    inherited Label1: TLabel
      Left = 450
      ExplicitLeft = 450
    end
    inherited Label2: TLabel
      Left = 391
      ExplicitLeft = 391
    end
    object bPrint: TcxButton
      Left = 293
      Top = 10
      Width = 91
      Height = 25
      Caption = #3614#3636#3617#3614#3660
      TabOrder = 5
      OnClick = bPrintClick
    end
  end
  inherited cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
  end
end
