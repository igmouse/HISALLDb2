object frmSeach: TfrmSeach
  Left = 339
  Top = 178
  Width = 612
  Height = 438
  Caption = #3588#3657#3609#3627#3634
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxGrid1: TcxGrid
    Left = 0
    Top = 86
    Width = 604
    Height = 303
    Align = alClient
    TabOrder = 0
    object cxGrid1DBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      NavigatorButtons.First.Visible = True
      NavigatorButtons.PriorPage.Visible = True
      NavigatorButtons.Prior.Visible = True
      NavigatorButtons.Next.Visible = True
      NavigatorButtons.NextPage.Visible = True
      NavigatorButtons.Last.Visible = True
      NavigatorButtons.Insert.Visible = True
      NavigatorButtons.Append.Visible = False
      NavigatorButtons.Delete.Visible = True
      NavigatorButtons.Edit.Visible = True
      NavigatorButtons.Post.Visible = True
      NavigatorButtons.Cancel.Visible = True
      NavigatorButtons.Refresh.Visible = True
      NavigatorButtons.SaveBookmark.Visible = True
      NavigatorButtons.GotoBookmark.Visible = True
      NavigatorButtons.Filter.Visible = True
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
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object dxStatusBar1: TdxStatusBar
    Left = 0
    Top = 389
    Width = 604
    Height = 20
    Panels = <>
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 604
    Height = 86
    ActivePage = cxTabSheet1
    Align = alTop
    HideTabs = True
    TabOrder = 2
    ClientRectBottom = 86
    ClientRectRight = 604
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 27
        Top = 15
        Width = 22
        Height = 13
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 30
        Top = 38
        Width = 19
        Height = 13
        Caption = #3594#3639#3656#3629' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 16
        Top = 61
        Width = 33
        Height = 13
        Caption = #3619#3611#3611#3594' :'
        Transparent = True
      end
      object e_op_hn_local: TcxTextEdit
        Left = 52
        Top = 12
        TabOrder = 0
        Text = 'e_op_hn_local'
        Width = 121
      end
      object e_name: TcxTextEdit
        Left = 52
        Top = 35
        TabOrder = 1
        Text = 'cxTextEdit1'
        Width = 121
      end
      object e_sname: TcxTextEdit
        Left = 177
        Top = 35
        TabOrder = 2
        Text = 'cxTextEdit1'
        Width = 121
      end
      object e_id_cd: TcxTextEdit
        Left = 52
        Top = 58
        TabOrder = 3
        Text = 'cxTextEdit1'
        Width = 121
      end
      object b_seach: TcxButton
        Left = 306
        Top = 10
        Width = 100
        Height = 23
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 4
      end
      object b_clear: TcxButton
        Left = 412
        Top = 10
        Width = 100
        Height = 23
        Caption = #3621#3657#3634#3591#3588#3656#3634
        TabOrder = 5
      end
    end
  end
end
