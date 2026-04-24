inherited MasterExpendCIPN: TMasterExpendCIPN
  Width = 670
  Height = 321
  inherited g_master: TcxGrid
    Width = 670
    Height = 276
    inherited g_masterDBTableView1: TcxGridDBTableView
      object g_masterDBTableViewCode: TcxGridDBColumn
        Caption = 'Code'
        DataBinding.FieldName = 'FN_EXPGRP_CD'
        HeaderAlignmentHorz = taCenter
      end
      object g_masterDBTableViewDescription: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'FN_EXPGRP_DES'
        HeaderAlignmentHorz = taCenter
        Width = 385
      end
    end
  end
  inherited Panel1: TPanel
    Top = 276
    Width = 670
    inherited Label1: TLabel
      Left = 403
      ExplicitLeft = 403
    end
    inherited Label2: TLabel
      Left = 390
      Top = 21
      ExplicitLeft = 390
      ExplicitTop = 21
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
