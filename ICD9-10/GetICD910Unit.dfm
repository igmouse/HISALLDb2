object GetICD910Frm: TGetICD910Frm
  Left = 360
  Top = 31
  ActiveControl = e_local_hn
  Caption = #3610#3633#3609#3607#3638#3585' ICD 9, 10 '#3612#3641#3657#3611#3656#3623#3618#3609#3629#3585
  ClientHeight = 630
  ClientWidth = 864
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Scaled = False
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 864
    Height = 610
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    TabOrder = 0
    ExplicitWidth = 110
    ClientRectBottom = 610
    ClientRectRight = 864
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 2
      ExplicitTop = 2
      ExplicitWidth = 104
      ExplicitHeight = 604
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 864
        Height = 60
        ActivePage = cxTabSheet2
        Align = alTop
        HideTabs = True
        TabOrder = 0
        ExplicitWidth = 104
        ClientRectBottom = 60
        ClientRectRight = 864
        ClientRectTop = 0
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          ExplicitLeft = 2
          ExplicitTop = 2
          ExplicitWidth = 98
          ExplicitHeight = 54
          object Label1: TLabel
            Left = 148
            Top = 37
            Width = 30
            Height = 13
            Alignment = taRightJustify
            Caption = 'GHN :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object Label2: TLabel
            Left = 268
            Top = 36
            Width = 38
            Height = 13
            Alignment = taRightJustify
            Caption = #3594#3639#3656#3629#3626#3585#3640#3621' :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object Label3: TLabel
            Left = 35
            Top = 37
            Width = 28
            Height = 13
            Alignment = taRightJustify
            Caption = 'LHN :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object Label16: TLabel
            Left = 339
            Top = 11
            Width = 21
            Height = 13
            Alignment = taRightJustify
            Caption = 'AN :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object Label15: TLabel
            Left = 5
            Top = 11
            Width = 59
            Height = 13
            Alignment = taRightJustify
            Caption = 'Begin Date :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object Label17: TLabel
            Left = 178
            Top = 11
            Width = 51
            Height = 13
            Alignment = taRightJustify
            Caption = 'End Date :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object e_hn: TcxTextEdit
            Left = 180
            Top = 33
            ParentFont = False
            Properties.MaxLength = 10
            StyleDisabled.BorderColor = clGray
            StyleDisabled.Color = clSkyBlue
            StyleDisabled.TextColor = clBlack
            TabOrder = 3
            Width = 81
          end
          object e_ptname: TcxTextEdit
            Left = 308
            Top = 33
            Enabled = False
            ParentFont = False
            StyleDisabled.BorderColor = clGray
            StyleDisabled.Color = 16244682
            StyleDisabled.TextColor = clBlack
            TabOrder = 4
            Text = 'e_ptname'
            Width = 215
          end
          object e_local_hn: TcxTextEdit
            Left = 65
            Top = 33
            ParentFont = False
            Properties.MaxLength = 10
            StyleDisabled.BorderColor = clGray
            StyleDisabled.Color = clSkyBlue
            StyleDisabled.TextColor = clBlack
            TabOrder = 2
            OnKeyDown = e_local_hnKeyDown
            Width = 78
          end
          object e_an: TcxTextEdit
            Left = 362
            Top = 8
            Enabled = False
            ParentFont = False
            StyleDisabled.BorderColor = clGray
            StyleDisabled.Color = clSkyBlue
            StyleDisabled.TextColor = clBlack
            TabOrder = 5
            Width = 155
          end
          object de_begindate: TcxDateEdit
            Left = 65
            Top = 8
            Properties.SaveTime = False
            Properties.ShowTime = False
            TabOrder = 0
            Width = 98
          end
          object de_enddate: TcxDateEdit
            Left = 231
            Top = 8
            Properties.SaveTime = False
            Properties.ShowTime = False
            TabOrder = 1
            Width = 98
          end
        end
      end
      object cxPageControl7: TcxPageControl
        Left = 0
        Top = 60
        Width = 864
        Height = 550
        ActivePage = cxTabSheet6
        Align = alClient
        HideTabs = True
        TabOrder = 1
        ExplicitWidth = 104
        ExplicitHeight = 544
        ClientRectBottom = 550
        ClientRectRight = 864
        ClientRectTop = 0
        object cxTabSheet6: TcxTabSheet
          Caption = 'cxTabSheet6'
          ImageIndex = 0
          ExplicitLeft = 2
          ExplicitTop = 2
          ExplicitWidth = 98
          ExplicitHeight = 538
          object cxPageControl3: TcxPageControl
            Left = 347
            Top = 0
            Width = 517
            Height = 550
            ActivePage = ts_icd10
            Align = alClient
            LookAndFeel.NativeStyle = False
            Style = 8
            TabOrder = 0
            ExplicitWidth = 495
            ExplicitHeight = 538
            ClientRectBottom = 550
            ClientRectRight = 517
            ClientRectTop = 24
            object ts_icd10: TcxTabSheet
              Caption = #3610#3633#3609#3607#3638#3585' ICD 10'
              ImageIndex = 1
              ExplicitWidth = 495
              ExplicitHeight = 514
              object g_icd10_detail: TcxGrid
                Left = 0
                Top = 222
                Width = 517
                Height = 304
                Align = alClient
                TabOrder = 1
                ExplicitWidth = 495
                ExplicitHeight = 292
                object cxGridDBTableView1: TcxGridDBTableView
                  NavigatorButtons.ConfirmDelete = False
                  DataController.DataSource = ds_icd10d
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
                  object cxGridDBTableView1Column3: TcxGridDBColumn
                    Caption = #3626#3606#3634#3609#3632
                    DataBinding.FieldName = 'pb_icd10_disease'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.KeyFieldNames = 'pb_rec_cd'
                    Properties.ListColumns = <
                      item
                        FieldName = 'pb_rec_des'
                      end>
                    Visible = False
                    GroupIndex = 0
                    HeaderAlignmentHorz = taCenter
                    Width = 130
                  end
                  object cxGridDBTableView1Column1: TcxGridDBColumn
                    Caption = #3619#3627#3633#3626
                    DataBinding.FieldName = 'pb_icd10_cd'
                    HeaderAlignmentHorz = taCenter
                    Width = 105
                  end
                  object cxGridDBTableView1Column2: TcxGridDBColumn
                    Caption = #3650#3619#3588#3619#3629#3591
                    DataBinding.FieldName = 'pb_icd10_cd'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.KeyFieldNames = 'pb_icd10_cd'
                    Properties.ListColumns = <
                      item
                        FieldName = 'pb_icd10_des'
                      end>
                    Properties.ListSource = dm_master.ds_pbm_icd10
                    HeaderAlignmentHorz = taCenter
                    Width = 396
                  end
                end
                object cxGridLevel1: TcxGridLevel
                  GridView = cxGridDBTableView1
                end
              end
              object cxPageControl6: TcxPageControl
                Left = 0
                Top = 0
                Width = 517
                Height = 109
                ActivePage = ts_head
                Align = alTop
                HideTabs = True
                TabOrder = 0
                ExplicitWidth = 495
                ClientRectBottom = 109
                ClientRectRight = 517
                ClientRectTop = 0
                object ts_head: TcxTabSheet
                  Caption = 'ts_head'
                  ImageIndex = 0
                  ExplicitLeft = 2
                  ExplicitTop = 2
                  ExplicitWidth = 489
                  ExplicitHeight = 103
                  object Label4: TLabel
                    Tag = 1
                    Left = 51
                    Top = 78
                    Width = 63
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3619#3627#3633#3626#3650#3619#3588#3627#3621#3633#3585' :'
                    Transparent = True
                  end
                  object Label7: TLabel
                    Tag = 1
                    Left = 45
                    Top = 32
                    Width = 69
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3649#3614#3607#3618#3660#3612#3641#3657#3619#3633#3585#3625#3634' :'
                    Transparent = True
                  end
                  object Label75: TLabel
                    Tag = 1
                    Left = 87
                    Top = 8
                    Width = 27
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3623#3633#3609#3607#3637#3656' :'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = []
                    ParentFont = False
                    Transparent = True
                  end
                  object Label13: TLabel
                    Left = 0
                    Top = 47
                    Width = 680
                    Height = 30
                    Alignment = taCenter
                    AutoSize = False
                    Caption = #3650#3619#3588#3627#3621#3633#3585
                    Font.Charset = THAI_CHARSET
                    Font.Color = clRed
                    Font.Height = -24
                    Font.Name = 'Angsana New'
                    Font.Style = [fsBold, fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object e_dr_des: TcxTextEdit
                    Tag = 1
                    Left = 199
                    Top = 28
                    TabStop = False
                    Properties.ReadOnly = True
                    Style.Color = 16244682
                    StyleDisabled.Color = 16244682
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 0
                    Width = 373
                  end
                  object e_dpx_des: TcxTextEdit
                    Tag = 1
                    Left = 199
                    Top = 74
                    TabStop = False
                    Properties.ReadOnly = True
                    Style.Color = 16244682
                    StyleDisabled.Color = 16244682
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 1
                    Width = 373
                  end
                  object cxDBDateEdit1: TcxDBDateEdit
                    Left = 116
                    Top = 5
                    DataBinding.DataField = 'TRN_DATE'
                    DataBinding.DataSource = ds_icd10h
                    TabOrder = 2
                    OnKeyDown = cxDBDateEdit1KeyDown
                    Width = 113
                  end
                  object HisDBButtonEdit1: THisDBButtonEdit
                    Left = 116
                    Top = 28
                    HISProperties.DataSource = dm_master.ds_dr
                    HISProperties.Lookup = e_dr_des
                    HISProperties.FieldsName = 'em_cd;em_des'
                    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3594#3639#3656#3629#3627#3617#3629'"'
                    HISProperties.FieldsEngCaption = '"Code";"DR Name"'
                    HISProperties.ReturnValue = 'em_cd'
                    HISProperties.FieldsHeaderWidth = '60;300'
                    HISProperties.DropDownWidth = 395
                    HISProperties.DropDownHeight = 195
                    HISProperties.PrimaryKeyValue = 'em_cd'
                    HISProperties.PrimaryKey = 'em_cd'
                    HISProperties.NextEnter = True
                    HISProperties.LookupField = 'em_des'
                    HISProperties.DefaultSearch = 1
                    DataBinding.DataField = 'dr_cd'
                    DataBinding.DataSource = ds_icd10h
                    Properties.Buttons = <
                      item
                        Default = True
                        Kind = bkEllipsis
                      end>
                    Properties.ClickKey = 40
                    TabOrder = 3
                    Width = 82
                  end
                  object HisDBButtonEdit2: THisDBButtonEdit
                    Left = 116
                    Top = 74
                    HISProperties.DataSource = dm_master.ds_pbm_icd10
                    HISProperties.Lookup = e_dpx_des
                    HISProperties.FieldsName = 'pb_icd10_cd;pb_icd10_des'
                    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
                    HISProperties.FieldsEngCaption = 'Code;Desception'
                    HISProperties.ReturnValue = 'pb_icd10_cd'
                    HISProperties.FieldsHeaderWidth = '60;300'
                    HISProperties.DropDownWidth = 395
                    HISProperties.DropDownHeight = 195
                    HISProperties.PrimaryKeyValue = 'pb_icd10_cd'
                    HISProperties.PrimaryKey = 'pb_icd10_cd'
                    HISProperties.NextEnter = True
                    HISProperties.LookupField = 'pb_icd10_des'
                    HISProperties.DefaultSearch = 1
                    DataBinding.DataField = 'pb_icd10_cd'
                    DataBinding.DataSource = ds_icd10h
                    Properties.Buttons = <
                      item
                        Default = True
                        Kind = bkEllipsis
                      end>
                    Properties.ClickKey = 40
                    TabOrder = 4
                    OnKeyDown = HisDBButtonEdit2KeyDown
                    Width = 82
                  end
                end
              end
              object cxPageControl8: TcxPageControl
                Left = 0
                Top = 109
                Width = 517
                Height = 113
                ActivePage = cxTabSheet3
                Align = alTop
                HideTabs = True
                TabOrder = 2
                ExplicitWidth = 495
                ClientRectBottom = 113
                ClientRectRight = 517
                ClientRectTop = 0
                object cxTabSheet3: TcxTabSheet
                  Caption = 'cxTabSheet3'
                  ImageIndex = 0
                  ExplicitLeft = 2
                  ExplicitTop = 2
                  ExplicitWidth = 489
                  ExplicitHeight = 107
                  object Label14: TLabel
                    Left = 6
                    Top = -1
                    Width = 673
                    Height = 33
                    Alignment = taCenter
                    AutoSize = False
                    Caption = #3650#3619#3588#3619#3629#3591
                    Font.Charset = THAI_CHARSET
                    Font.Color = clRed
                    Font.Height = -24
                    Font.Name = 'Angsana New'
                    Font.Style = [fsBold, fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object Label6: TLabel
                    Tag = 2
                    Left = 20
                    Top = 31
                    Width = 43
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3619#3627#3633#3626#3650#3619#3588' :'
                    Transparent = True
                  end
                  object Label5: TLabel
                    Tag = 2
                    Left = 26
                    Top = 54
                    Width = 37
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3626#3606#3634#3609#3632' :'
                    Transparent = True
                  end
                  object b_edit: TcxButton
                    Tag = 1
                    Left = 143
                    Top = 79
                    Width = 75
                    Height = 24
                    Action = DataSetEdit1
                    TabOrder = 0
                  end
                  object b_add: TcxButton
                    Tag = 1
                    Left = 67
                    Top = 79
                    Width = 75
                    Height = 24
                    Action = DataSetInsert1
                    TabOrder = 1
                  end
                  object b_del: TcxButton
                    Tag = 1
                    Left = 297
                    Top = 78
                    Width = 75
                    Height = 25
                    Action = DataSetDelete1
                    TabOrder = 2
                  end
                  object b_saveall: TcxButton
                    Tag = 1
                    Left = 514
                    Top = 76
                    Width = 91
                    Height = 24
                    Caption = #3610#3633#3609#3607#3638#3585#3607#3633#3657#3591#3627#3617#3604
                    TabOrder = 3
                    OnClick = b_saveallClick
                  end
                  object b_post: TcxButton
                    Tag = 1
                    Left = 372
                    Top = 78
                    Width = 75
                    Height = 25
                    Caption = #3610#3633#3609#3607#3638#3585
                    TabOrder = 4
                  end
                  object b_cancel: TcxButton
                    Tag = 1
                    Left = 220
                    Top = 78
                    Width = 75
                    Height = 25
                    Action = DataSetCancel1
                    TabOrder = 6
                  end
                  object b_close1: TcxButton
                    Tag = 1
                    Left = 608
                    Top = 75
                    Width = 66
                    Height = 25
                    Caption = #3611#3636#3604
                    TabOrder = 7
                    OnClick = b_close1Click
                  end
                  object e_icd10_des: TcxTextEdit
                    Tag = 1
                    Left = 149
                    Top = 27
                    TabStop = False
                    Properties.ReadOnly = True
                    Style.Color = 16244682
                    StyleDisabled.Color = 16244682
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 5
                    Width = 371
                  end
                  object HisDBButtonEdit3: THisDBButtonEdit
                    Left = 66
                    Top = 27
                    HISProperties.DataSource = dm_master.ds_pbm_icd10
                    HISProperties.Lookup = e_icd10_des
                    HISProperties.FieldsName = 'pb_icd10_cd;pb_icd10_des'
                    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
                    HISProperties.FieldsEngCaption = 'Code;Desception'
                    HISProperties.ReturnValue = 'pb_icd10_cd'
                    HISProperties.FieldsHeaderWidth = '60;300'
                    HISProperties.DropDownWidth = 395
                    HISProperties.DropDownHeight = 195
                    HISProperties.PrimaryKeyValue = 'pb_icd10_cd'
                    HISProperties.PrimaryKey = 'pb_icd10_cd'
                    HISProperties.NextEnter = True
                    HISProperties.LookupField = 'pb_icd10_des'
                    HISProperties.DefaultSearch = 1
                    DataBinding.DataField = 'pb_icd10_cd'
                    DataBinding.DataSource = ds_icd10d
                    Properties.Buttons = <
                      item
                        Default = True
                        Kind = bkEllipsis
                      end>
                    Properties.ClickKey = 40
                    TabOrder = 8
                    Width = 82
                  end
                  object cxDBTextEdit1: TcxDBTextEdit
                    Left = 66
                    Top = 51
                    DataBinding.DataField = 'pb_icd10_disease'
                    DataBinding.DataSource = ds_icd10d
                    TabOrder = 9
                    OnKeyDown = cxDBTextEdit1KeyDown
                    Width = 82
                  end
                end
              end
            end
            object ts_icd9: TcxTabSheet
              Caption = #3610#3633#3609#3607#3638#3585' ICD 9 CM'
              ImageIndex = 0
              ExplicitTop = 0
              ExplicitWidth = 0
              ExplicitHeight = 0
              object cxGrid1: TcxGrid
                Left = 0
                Top = 0
                Width = 495
                Height = 333
                Align = alClient
                TabOrder = 0
                object cxGrid1DBTableView1: TcxGridDBTableView
                  NavigatorButtons.ConfirmDelete = False
                  DataController.DataSource = ds_icd9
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
                  object cxGrid1DBTableView1Column1: TcxGridDBColumn
                    Caption = #3623#3633#3609#3607#3637#3656#3607#3635#3585#3634#3619#3619#3633#3585#3625#3634
                    DataBinding.FieldName = 'TRN_DATE'
                    HeaderAlignmentHorz = taCenter
                    Width = 82
                  end
                  object cxGrid1DBTableView1Column2: TcxGridDBColumn
                    Caption = #3619#3627#3633#3626#3585#3634#3619#3619#3633#3585#3625#3634
                    DataBinding.FieldName = 'PB_ICD9_CD'
                    HeaderAlignmentHorz = taCenter
                    Width = 87
                  end
                  object cxGrid1DBTableView1Column3: TcxGridDBColumn
                    Caption = #3585#3634#3619#3619#3633#3585#3625#3634
                    DataBinding.FieldName = 'PB_ICD9_CD'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.KeyFieldNames = 'pb_icd9_cd'
                    Properties.ListColumns = <
                      item
                        FieldName = 'pb_icd9_des'
                      end>
                    HeaderAlignmentHorz = taCenter
                    Width = 268
                  end
                  object cxGrid1DBTableView1Column4: TcxGridDBColumn
                    Caption = #3649#3614#3607#3618#3660#3612#3641#3657#3619#3633#3585#3625#3634
                    DataBinding.FieldName = 'DR_CD'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.KeyFieldNames = 'em_cd'
                    Properties.ListColumns = <
                      item
                        FieldName = 'dr_name'
                      end>
                    HeaderAlignmentHorz = taCenter
                    Width = 181
                  end
                  object cxGrid1DBTableView1Column5: TcxGridDBColumn
                    Caption = #3627#3617#3634#3618#3648#3627#3605#3640
                    DataBinding.FieldName = 'PB_ICD9_MEMO'
                    HeaderAlignmentHorz = taCenter
                    Width = 313
                  end
                end
                object cxGrid1Level1: TcxGridLevel
                  GridView = cxGrid1DBTableView1
                end
              end
              object cxPageControl4: TcxPageControl
                Left = 0
                Top = 333
                Width = 495
                Height = 181
                ActivePage = ts_icd9s
                Align = alBottom
                HideTabs = True
                TabOrder = 1
                ClientRectBottom = 181
                ClientRectRight = 495
                ClientRectTop = 0
                object ts_icd9s: TcxTabSheet
                  Caption = 'ts_icd9s'
                  ImageIndex = 0
                  ExplicitLeft = 0
                  ExplicitTop = 0
                  ExplicitWidth = 0
                  ExplicitHeight = 0
                  object Label9: TLabel
                    Tag = 1
                    Left = 54
                    Top = 34
                    Width = 69
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3619#3627#3633#3626#3585#3634#3619#3619#3633#3585#3625#3634' :'
                    Transparent = True
                  end
                  object Label10: TLabel
                    Tag = 1
                    Left = 54
                    Top = 58
                    Width = 69
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3649#3614#3607#3618#3660#3612#3641#3657#3619#3633#3585#3625#3634' :'
                    Transparent = True
                  end
                  object Label11: TLabel
                    Tag = 1
                    Left = 40
                    Top = 11
                    Width = 83
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3623#3633#3609#3607#3637#3656#3607#3635#3585#3634#3619#3619#3633#3585#3625#3634' :'
                    Transparent = True
                  end
                  object Label12: TLabel
                    Tag = 1
                    Left = 71
                    Top = 82
                    Width = 51
                    Height = 13
                    Alignment = taRightJustify
                    Caption = #3627#3617#3634#3618#3648#3627#3605#3640' :'
                    Transparent = True
                  end
                  object b_add3: TcxButton
                    Tag = 1
                    Left = 126
                    Top = 148
                    Width = 75
                    Height = 25
                    Action = DataSetInsert3
                    TabOrder = 4
                  end
                  object b_edit3: TcxButton
                    Tag = 1
                    Left = 203
                    Top = 148
                    Width = 75
                    Height = 25
                    Action = DataSetEdit3
                    TabOrder = 5
                  end
                  object b_cancel3: TcxButton
                    Tag = 1
                    Left = 280
                    Top = 148
                    Width = 75
                    Height = 25
                    Action = DataSetCancel3
                    TabOrder = 6
                  end
                  object b_delete3: TcxButton
                    Tag = 1
                    Left = 357
                    Top = 148
                    Width = 75
                    Height = 25
                    Action = DataSetDelete3
                    TabOrder = 7
                  end
                  object b_post3: TcxButton
                    Tag = 1
                    Left = 434
                    Top = 148
                    Width = 75
                    Height = 25
                    Action = DataSetPost3
                    TabOrder = 8
                  end
                  object de_icd9_date: TcxDBDateEdit
                    Left = 126
                    Top = 8
                    DataBinding.DataField = 'TRN_DATE'
                    DataBinding.DataSource = ds_icd9
                    StyleDisabled.Color = clSkyBlue
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 0
                    Width = 121
                  end
                  object mm_note: TcxDBMemo
                    Left = 126
                    Top = 79
                    DataBinding.DataField = 'PB_ICD9_MEMO'
                    DataBinding.DataSource = ds_icd9
                    StyleDisabled.Color = clSkyBlue
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 3
                    Height = 63
                    Width = 489
                  end
                  object cxButton1: TcxButton
                    Tag = 1
                    Left = 511
                    Top = 148
                    Width = 93
                    Height = 25
                    Caption = #3610#3633#3609#3607#3638#3585#3607#3633#3657#3591#3627#3617#3604
                    TabOrder = 11
                    OnClick = cxButton1Click
                  end
                  object b_close: TcxButton
                    Tag = 1
                    Left = 617
                    Top = 147
                    Width = 66
                    Height = 25
                    Caption = #3611#3636#3604
                    TabOrder = 12
                    OnClick = b_closeClick
                  end
                  object be_icd9_cd: THisDBButtonEdit
                    Left = 126
                    Top = 32
                    HISProperties.siLangLink = siLang1
                    HISProperties.FieldsName = 'pb_icd9_cd;pb_icd9_des'
                    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
                    HISProperties.FieldsEngCaption = '"Code";"Description"'
                    HISProperties.ReturnValue = 'pb_icd9_cd'
                    HISProperties.FieldsHeaderWidth = '80;300'
                    HISProperties.DropDownWidth = 395
                    HISProperties.DropDownHeight = 195
                    HISProperties.PrimaryKey = 'pb_icd9_cd'
                    HISProperties.NextEnter = True
                    HISProperties.DefaultSearch = 0
                    DataBinding.DataField = 'PB_ICD9_CD'
                    DataBinding.DataSource = ds_icd9
                    Properties.Buttons = <
                      item
                        Default = True
                      end>
                    Properties.ClickKey = 40
                    StyleDisabled.Color = clSkyBlue
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 1
                    Width = 121
                  end
                  object be_icd9_dr_cd: THisDBButtonEdit
                    Left = 126
                    Top = 56
                    HISProperties.siLangLink = siLang1
                    HISProperties.FieldsName = 'em_cd;dr_name'
                    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3594#3639#3656#3629#3649#3614#3607#3618#3660'"'
                    HISProperties.FieldsEngCaption = '"Code";"Doctor name"'
                    HISProperties.ReturnValue = 'em_cd'
                    HISProperties.FieldsHeaderWidth = '80;300'
                    HISProperties.DropDownWidth = 395
                    HISProperties.DropDownHeight = 195
                    HISProperties.PrimaryKey = 'em_cd'
                    HISProperties.NextEnter = True
                    HISProperties.DefaultSearch = 0
                    DataBinding.DataField = 'DR_CD'
                    DataBinding.DataSource = ds_icd9
                    Properties.Buttons = <
                      item
                        Default = True
                      end>
                    Properties.ClickKey = 40
                    StyleDisabled.Color = clSkyBlue
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 2
                    Width = 121
                  end
                  object be_lup_icd9_des: TcxTextEdit
                    Tag = 1
                    Left = 249
                    Top = 32
                    Enabled = False
                    TabOrder = 9
                    Text = 'be_lup_icd9_des'
                    Width = 366
                  end
                  object be_lup_icd9_dr_des: TcxTextEdit
                    Tag = 1
                    Left = 249
                    Top = 56
                    Enabled = False
                    TabOrder = 10
                    Text = 'be_lup_icd9_dr_des'
                    Width = 366
                  end
                end
              end
            end
          end
          object g_asgn: TcxGrid
            Left = 0
            Top = 0
            Width = 339
            Height = 550
            Align = alLeft
            TabOrder = 1
            ExplicitHeight = 538
            object g_asgnDBTableView1: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              OnCellDblClick = g_asgnDBTableView1CellDblClick
              DataController.DataSource = ds_asgn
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
              object g_asgnDBTableView1Column4: TcxGridDBColumn
                Caption = #3648#3621#3586#3607#3637#3656' VN'
                DataBinding.FieldName = 'op_vt_no'
                HeaderAlignmentHorz = taCenter
                Width = 49
              end
              object g_asgnDBTableView1Column5: TcxGridDBColumn
                Caption = #3623#3633#3609#3607#3637#3656' VN'
                DataBinding.FieldName = 'op_vt_date'
                HeaderAlignmentHorz = taCenter
                Width = 94
              end
              object g_asgnDBTableView1Column1: TcxGridDBColumn
                Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
                DataBinding.FieldName = 'op_asgn_no'
                HeaderAlignmentHorz = taCenter
                Width = 57
              end
              object g_asgnDBTableView1Column2: TcxGridDBColumn
                Caption = #3623#3633#3609#3607#3637#3656#3651#3610#3618#3634
                DataBinding.FieldName = 'op_asgn_date'
                HeaderAlignmentHorz = taCenter
                Width = 103
              end
            end
            object g_asgnLevel1: TcxGridLevel
              GridView = g_asgnDBTableView1
            end
          end
          object cxSplitter1: TcxSplitter
            Left = 339
            Top = 0
            Width = 8
            Height = 550
            HotZoneClassName = 'TcxXPTaskBarStyle'
            Control = g_asgn
            ExplicitHeight = 538
          end
          object DBGrid1: TDBGrid
            Left = 16
            Top = 262
            Width = 320
            Height = 120
            DataSource = ds_icd10h
            TabOrder = 3
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
          end
          object DBGrid2: TDBGrid
            Left = 16
            Top = 390
            Width = 320
            Height = 120
            DataSource = ds_icd10d
            TabOrder = 4
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
          end
        end
      end
    end
  end
  object dxStatusBar1: TdxStatusBar
    Left = 0
    Top = 610
    Width = 864
    Height = 20
    Panels = <>
    PaintStyle = stpsOffice11
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ExplicitTop = -20
    ExplicitWidth = 110
  end
  object cds_icd10h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    BeforePost = cds_icd10hBeforePost
    Left = 263
    Top = 65
  end
  object cds_icd9: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    BeforePost = cds_icd9BeforePost
    Left = 376
    Top = 402
  end
  object ApplicationEvents1: TApplicationEvents
    OnDeactivate = ApplicationEvents1Deactivate
    Left = 584
    Top = 4
  end
  object cds_asgn: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_asgnAfterScroll
    Left = 76
    Top = 136
  end
  object ds_asgn: TDataSource
    DataSet = cds_asgn
    Left = 164
    Top = 139
  end
  object cds_icd10d: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = cds_icd10dBeforePost
    Left = 263
    Top = 113
  end
  object ds_icd10h: TDataSource
    DataSet = cds_icd10h
    Left = 324
    Top = 67
  end
  object ds_icd10d: TDataSource
    DataSet = cds_icd10d
    Left = 322
    Top = 114
  end
  object al_dataset: TActionList
    Left = 514
    Top = 328
    object DataSetInsert1: TDataSetInsert
      Category = 'Dataset'
      Caption = #3648#3614#3636#3656#3617
      DataSource = ds_icd10d
    end
    object DataSetDelete1: TDataSetDelete
      Category = 'Dataset'
      Caption = #3621#3610
      DataSource = ds_icd10d
    end
    object DataSetEdit1: TDataSetEdit
      Category = 'Dataset'
      Caption = #3649#3585#3657#3652#3586
      DataSource = ds_icd10d
    end
    object DataSetPost1: TDataSetPost
      Category = 'Dataset'
      Caption = #3618#3639#3609#3618#3633#3609
      DataSource = ds_icd10d
    end
    object DataSetCancel1: TDataSetCancel
      Category = 'Dataset'
      Caption = #3618#3585#3648#3621#3636#3585
      DataSource = ds_icd10d
    end
  end
  object ActionList2: TActionList
    Left = 622
    Top = 405
  end
  object ds_icd9: TDataSource
    DataSet = cds_icd9
    Left = 460
    Top = 401
  end
  object cds_asgn_icd9: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 79
    Top = 323
  end
  object ds_asgn_icd9: TDataSource
    DataSet = cds_asgn_icd9
    Left = 164
    Top = 320
  end
  object at_dataset_icd9: TActionList
    Left = 716
    Top = 338
    object DataSetInsert3: TDataSetInsert
      Tag = 1
      Category = 'Dataset'
      Caption = #3648#3614#3636#3656#3617
      OnExecute = DataSetInsert3Execute
      DataSource = ds_icd9
    end
    object DataSetDelete3: TDataSetDelete
      Tag = 1
      Category = 'Dataset'
      Caption = #3621#3610
      OnExecute = DataSetDelete3Execute
      DataSource = ds_icd9
    end
    object DataSetEdit3: TDataSetEdit
      Tag = 1
      Category = 'Dataset'
      Caption = #3649#3585#3657#3652#3586
      OnExecute = DataSetEdit3Execute
      DataSource = ds_icd9
    end
    object DataSetPost3: TDataSetPost
      Tag = 1
      Category = 'Dataset'
      Caption = #3610#3633#3609#3607#3638#3585
      OnExecute = DataSetPost3Execute
      DataSource = ds_icd9
    end
    object DataSetCancel3: TDataSetCancel
      Tag = 1
      Category = 'Dataset'
      Caption = #3618#3585#3648#3621#3636#3585
      OnExecute = DataSetCancel3Execute
      DataSource = ds_icd9
    end
  end
  object siLang1: TsiLang
    Version = '6.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDelim = 1
    LangNames.Strings = (
      'Thai'
      'English')
    Language = 'Thai'
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields')
    Left = 282
    Top = 247
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A00540047006500740049004300440039003100300046007200
      6D0001001A0E310E190E170E360E010E2000490043004400200039002C002000
      3100300020001C0E390E490E1B0E480E270E220E190E2D0E010E010049004300
      440039002C002000490043004400310030002000440065007300630072006900
      7000740069006F006E00200078007800780001000D000A0062005F0063006C00
      6F007300650001001B0E340E140E010043006C006F007300650001000D000A00
      6300780042007500740074006F006E00310001001A0E310E190E170E360E010E
      170E310E490E070E2B0E210E140E0100530061007600650001000D000A006300
      780047007200690064003100440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0031000100270E310E190E170E350E480E
      170E330E010E320E230E230E310E010E290E320E010056004E00200044006100
      7400650001000D000A0063007800470072006900640031004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0032000100
      230E2B0E310E2A0E010E320E230E230E310E010E290E320E0100490043004400
      3900200043006F006400650001000D000A006300780047007200690064003100
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0033000100010E320E230E230E310E010E290E320E0100490043004400
      3900200043004D0001000D000A00630078004700720069006400310044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      34000100410E1E0E170E220E4C0E1C0E390E490E230E310E010E290E320E0100
      50004E00200044006F00630074006F00720001000D000A006300780047007200
      690064003100440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E00350001002B0E210E320E220E400E2B0E150E380E0100
      4E006F0074006500730001000D000A0063007800470072006900640031004C00
      6500760065006C0031000100010001000D000A00630078004700720069006400
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0031000100230E2B0E310E2A0E010043006F006400650001000D000A00
      630078004700720069006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0032000100420E230E040E230E2D0E070E
      010044006900610067006E006F00730069007300320001000D000A0063007800
      4700720069006400440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E00330001002A0E160E320E190E300E010044006900
      610067006E006F0073006900730001000D000A00630078004700720069006400
      4C006500760065006C0031000100010001000D000A0063007800540061006200
      5300680065006500740031000100630078005400610062005300680065006500
      74003100010001000D000A006300780054006100620053006800650065007400
      3200010063007800540061006200530068006500650074003200010001000D00
      0A00630078005400610062005300680065006500740033000100630078005400
      61006200530068006500650074003300010001000D000A006300780054006100
      6200530068006500650074003600010063007800540061006200530068006500
      650074003600010001000D000A00440061007400610053006500740043006100
      6E00630065006C0033000100220E010E400E250E340E010E0100430061006E00
      630065006C0001000D000A004400610074006100530065007400440065006C00
      65007400650033000100250E1A0E0100440065006C0065007400650001000D00
      0A004400610074006100530065007400450064006900740033000100410E010E
      490E440E020E0100450064006900740001000D000A0044006100740061005300
      6500740049006E00730065007200740033000100400E1E0E340E480E210E0100
      41006400640001000D000A00440061007400610053006500740050006F007300
      7400330001001A0E310E190E170E360E010E0100530061007600650001000D00
      0A0067005F006100730067006E00440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E0031000100400E250E020E170E350E
      480E430E1A0E220E320E010050004E0020004E006F0001000D000A0067005F00
      6100730067006E00440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032000100270E310E190E170E350E480E430E1A0E
      220E320E010050004E002000440061007400650001000D000A0067005F006100
      730067006E004C006500760065006C0031000100010001000D000A004C006100
      620065006C0031000100470048004E0020003A00010048004E0020003A000100
      0D000A004C006100620065006C00310030000100410E1E0E170E220E4C0E1C0E
      390E490E230E310E010E290E320E20003A00010050004E002000440072002000
      20003A0001000D000A004C006100620065006C00310031000100270E310E190E
      170E350E480E170E330E010E320E230E230E310E010E290E320E20003A000100
      5400720061006E00730061006300740069006F006E0020004400610074006500
      20003A0001000D000A004C006100620065006C003100320001002B0E210E320E
      220E400E2B0E150E380E20003A0001004E006F0074006500730020003A000100
      0D000A004C006100620065006C00310033000100420E230E040E2B0E250E310E
      010E01004500780074002E002000430061007500730065002000310001000D00
      0A004C006100620065006C00310034000100420E230E040E230E2D0E070E0100
      4500780074002E002000430061007500730065002000320001000D000A004C00
      6100620065006C0031003600010041004E0020003A00010001000D000A004C00
      6100620065006C00320001000A0E370E480E2D0E2A0E010E380E250E20003A00
      01004600690072007300740020004C0061007300740020006E0061006D006500
      20003A0001000D000A004C006100620065006C00330001004C0048004E002000
      3A0001004C0048004E0020003A0001000D000A004C006100620065006C003400
      0100230E2B0E310E2A0E420E230E040E2B0E250E310E010E20003A0001004500
      780074002E0020004300610075007300650020003100200043006F0064006500
      20003A0001000D000A004C006100620065006C0037000100410E1E0E170E220E
      4C0E1C0E390E490E230E310E010E290E320E20003A00010050004E0020004400
      7200200020003A0001000D000A004C006100620065006C00370035000100270E
      310E190E170E350E480E20003A0001005400720061006E007300610063007400
      69006F006E002000440061007400650020003A0001000D000A004C0061006200
      65006C0039000100230E2B0E310E2A0E010E320E230E230E310E010E290E320E
      20003A00010049004300440020003900200043006F006400650020003A000100
      0D000A00740073005F0068006500610064000100740073005F00680065006100
      6400010001000D000A00740073005F006900630064003100300001001A0E310E
      190E170E360E010E200049004300440020003100300001004900430044003100
      300020004400650073006300720069007000740069006F006E0001000D000A00
      740073005F00690063006400390001001A0E310E190E170E360E010E20004900
      4300440020003900200043004D0001004900430044003900200043004D002000
      4400650073006300720069007000740069006F006E0001000D000A0074007300
      5F00690063006400390073000100740073005F00690063006400390073000100
      01000D000A004C006100620065006C0031003500010042006500670069006E00
      2000440061007400650020003A00010001000D000A004C006100620065006C00
      31003700010045006E0064002000440061007400650020003A00010001000D00
      0A004C006100620065006C0036000100230E2B0E310E2A0E420E230E040E2000
      3A00010001000D000A004C006100620065006C00350001002A0E160E320E190E
      300E20003A00010001000D000A0062005F00730061007600650061006C006C00
      01001A0E310E190E170E360E010E170E310E490E070E2B0E210E140E01000100
      0D000A0062005F0070006F007300740001001A0E310E190E170E360E010E0100
      01000D000A0062005F0063006C006F0073006500310001001B0E340E140E0100
      01000D000A0067005F006100730067006E00440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E0034000100400E250E020E
      170E350E480E200056004E00010001000D000A0067005F006100730067006E00
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0035000100270E310E190E170E350E480E200056004E00010001000D00
      0A00440061007400610053006500740049006E00730065007200740031000100
      400E1E0E340E480E210E010001000D000A004400610074006100530065007400
      440065006C0065007400650031000100250E1A0E010001000D000A0044006100
      74006100530065007400450064006900740031000100410E010E490E440E020E
      010001000D000A00440061007400610053006500740050006F00730074003100
      0100220E370E190E220E310E190E010001000D000A0044006100740061005300
      65007400430061006E00630065006C0031000100220E010E400E250E340E010E
      010001000D000A0073007400480069006E00740073005F0055006E0069006300
      6F00640065000D000A0054004700650074004900430044003900310030004600
      72006D000100010001000D000A0063007800500061006700650043006F006E00
      740072006F006C0031000100010001000D000A00630078005400610062005300
      680065006500740031000100010001000D000A00630078005000610067006500
      43006F006E00740072006F006C0032000100010001000D000A00630078005400
      610062005300680065006500740032000100010001000D000A004C0061006200
      65006C0031000100010001000D000A004C006100620065006C00320001000100
      01000D000A004C006100620065006C0033000100010001000D000A0065005F00
      68006E000100010001000D000A0065005F00700074006E0061006D0065000100
      010001000D000A0065005F006C006F00630061006C005F0068006E0001000100
      01000D000A0063007800500061006700650043006F006E00740072006F006C00
      37000100010001000D000A006300780054006100620053006800650065007400
      36000100010001000D000A0063007800500061006700650043006F006E007400
      72006F006C0033000100010001000D000A00740073005F006900630064003100
      30000100010001000D000A0067005F00690063006400310030005F0064006500
      7400610069006C000100010001000D000A006300780050006100670065004300
      6F006E00740072006F006C0036000100010001000D000A00740073005F006800
      6500610064000100010001000D000A004C006100620065006C00340001000100
      01000D000A004C006100620065006C0037000100010001000D000A004C006100
      620065006C00370035000100010001000D000A00740073005F00690063006400
      39000100010001000D000A006300780047007200690064003100010001000100
      0D000A0063007800500061006700650043006F006E00740072006F006C003400
      0100010001000D000A00740073005F0069006300640039007300010001000100
      0D000A004C006100620065006C0039000100010001000D000A004C0061006200
      65006C00310030000100010001000D000A004C006100620065006C0031003100
      0100010001000D000A004C006100620065006C00310032000100010001000D00
      0A00640065005F0069006300640039005F006400610074006500010001000100
      0D000A006D006D005F006E006F00740065000100010001000D000A0063007800
      42007500740074006F006E0031000100010001000D000A0062005F0063006C00
      6F00730065000100010001000D000A00620065005F0069006300640039005F00
      630064000100010001000D000A00620065005F0069006300640039005F006400
      72005F00630064000100010001000D000A0067005F006100730067006E000100
      010001000D000A0063007800530070006C006900740074006500720031000100
      010001000D000A00640078005300740061007400750073004200610072003100
      0100010001000D000A00440061007400610053006500740049006E0073006500
      7200740033000100010001000D000A0044006100740061005300650074004400
      65006C0065007400650033000100010001000D000A0044006100740061005300
      65007400450064006900740033000100010001000D000A004400610074006100
      53006500740050006F007300740033000100010001000D000A00440061007400
      6100530065007400430061006E00630065006C0033000100010001000D000A00
      4C006100620065006C00310033000100010001000D000A006300780050006100
      6700650043006F006E00740072006F006C0038000100010001000D000A006300
      78005400610062005300680065006500740033000100010001000D000A004C00
      6100620065006C00310034000100010001000D000A004C006100620065006C00
      310036000100010001000D000A0065005F0061006E000100010001000D000A00
      4C006100620065006C00310035000100010001000D000A004C00610062006500
      6C00310037000100010001000D000A00640065005F0062006500670069006E00
      64006100740065000100010001000D000A00640065005F0065006E0064006400
      6100740065000100010001000D000A0065005F00640072005F00640065007300
      0100010001000D000A0065005F006400700078005F0064006500730001000100
      01000D000A006300780044004200440061007400650045006400690074003100
      0100010001000D000A004800690073004400420042007500740074006F006E00
      450064006900740031000100010001000D000A00480069007300440042004200
      7500740074006F006E00450064006900740032000100010001000D000A004C00
      6100620065006C0036000100010001000D000A004C006100620065006C003500
      0100010001000D000A0062005F00730061007600650061006C006C0001000100
      01000D000A0062005F0070006F00730074000100010001000D000A0062005F00
      63006C006F007300650031000100010001000D000A0065005F00690063006400
      310030005F006400650073000100010001000D000A0048006900730044004200
      42007500740074006F006E00450064006900740033000100010001000D000A00
      6300780044004200540065007800740045006400690074003100010001000100
      0D000A00620065005F006C00750070005F0069006300640039005F0064006500
      73000100010001000D000A00620065005F006C00750070005F00690063006400
      39005F00640072005F006400650073000100010001000D000A00440042004700
      72006900640031000100010001000D000A004400420047007200690064003200
      0100010001000D000A00440061007400610053006500740049006E0073006500
      7200740031000100010001000D000A0044006100740061005300650074004400
      65006C0065007400650031000100010001000D000A0044006100740061005300
      65007400450064006900740031000100010001000D000A004400610074006100
      53006500740050006F007300740031000100010001000D000A00440061007400
      6100530065007400430061006E00630065006C0031000100010001000D000A00
      7300740044006900730070006C00610079004C006100620065006C0073005F00
      55006E00690063006F00640065000D000A007300740046006F006E0074007300
      5F0055006E00690063006F00640065000D000A00540047006500740049004300
      4400390031003000460072006D0001004D0053002000530061006E0073002000
      5300650072006900660001004D0053002000530061006E007300200053006500
      7200690066000D000A004C006100620065006C00310001004D00530020005300
      61006E00730020005300650072006900660001004D0053002000530061006E00
      73002000530065007200690066000D000A004C006100620065006C0032000100
      4D0053002000530061006E00730020005300650072006900660001004D005300
      2000530061006E0073002000530065007200690066000D000A004C0061006200
      65006C00330001004D0053002000530061006E00730020005300650072006900
      660001004D0053002000530061006E0073002000530065007200690066000D00
      0A004C006100620065006C003700350001004D0053002000530061006E007300
      20005300650072006900660001004D0053002000530061006E00730020005300
      65007200690066000D000A006400780053007400610074007500730042006100
      7200310001004D0053002000530061006E007300200053006500720069006600
      01004D0053002000530061006E0073002000530065007200690066000D000A00
      4C006100620065006C0031003300010041006E006700730061006E0061002000
      4E0065007700010041006E006700730061006E00610020004E00650077000100
      0D000A004C006100620065006C0031003400010041006E006700730061006E00
      610020004E0065007700010041006E006700730061006E00610020004E006500
      770001000D000A004C006100620065006C003100360001004D00530020005300
      61006E00730020005300650072006900660001004D0053002000530061006E00
      730020005300650072006900660001000D000A004C006100620065006C003100
      350001004D0053002000530061006E0073002000530065007200690066000100
      5400610068006F006D00610001000D000A004C006100620065006C0031003700
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A00730074004D0075006C00740069004C00
      69006E00650073005F0055006E00690063006F00640065000D000A0065005F00
      68006E002E00500072006F0070006500720074006900650073002E004C006F00
      6F006B00750070004900740065006D0073000100010001000D000A0065005F00
      700074006E0061006D0065002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A0065005F006C006F00630061006C005F0068006E002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A00620065005F0069006300640039005F00
      630064002E00500072006F0070006500720074006900650073002E004C006F00
      6F006B00750070004900740065006D0073000100010001000D000A0062006500
      5F0069006300640039005F00640072005F00630064002E00500072006F007000
      6500720074006900650073002E004C006F006F006B0075007000490074006500
      6D0073000100010001000D000A0065005F0061006E002E00500072006F007000
      6500720074006900650073002E004C006F006F006B0075007000490074006500
      6D0073000100010001000D000A0065005F00640072005F006400650073002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A0065005F00640070007800
      5F006400650073002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      4800690073004400420042007500740074006F006E0045006400690074003100
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A004800690073004400
      420042007500740074006F006E00450064006900740032002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A0065005F00690063006400310030005F00
      6400650073002E00500072006F0070006500720074006900650073002E004C00
      6F006F006B00750070004900740065006D0073000100010001000D000A004800
      690073004400420042007500740074006F006E00450064006900740033002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A0063007800440042005400
      650078007400450064006900740031002E00500072006F007000650072007400
      6900650073002E004C006F006F006B00750070004900740065006D0073000100
      010001000D000A00620065005F006C00750070005F0069006300640039005F00
      6400650073002E00500072006F0070006500720074006900650073002E004C00
      6F006F006B00750070004900740065006D0073000100010001000D000A006200
      65005F006C00750070005F0069006300640039005F00640072005F0064006500
      73002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A00730074004400
      6C0067007300430061007000740069006F006E0073005F0055006E0069006300
      6F00640065000D000A005700610072006E0069006E0067000100570061007200
      6E0069006E006700010001000D000A004500720072006F007200010045007200
      72006F007200010001000D000A0049006E0066006F0072006D00610074006900
      6F006E00010049006E0066006F0072006D006100740069006F006E0001000100
      0D000A0043006F006E006600690072006D00010043006F006E00660069007200
      6D00010001000D000A0059006500730001002600590065007300010001000D00
      0A004E006F00010026004E006F00010001000D000A004F004B0001004F004B00
      010001000D000A00430061006E00630065006C000100430061006E0063006500
      6C00010001000D000A00410062006F007200740001002600410062006F007200
      7400010001000D000A0052006500740072007900010026005200650074007200
      7900010001000D000A00490067006E006F007200650001002600490067006E00
      6F0072006500010001000D000A0041006C006C000100260041006C006C000100
      01000D000A004E006F00200054006F00200041006C006C0001004E0026006F00
      200074006F00200041006C006C00010001000D000A0059006500730020005400
      6F00200041006C006C000100590065007300200074006F002000260041006C00
      6C00010001000D000A00480065006C00700001002600480065006C0070000100
      01000D000A007300740053007400720069006E00670073005F0055006E006900
      63006F00640065000D000A00730074004F007400680065007200530074007200
      69006E00670073005F0055006E00690063006F00640065000D000A0054004700
      65007400490043004400390031003000460072006D002E00480065006C007000
      460069006C0065000100010001000D000A0065005F0068006E002E0050007200
      6F0070006500720074006900650073002E0049006D0065004E0061006D006500
      0100010001000D000A0065005F0068006E002E00540065007800740001000100
      01000D000A0065005F00700074006E0061006D0065002E00500072006F007000
      6500720074006900650073002E0049006D0065004E0061006D00650001000100
      01000D000A0065005F00700074006E0061006D0065002E005400650078007400
      010065005F00700074006E0061006D006500010001000D000A0065005F006C00
      6F00630061006C005F0068006E002E00500072006F0070006500720074006900
      650073002E0049006D0065004E0061006D0065000100010001000D000A006500
      5F006C006F00630061006C005F0068006E002E00540065007800740001000100
      01000D000A0065005F0061006E002E00500072006F0070006500720074006900
      650073002E0049006D0065004E0061006D0065000100010001000D000A006500
      5F0061006E002E0054006500780074000100010001000D000A00640065005F00
      62006500670069006E0064006100740065002E00500072006F00700065007200
      74006900650073002E0049006D0065004E0061006D0065000100010001000D00
      0A00640065005F0065006E00640064006100740065002E00500072006F007000
      6500720074006900650073002E0049006D0065004E0061006D00650001000100
      01000D000A00630078004700720069006400440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E0033002E0041006C007400
      650072006E00610074006500430061007000740069006F006E00010001000100
      0D000A00630078004700720069006400440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0033002E00500072006F007000
      6500720074006900650073002E0049006D0065004E0061006D00650001000100
      01000D000A00630078004700720069006400440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E0033002E00500072006F00
      70006500720074006900650073002E004B00650079004600690065006C006400
      4E0061006D00650073000100700062005F007200650063005F00630064000100
      01000D000A00630078004700720069006400440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E0033002E00500072006F00
      70006500720074006900650073002E004C006900730074004600690065006C00
      64004E0061006D00650073000100700062005F007200650063005F0064006500
      7300010001000D000A0063007800470072006900640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E0033002E005000
      72006F00700065007200740069006500730043006C006100730073004E006100
      6D00650001005400630078004C006F006F006B007500700043006F006D006200
      6F0042006F007800500072006F00700065007200740069006500730001000100
      0D000A00630078004700720069006400440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0031002E0041006C0074006500
      72006E00610074006500430061007000740069006F006E000100010001000D00
      0A00730074004C006F00630061006C00650073005F0055006E00690063006F00
      640065000D000A007300740043006F006C006C0065006300740069006F006E00
      73005F0055006E00690063006F00640065000D000A0063007800470072006900
      6400440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0032002E00500072006F0070006500720074006900650073002E00
      4C0069007300740043006F006C0075006D006E0073005B0030005D002E004300
      61007000740069006F006E000100700062005F00690063006400310030005F00
      640065007300010001000D000A00630078004700720069006400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003200
      2E00500072006F0070006500720074006900650073002E004C00690073007400
      43006F006C0075006D006E0073005B0030005D002E004600690065006C006400
      4E0061006D0065000100700062005F00690063006400310030005F0064006500
      7300010001000D000A0063007800470072006900640044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E0033002E005000
      72006F0070006500720074006900650073002E004C0069007300740043006F00
      6C0075006D006E0073005B0030005D002E00430061007000740069006F006E00
      0100700062005F007200650063005F00640065007300010001000D000A006300
      78004700720069006400440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E0033002E00500072006F007000650072007400
      6900650073002E004C0069007300740043006F006C0075006D006E0073005B00
      30005D002E004600690065006C0064004E0061006D0065000100700062005F00
      7200650063005F00640065007300010001000D000A0063007800470072006900
      64003100440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E0033002E00500072006F007000650072007400690065007300
      2E004C0069007300740043006F006C0075006D006E0073005B0030005D002E00
      430061007000740069006F006E000100700062005F0069006300640039005F00
      640065007300010001000D000A00630078004700720069006400310044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      33002E00500072006F0070006500720074006900650073002E004C0069007300
      740043006F006C0075006D006E0073005B0030005D002E004600690065006C00
      64004E0061006D0065000100700062005F0069006300640039005F0064006500
      7300010001000D000A0063007800470072006900640031004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0034002E00
      500072006F0070006500720074006900650073002E004C006900730074004300
      6F006C0075006D006E0073005B0030005D002E00430061007000740069006F00
      6E000100640072005F006E0061006D006500010001000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0034002E00500072006F0070006500720074006900
      650073002E004C0069007300740043006F006C0075006D006E0073005B003000
      5D002E004600690065006C0064004E0061006D0065000100640072005F006E00
      61006D006500010001000D000A00620065005F0069006300640039005F006300
      64002E00500072006F0070006500720074006900650073002E00420075007400
      74006F006E0073005B0030005D002E00430061007000740069006F006E000100
      010001000D000A00620065005F0069006300640039005F00640072005F006300
      64002E00500072006F0070006500720074006900650073002E00420075007400
      74006F006E0073005B0030005D002E00430061007000740069006F006E000100
      010001000D000A004800690073004400420042007500740074006F006E004500
      64006900740031002E00500072006F0070006500720074006900650073002E00
      42007500740074006F006E0073005B0030005D002E0043006100700074006900
      6F006E000100010001000D000A00480069007300440042004200750074007400
      6F006E00450064006900740032002E00500072006F0070006500720074006900
      650073002E0042007500740074006F006E0073005B0030005D002E0043006100
      7000740069006F006E000100010001000D000A00480069007300440042004200
      7500740074006F006E00450064006900740033002E00500072006F0070006500
      720074006900650073002E0042007500740074006F006E0073005B0030005D00
      2E00430061007000740069006F006E000100010001000D000A00440042004700
      72006900640031002E0043006F006C0075006D006E0073005B0030005D002E00
      5400690074006C0065002E00430061007000740069006F006E00010001000100
      0D000A0044004200470072006900640032002E0043006F006C0075006D006E00
      73005B0030005D002E005400690074006C0065002E0043006100700074006900
      6F006E000100010001000D000A00730074004300680061007200530065007400
      73005F0055006E00690063006F00640065000D000A0054004700650074004900
      43004400390031003000460072006D000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F0043004800410052005300450054000D000A004C006100620065006C003100
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      0D000A004C006100620065006C0032000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F0043004800410052005300450054000D000A004C006100620065006C003300
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      0D000A004C006100620065006C00370035000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F0043004800410052005300450054000D000A0064007800530074006100
      74007500730042006100720031000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      43004800410052005300450054000D000A004C006100620065006C0031003300
      010054004800410049005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00
      4C006100620065006C0031003400010054004800410049005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A004C006100620065006C003100360001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A004C006100620065006C00310035000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F00430048004100520053004500540001000D000A004C006100620065006C00
      310037000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A00}
  end
end
