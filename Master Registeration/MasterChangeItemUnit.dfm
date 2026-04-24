inherited MasterChangeItemFra: TMasterChangeItemFra
  inherited g_master: TcxGrid
    ExplicitWidth = 650
    ExplicitHeight = 376
    inherited g_masterDBTableView1: TcxGridDBTableView
      object g_masterDBTableView1ChangeItemCode: TcxGridDBColumn
        Caption = 'Change Item Code'
        DataBinding.FieldName = 'fn_changeitem_cd'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object g_masterDBTableView1ChangeItemDes: TcxGridDBColumn
        Caption = 'Change Item Description'
        DataBinding.FieldName = 'fn_changeitem_des'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 406
      end
    end
  end
  inherited Panel1: TPanel
    ExplicitTop = 376
    ExplicitWidth = 650
    object cxButton1: TcxButton
      Left = 293
      Top = 10
      Width = 91
      Height = 25
      Caption = #3614#3636#3617#3614#3660
      TabOrder = 5
    end
  end
  inherited cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
  end
end
