object FrmSearchICQ109: TFrmSearchICQ109
  Left = 299
  Top = 251
  ActiveControl = e_search
  BorderStyle = bsDialog
  Caption = #3588#3657#3609#3627#3634#3586#3657#3629#3617#3641#3621' ICQ9-10'
  ClientHeight = 228
  ClientWidth = 483
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  Scaled = False
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 483
    Height = 228
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    LookAndFeel.NativeStyle = False
    TabOrder = 0
    ClientRectBottom = 227
    ClientRectLeft = 1
    ClientRectRight = 482
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 8
        Top = 11
        Width = 52
        Height = 13
        Caption = #3588#3657#3609#3627#3634#3605#3634#3617' :'
        Transparent = True
      end
      object e_search: TcxTextEdit
        Left = 168
        Top = 8
        TabOrder = 0
        OnKeyDown = e_searchKeyDown
        Width = 186
      end
      object b_search: TcxButton
        Left = 359
        Top = 7
        Width = 102
        Height = 23
        Caption = #3588#3657#3609#3627#3634' (Enter)'
        TabOrder = 1
        OnClick = b_searchClick
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 37
        Width = 481
        Height = 189
        Align = alBottom
        TabOrder = 2
        LookAndFeel.NativeStyle = False
        object cxGrid1DBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = cxGrid1DBTableView1CellDblClick
          DataController.DataSource = ds_icd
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
          OptionsSelection.CellSelect = False
          OptionsView.GroupByBox = False
          object cxGrid1DBTableView1Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'pb_icd_cd'
            HeaderAlignmentHorz = taCenter
            Width = 107
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            DataBinding.FieldName = 'pb_icd_des'
            HeaderAlignmentHorz = taCenter
            Width = 233
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object cb_select: TcxComboBox
        Left = 63
        Top = 8
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          #3619#3627#3633#3626
          #3588#3635#3629#3608#3636#3610#3634#3618)
        TabOrder = 3
        Text = #3619#3627#3633#3626
        Width = 96
      end
    end
  end
  object cds_icd: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 242
    Top = 58
  end
  object ds_icd: TDataSource
    DataSet = cds_icd
    Left = 188
    Top = 59
  end
end
