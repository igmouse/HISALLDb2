object FrameAuthor: TFrameAuthor
  Left = 0
  Top = 0
  Width = 864
  Height = 523
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -15
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object g_authen: TcxGrid
    Left = 0
    Top = 49
    Width = 864
    Height = 367
    Align = alClient
    TabOrder = 0
    object gtv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_search
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object tv_hn: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'OP_HN_LOCAL'
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object tv_ptname: TcxGridDBColumn
        Caption = 'Name'
        DataBinding.FieldName = 'PTNAME'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 316
      end
      object tv_vt_date: TcxGridDBColumn
        Caption = 'Visit date'
        DataBinding.FieldName = 'OP_VT_DATE'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 124
      end
      object tv_vt_no: TcxGridDBColumn
        Caption = 'Visit no'
        DataBinding.FieldName = 'OP_VT_NO'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 68
      end
      object tv_id: TcxGridDBColumn
        Caption = 'ID'
        DataBinding.FieldName = 'op_id_no'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 141
      end
      object tv_ref_hcode: TcxGridDBColumn
        Caption = 'Ref HCode'
        DataBinding.FieldName = 'REFER_HCODE'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 92
      end
      object tv_ref_code: TcxGridDBColumn
        Caption = 'Ref code'
        DataBinding.FieldName = 'REFER_CODE'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 83
      end
      object tv_author: TcxGridDBColumn
        Caption = 'Author'
        DataBinding.FieldName = 'author'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 106
      end
    end
    object g_authenLevel1: TcxGridLevel
      GridView = gtv
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 864
    Height = 49
    Align = alTop
    BevelOuter = bvNone
    Ctl3D = True
    ParentCtl3D = False
    TabOrder = 1
    object de_search: TcxDateEdit
      Left = 16
      Top = 12
      Properties.SaveTime = False
      Properties.ShowTime = False
      TabOrder = 0
      Width = 153
    end
    object b_search: TcxButton
      Left = 177
      Top = 12
      Width = 89
      Height = 28
      Caption = #3588#3657#3609#3627#3634
      TabOrder = 1
      OnClick = b_searchClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 416
    Width = 864
    Height = 107
    Align = alBottom
    BevelOuter = bvNone
    Ctl3D = True
    ParentCtl3D = False
    TabOrder = 2
    object cxDBLabel1: TcxDBLabel
      Left = 55
      Top = 16
      DataBinding.DataField = 'OP_HN_LOCAL'
      DataBinding.DataSource = ds_search
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 21
      Width = 115
    end
    object cxLabel1: TcxLabel
      Left = 24
      Top = 16
      Caption = 'HN'
      Transparent = True
    end
    object cxDBLabel2: TcxDBLabel
      Left = 261
      Top = 16
      DataBinding.DataField = 'ptname'
      DataBinding.DataSource = ds_search
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 21
      Width = 220
    end
    object cxLabel2: TcxLabel
      Left = 176
      Top = 16
      Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
      Transparent = True
    end
    object cxLabel3: TcxLabel
      Left = 480
      Top = 16
      Caption = 'Visit date'
      Transparent = True
    end
    object cxDBLabel3: TcxDBLabel
      Left = 550
      Top = 16
      DataBinding.DataField = 'OP_VT_DATE'
      DataBinding.DataSource = ds_search
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 21
      Width = 91
    end
    object cxDBLabel4: TcxDBLabel
      Left = 715
      Top = 16
      DataBinding.DataField = 'OP_VT_NO'
      DataBinding.DataSource = ds_search
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 21
      Width = 54
    end
    object cxLabel4: TcxLabel
      Left = 656
      Top = 16
      Caption = 'Visit no'
      Transparent = True
    end
    object cxLabel5: TcxLabel
      Left = 24
      Top = 56
      Caption = 'REF HCode'
      Transparent = True
    end
    object e_hcode: TcxTextEdit
      Left = 107
      Top = 56
      TabOrder = 9
      Width = 121
    end
    object cxLabel6: TcxLabel
      Left = 248
      Top = 56
      Caption = 'REF Code'
      Transparent = True
    end
    object e_code: TcxTextEdit
      Left = 331
      Top = 56
      TabOrder = 11
      Width = 121
    end
    object cxLabel7: TcxLabel
      Left = 469
      Top = 57
      Caption = 'Author'
      Transparent = True
    end
    object e_author: TcxTextEdit
      Left = 532
      Top = 56
      TabOrder = 13
      Width = 121
    end
    object b_save: TcxButton
      Left = 675
      Top = 52
      Width = 94
      Height = 33
      Caption = 'Save'
      TabOrder = 14
      OnClick = b_saveClick
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    DisableStringTrim = True
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_searchAfterScroll
    Left = 388
    Top = 176
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 466
    Top = 229
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    DisableStringTrim = True
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 152
    Top = 216
  end
end
