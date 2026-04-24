object frmSearchHNExtra: TfrmSearchHNExtra
  Left = 371
  Top = 199
  ActiveControl = e_hn
  BorderStyle = bsDialog
  Caption = #3588#3657#3609#3627#3634
  ClientHeight = 351
  ClientWidth = 625
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 625
    Height = 351
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    LookAndFeel.NativeStyle = False
    TabOrder = 0
    ClientRectBottom = 351
    ClientRectRight = 625
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 625
        Height = 60
        ActivePage = cxTabSheet2
        Align = alTop
        HideTabs = True
        TabOrder = 0
        ClientRectBottom = 60
        ClientRectRight = 625
        ClientRectTop = 0
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          ExplicitLeft = 2
          ExplicitTop = 2
          ExplicitWidth = 619
          ExplicitHeight = 54
          object Label1: TLabel
            Left = 13
            Top = 13
            Width = 22
            Height = 13
            Alignment = taRightJustify
            Caption = 'HN :'
            Transparent = True
          end
          object Label2: TLabel
            Left = 130
            Top = 13
            Width = 19
            Height = 13
            Alignment = taRightJustify
            Caption = #3594#3639#3656#3629' :'
            Transparent = True
          end
          object e_hn: TcxTextEdit
            Left = 39
            Top = 10
            Properties.MaxLength = 10
            TabOrder = 0
            Width = 83
          end
          object e_name: TcxTextEdit
            Left = 153
            Top = 10
            Properties.MaxLength = 10
            TabOrder = 1
            Width = 216
          end
          object cxButton1: TcxButton
            Left = 380
            Top = 10
            Width = 75
            Height = 21
            Caption = #3588#3657#3609#3627#3634
            TabOrder = 2
            OnClick = cxButton1Click
          end
          object b_ok: TcxButton
            Left = 457
            Top = 10
            Width = 75
            Height = 21
            Caption = #3605#3585#3621#3591
            Glyph.Data = {
              DE010000424DDE01000000000000760000002800000024000000120000000100
              0400000000006801000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              3333333333333333333333330000333333333333333333333333F33333333333
              00003333344333333333333333388F3333333333000033334224333333333333
              338338F3333333330000333422224333333333333833338F3333333300003342
              222224333333333383333338F3333333000034222A22224333333338F338F333
              8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
              33333338F83338F338F33333000033A33333A222433333338333338F338F3333
              0000333333333A222433333333333338F338F33300003333333333A222433333
              333333338F338F33000033333333333A222433333333333338F338F300003333
              33333333A222433333333333338F338F00003333333333333A22433333333333
              3338F38F000033333333333333A223333333333333338F830000333333333333
              333A333333333333333338330000333333333333333333333333333333333333
              0000}
            ModalResult = 1
            NumGlyphs = 2
            TabOrder = 3
          end
          object b_cancel: TcxButton
            Left = 457
            Top = 33
            Width = 75
            Height = 21
            Cancel = True
            Caption = #3618#3585#3648#3621#3636#3585
            Glyph.Data = {
              DE010000424DDE01000000000000760000002800000024000000120000000100
              0400000000006801000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333333333333333333333000033338833333333333333333F333333333333
              0000333911833333983333333388F333333F3333000033391118333911833333
              38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
              911118111118333338F3338F833338F3000033333911111111833333338F3338
              3333F8330000333333911111183333333338F333333F83330000333333311111
              8333333333338F3333383333000033333339111183333333333338F333833333
              00003333339111118333333333333833338F3333000033333911181118333333
              33338333338F333300003333911183911183333333383338F338F33300003333
              9118333911183333338F33838F338F33000033333913333391113333338FF833
              38F338F300003333333333333919333333388333338FFF830000333333333333
              3333333333333333333888330000333333333333333333333333333333333333
              0000}
            ModalResult = 2
            NumGlyphs = 2
            TabOrder = 4
          end
        end
      end
      object g_search: TcxGrid
        Left = 0
        Top = 60
        Width = 625
        Height = 291
        Align = alClient
        TabOrder = 1
        object g_searchDBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = g_searchDBTableView1CellDblClick
          DataController.DataSource = frmExtra.ds_search
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.InvertSelect = False
          OptionsSelection.UnselectFocusedRecordOnExit = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object g_searchDBTableView1Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'op_hn'
            HeaderAlignmentHorz = taCenter
            Width = 99
          end
          object g_searchDBTableView1Column2: TcxGridDBColumn
            Caption = #3594#3639#3656#3629
            DataBinding.FieldName = 'op_name'
            HeaderAlignmentHorz = taCenter
            Width = 190
          end
          object g_searchDBTableView1Column3: TcxGridDBColumn
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 250
            IsCaptionAssigned = True
          end
          object g_searchDBTableView1Column4: TcxGridDBColumn
            Caption = #3626#3606#3634#3609#3632
            DataBinding.FieldName = 'fn_sts'
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
        end
        object g_searchLevel1: TcxGridLevel
          GridView = g_searchDBTableView1
        end
      end
    end
  end
end
