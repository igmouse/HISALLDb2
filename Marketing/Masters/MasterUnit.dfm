object fraMaster: TfraMaster
  Left = 0
  Top = 0
  Width = 443
  Height = 275
  Align = alClient
  TabOrder = 0
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 443
    Height = 275
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 271
    ClientRectLeft = 2
    ClientRectRight = 439
    ClientRectTop = 2
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object g_master: TcxGrid
        Left = 0
        Top = 0
        Width = 437
        Height = 233
        Align = alClient
        TabOrder = 0
        object g_masterDBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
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
        end
        object g_masterLevel1: TcxGridLevel
          GridView = g_masterDBTableView1
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 233
        Width = 437
        Height = 36
        Align = alBottom
        TabOrder = 1
        object b_save: TcxButton
          Left = 439
          Top = 6
          Width = 75
          Height = 25
          Action = at_save
          TabOrder = 0
        end
        object b_delete: TcxButton
          Left = 240
          Top = 6
          Width = 75
          Height = 25
          Action = at_delete
          TabOrder = 1
        end
        object b_edit: TcxButton
          Left = 85
          Top = 6
          Width = 75
          Height = 25
          Action = at_edit
          TabOrder = 2
        end
        object b_insert: TcxButton
          Left = 6
          Top = 6
          Width = 75
          Height = 25
          Action = at_add
          TabOrder = 3
        end
        object b_post: TcxButton
          Left = 318
          Top = 6
          Width = 75
          Height = 25
          Action = at_post
          TabOrder = 4
        end
        object b_cancel: TcxButton
          Left = 162
          Top = 6
          Width = 75
          Height = 25
          Action = at_cancel
          TabOrder = 5
        end
      end
    end
  end
  object al_master: TActionList
    Left = 216
    Top = 123
    object at_add: TAction
      Caption = #3648#3614#3636#3656#3617
      OnExecute = at_addExecute
    end
    object at_delete: TAction
      Caption = #3621#3610
      Enabled = False
    end
    object at_cancel: TAction
      Caption = #3618#3585#3648#3621#3636#3585
      Enabled = False
      OnExecute = at_cancelExecute
    end
    object at_post: TAction
      Caption = #3618#3639#3609#3618#3633#3609
      Enabled = False
      OnExecute = at_postExecute
    end
    object at_save: TAction
      Caption = #3610#3633#3609#3607#3638#3585
      Enabled = False
      OnExecute = at_saveExecute
    end
    object at_edit: TAction
      Caption = #3649#3585#3657#3652#3586
      OnExecute = at_editExecute
    end
  end
end
