object FrmICD109OPD: TFrmICD109OPD
  Left = 209
  Top = 104
  ActiveControl = se_between
  Caption = #3621#3591' ICD10, 9 '#3612#3641#3657#3611#3656#3623#3618#3609#3629#3585
  ClientHeight = 724
  ClientWidth = 1244
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 391
    Top = 0
    Width = 853
    Height = 724
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 720
    ClientRectLeft = 4
    ClientRectRight = 849
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 123
        Top = 4
        Width = 54
        Height = 13
        Caption = #3605#3633#3657#3591#3649#3605#3656#3623#3633#3609#3607#3637#3656' :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 527
        Top = 4
        Width = 30
        Height = 13
        Caption = 'GHN :'
        Transparent = True
        Visible = False
      end
      object Label3: TLabel
        Left = 152
        Top = 182
        Width = 48
        Height = 13
        Caption = #3594#3639#3656#3629' - '#3626#3585#3640#3621
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label8: TLabel
        Left = 34
        Top = 182
        Width = 51
        Height = 13
        Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label5: TLabel
        Left = 93
        Top = 182
        Width = 17
        Height = 13
        Caption = 'VN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label7: TLabel
        Left = 387
        Top = 181
        Width = 47
        Height = 13
        Caption = #3594#3639#3656#3629#3649#3614#3607#3618#3660
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label9: TLabel
        Left = 313
        Top = 181
        Width = 54
        Height = 13
        Caption = #3619#3627#3633#3626#3649#3614#3607#3618#3660
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label10: TLabel
        Left = 34
        Top = 220
        Width = 40
        Height = 13
        Caption = #3619#3627#3633#3626#3650#3619#3588
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label11: TLabel
        Left = 108
        Top = 220
        Width = 33
        Height = 13
        Caption = #3594#3639#3656#3629#3650#3619#3588
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label12: TLabel
        Left = 343
        Top = 220
        Width = 63
        Height = 13
        Caption = #3594#3609#3636#3604#3586#3629#3591#3650#3619#3588
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label13: TLabel
        Left = 20
        Top = 241
        Width = 8
        Height = 13
        Caption = '1.'
        Transparent = True
      end
      object Label14: TLabel
        Left = 20
        Top = 265
        Width = 9
        Height = 13
        Caption = '2.'
        Transparent = True
      end
      object Label15: TLabel
        Left = 19
        Top = 291
        Width = 9
        Height = 13
        Caption = '3.'
        Transparent = True
      end
      object Label16: TLabel
        Left = 19
        Top = 315
        Width = 9
        Height = 13
        Caption = '4.'
        Transparent = True
      end
      object Label18: TLabel
        Left = 20
        Top = 341
        Width = 9
        Height = 13
        Caption = '5.'
        Transparent = True
      end
      object Label19: TLabel
        Left = 20
        Top = 366
        Width = 9
        Height = 13
        Caption = '6.'
        Transparent = True
      end
      object Label20: TLabel
        Left = 19
        Top = 392
        Width = 9
        Height = 13
        Caption = '7.'
        Transparent = True
      end
      object Label21: TLabel
        Left = 19
        Top = 418
        Width = 9
        Height = 13
        Caption = '8.'
        Transparent = True
      end
      object Label17: TLabel
        Left = 33
        Top = 443
        Width = 134
        Height = 13
        Caption = #3626#3634#3648#3627#3605#3640#3585#3634#3619#3610#3634#3604#3648#3592#3655#3610#3616#3634#3618#3609#3629#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label22: TLabel
        Left = 21
        Top = 463
        Width = 8
        Height = 13
        Caption = '1.'
        Transparent = True
      end
      object Label23: TLabel
        Left = 20
        Top = 489
        Width = 9
        Height = 13
        Caption = '2.'
        Transparent = True
      end
      object Label24: TLabel
        Left = 34
        Top = 513
        Width = 64
        Height = 13
        Caption = 'Procedures'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label25: TLabel
        Left = 21
        Top = 533
        Width = 8
        Height = 13
        Caption = '1.'
        Transparent = True
      end
      object Label26: TLabel
        Left = 20
        Top = 558
        Width = 9
        Height = 13
        Caption = '2.'
        Transparent = True
      end
      object Label27: TLabel
        Left = 20
        Top = 583
        Width = 9
        Height = 13
        Caption = '3.'
        Transparent = True
      end
      object Label28: TLabel
        Left = 354
        Top = 514
        Width = 32
        Height = 13
        Caption = #3649#3614#3607#3618#3660
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label4: TLabel
        Left = 35
        Top = 26
        Width = 22
        Height = 13
        Caption = 'HN :'
        Transparent = True
      end
      object Label6: TLabel
        Left = 38
        Top = 3
        Width = 24
        Height = 13
        Caption = #3592#3634#3585' :'
        Transparent = True
      end
      object Label29: TLabel
        Left = 302
        Top = 4
        Width = 39
        Height = 13
        Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
        Transparent = True
      end
      object Label60: TLabel
        Left = 588
        Top = 591
        Width = 54
        Height = 13
        Caption = #3648#3623#3621#3634#3610#3633#3609#3607#3638#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object Label32: TLabel
        Left = 35
        Top = 157
        Width = 40
        Height = 13
        Caption = #3612#3641#3657#3610#3633#3609#3607#3638#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
      end
      object de_date: TcxDateEdit
        Tag = 5
        Left = 178
        Top = 1
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 1
        Width = 121
      end
      object e_hn: TcxTextEdit
        Tag = 5
        Left = 558
        Top = 0
        TabOrder = 3
        Visible = False
        OnKeyDown = e_hnKeyDown
        Width = 106
      end
      object e_ptname: TcxTextEdit
        Tag = 1
        Left = 151
        Top = 198
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 40
        Width = 156
      end
      object ce_asgn: TcxCurrencyEdit
        Tag = 1
        Left = 33
        Top = 198
        TabStop = False
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 41
        Width = 53
      end
      object ce_vn: TcxCurrencyEdit
        Tag = 1
        Left = 92
        Top = 198
        TabStop = False
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 42
        Width = 53
      end
      object e_doc_des: TcxTextEdit
        Tag = 1
        Left = 386
        Top = 197
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 43
        Width = 184
      end
      object e_dise_des1: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 237
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 44
        Width = 191
      end
      object ce_type_des1: TcxTextEdit
        Left = 449
        Top = 237
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 45
        Text = #3650#3619#3588#3627#3621#3633#3585
        Width = 121
      end
      object ce_type_cd1: TcxCurrencyEdit
        Left = 415
        Top = 237
        TabStop = False
        EditValue = 1.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 46
        Width = 37
      end
      object e_dise_des2: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 262
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 47
        Width = 191
      end
      object ce_type_des2: TcxTextEdit
        Tag = 3
        Left = 449
        Top = 262
        TabStop = False
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 48
        Text = #3650#3619#3588#3619#3656#3623#3617
        Width = 121
      end
      object ce_type_cd2: TcxCurrencyEdit
        Tag = 1
        Left = 415
        Top = 262
        EditValue = 2.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = clWhite
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 11
        OnExit = ce_type_cd2Exit
        OnKeyDown = ce_type_cd2KeyDown
        Width = 37
      end
      object e_dise_des3: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 287
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 49
        Width = 191
      end
      object ce_type_des3: TcxTextEdit
        Tag = 3
        Left = 449
        Top = 287
        TabStop = False
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 50
        Text = #3650#3619#3588#3619#3656#3623#3617
        Width = 121
      end
      object ce_type_cd3: TcxCurrencyEdit
        Tag = 1
        Left = 415
        Top = 287
        EditValue = 2.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = clWhite
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 14
        OnExit = ce_type_cd3Exit
        OnKeyDown = ce_type_cd2KeyDown
        Width = 37
      end
      object e_dise_des4: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 312
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 51
        Width = 191
      end
      object ce_type_des4: TcxTextEdit
        Tag = 3
        Left = 449
        Top = 312
        TabStop = False
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 52
        Text = #3650#3619#3588#3619#3656#3623#3617
        Width = 121
      end
      object ce_type_cd4: TcxCurrencyEdit
        Tag = 1
        Left = 415
        Top = 312
        EditValue = 2.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = clWhite
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 17
        OnExit = ce_type_cd4Exit
        OnKeyDown = ce_type_cd2KeyDown
        Width = 37
      end
      object e_dise_des5: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 337
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 53
        Width = 191
      end
      object ce_type_des5: TcxTextEdit
        Tag = 3
        Left = 449
        Top = 337
        TabStop = False
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 54
        Text = #3650#3619#3588#3619#3656#3623#3617
        Width = 121
      end
      object ce_type_cd5: TcxCurrencyEdit
        Tag = 1
        Left = 415
        Top = 337
        EditValue = 2.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = clWhite
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 20
        OnExit = ce_type_cd5Exit
        OnKeyDown = ce_type_cd2KeyDown
        Width = 37
      end
      object e_dise_des6: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 362
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 55
        Width = 191
      end
      object ce_type_des6: TcxTextEdit
        Tag = 3
        Left = 449
        Top = 362
        TabStop = False
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 56
        Text = #3650#3619#3588#3619#3656#3623#3617
        Width = 121
      end
      object ce_type_cd6: TcxCurrencyEdit
        Tag = 1
        Left = 415
        Top = 362
        EditValue = 2.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = clWhite
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 23
        OnExit = ce_type_cd6Exit
        OnKeyDown = ce_type_cd2KeyDown
        Width = 37
      end
      object e_dise_des7: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 388
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 57
        Width = 191
      end
      object ce_type_des7: TcxTextEdit
        Tag = 3
        Left = 449
        Top = 388
        TabStop = False
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 58
        Text = #3650#3619#3588#3619#3656#3623#3617
        Width = 121
      end
      object ce_type_cd7: TcxCurrencyEdit
        Tag = 1
        Left = 415
        Top = 388
        EditValue = 2.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = clWhite
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 26
        OnExit = ce_type_cd7Exit
        OnKeyDown = ce_type_cd2KeyDown
        Width = 37
      end
      object e_dise_des8: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 414
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 59
        Width = 191
      end
      object ce_type_des8: TcxTextEdit
        Tag = 3
        Left = 449
        Top = 414
        TabStop = False
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 60
        Text = #3650#3619#3588#3619#3656#3623#3617
        Width = 121
      end
      object ce_type_cd8: TcxCurrencyEdit
        Tag = 1
        Left = 415
        Top = 414
        EditValue = 2.000000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Style.Color = clWhite
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 29
        OnExit = ce_type_cd8Exit
        OnKeyDown = ce_type_cd2KeyDown
        Width = 37
      end
      object e_dise_des9: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 460
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 61
        Width = 345
      end
      object e_dise_des10: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 486
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 62
        Width = 345
      end
      object e_or_des1: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 530
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 63
        Width = 110
      end
      object e_or_des2: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 555
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 64
        Width = 110
      end
      object e_or_des3: TcxTextEdit
        Tag = 2
        Left = 224
        Top = 580
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 65
        Width = 110
      end
      object e_doc_des1: TcxTextEdit
        Tag = 2
        Left = 416
        Top = 530
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 66
        Width = 153
      end
      object b_edit: TcxButton
        Left = 33
        Top = 603
        Width = 75
        Height = 25
        Action = ac_edit
        TabOrder = 67
      end
      object e_doc_des2: TcxTextEdit
        Tag = 2
        Left = 416
        Top = 555
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 68
        Width = 153
      end
      object e_doc_des3: TcxTextEdit
        Tag = 2
        Left = 416
        Top = 580
        TabStop = False
        Properties.ReadOnly = True
        Style.Color = 16773070
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 69
        Width = 153
      end
      object b_save: TcxButton
        Left = 271
        Top = 603
        Width = 75
        Height = 25
        Action = ac_save
        TabOrder = 70
      end
      object b_search: TcxButton
        Tag = 5
        Left = 316
        Top = 23
        Width = 84
        Height = 22
        Action = ac_search
        TabOrder = 71
      end
      object b_cancel: TcxButton
        Left = 112
        Top = 603
        Width = 75
        Height = 25
        Action = ac_cancel
        TabOrder = 72
      end
      object b_del: TcxButton
        Left = 192
        Top = 603
        Width = 75
        Height = 25
        Action = ac_del
        TabOrder = 73
      end
      object cxGrid1: TcxGrid
        Left = 35
        Top = 45
        Width = 760
        Height = 108
        TabOrder = 6
        LookAndFeel.NativeStyle = False
        object cxGrid1DBTableView1: TcxGridDBTableView
          OnKeyDown = cxGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          OnCellDblClick = cxGrid1DBTableView1CellDblClick
          DataController.DataSource = ds_search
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
          object cxGrid1DBTableView1Column8: TcxGridDBColumn
            Caption = #3626#3606#3634#3609#3632
            DataBinding.FieldName = 'PriceAble'
            HeaderAlignmentHorz = taCenter
            Width = 101
          end
          object cxGrid1DBTableView1Column3: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656#3617#3634#3619#3633#3610#3585#3634#3619#3619#3633#3585#3625#3634
            DataBinding.FieldName = 'op_vt_date'
            HeaderAlignmentHorz = taCenter
            Width = 108
          end
          object cxGrid1DBTableView1Column1: TcxGridDBColumn
            Caption = 'VN'
            DataBinding.FieldName = 'op_vt_no'
            HeaderAlignmentHorz = taCenter
            Width = 46
          end
          object cxGrid1DBTableView1Column4: TcxGridDBColumn
            Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
            DataBinding.FieldName = 'op_asgn_no'
            HeaderAlignmentHorz = taCenter
            Width = 63
          end
          object cxGrid1DBTableView1Column5: TcxGridDBColumn
            Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
            DataBinding.FieldName = 'ptname'
            HeaderAlignmentHorz = taCenter
            Width = 154
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3626#3636#3607#3608#3636#3660
            DataBinding.FieldName = 'fn_pay_des'
            HeaderAlignmentHorz = taCenter
            Width = 197
          end
          object cxGrid1DBTableView1Column6: TcxGridDBColumn
            Caption = #3649#3614#3607#3618#3660
            DataBinding.FieldName = 'dr_name'
            HeaderAlignmentHorz = taCenter
            Width = 235
          end
          object cxGrid1DBTableView1Column7: TcxGridDBColumn
            Caption = #3629#3634#3618#3640
            DataBinding.FieldName = 'ages'
            HeaderAlignmentHorz = taCenter
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object b_clear: TcxButton
        Left = 406
        Top = 23
        Width = 88
        Height = 22
        Action = ac_clear
        TabOrder = 74
      end
      object e_lhn: TcxTextEdit
        Tag = 5
        Left = 65
        Top = 23
        TabOrder = 4
        OnKeyDown = e_hnKeyDown
        Width = 106
      end
      object b_recept: TcxButton
        Left = 349
        Top = 603
        Width = 83
        Height = 25
        Action = ac_recept
        TabOrder = 75
      end
      object se_between: TcxSpinEdit
        Left = 65
        Top = 1
        Properties.AssignedValues.MinValue = True
        Properties.OnChange = se_betweenPropertiesChange
        TabOrder = 0
        Value = 5
        Width = 48
      end
      object de_todate: TcxDateEdit
        Tag = 5
        Left = 343
        Top = 1
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = se_betweenPropertiesChange
        TabOrder = 2
        Width = 121
      end
      object be_dise_cd1: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 237
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd1PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 7
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd1KeyUp
        Width = 76
      end
      object be_dise_cd2: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 262
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd2PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 9
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd2KeyUp
        Width = 76
      end
      object be_dise_cd3: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 287
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd3PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 12
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd3KeyUp
        Width = 76
      end
      object be_dise_cd4: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 312
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd4PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 15
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd4KeyUp
        Width = 76
      end
      object be_dise_cd5: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 337
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd5PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 18
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd5KeyUp
        Width = 76
      end
      object be_dise_cd6: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 362
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd6PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 21
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd6KeyUp
        Width = 76
      end
      object be_dise_cd7: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 387
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd7PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 24
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd7KeyUp
        Width = 76
      end
      object be_dise_cd8: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 414
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd8PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 27
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd8KeyUp
        Width = 76
      end
      object be_dise_cd9: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 460
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd9PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 30
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd9KeyUp
        Width = 76
      end
      object be_dise_cd10: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 486
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_dise_cd10PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 32
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_dise_cd10KeyUp
        Width = 76
      end
      object be_or_cd1: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 530
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_or_cd1PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 34
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_or_cd1KeyUp
        Width = 76
      end
      object be_or_cd2: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 555
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_or_cd2PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 36
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_or_cd2KeyUp
        Width = 76
      end
      object be_or_cd3: TcxButtonEdit
        Tag = 1
        Left = 33
        Top = 580
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.CharCase = ecUpperCase
        Properties.OnButtonClick = be_or_cd3PropertiesButtonClick
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 38
        OnKeyDown = be_dise_cd1KeyDown
        OnKeyUp = be_or_cd3KeyUp
        Width = 76
      end
      object be_doc_cd: THisButtonEdit
        Tag = 1
        Left = 309
        Top = 198
        HISProperties.DataSource = dm_master.ds_dr
        HISProperties.Lookup = e_doc_des
        HISProperties.FieldsName = 'em_cd;em_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626#3649#3614#3607#3618#3660'";"'#3594#3639#3656#3629#3649#3614#3607#3618#3660'"'
        HISProperties.FieldsEngCaption = '"Code";"Doctor name"'
        HISProperties.ReturnValue = 'em_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'em_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'em_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 5
        OnKeyDown = be_dise_cd1KeyDown
        Width = 76
      end
      object be_doc_cd1: THisButtonEdit
        Tag = 1
        Left = 342
        Top = 530
        HISProperties.DataSource = dm_master.ds_dr
        HISProperties.Lookup = e_doc_des1
        HISProperties.FieldsName = 'em_cd;em_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626#3649#3614#3607#3618#3660'";"'#3594#3639#3656#3629#3649#3614#3607#3618#3660'"'
        HISProperties.FieldsEngCaption = '"Code";"Doctor name"'
        HISProperties.ReturnValue = 'em_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKeyValue = 'em_cd'
        HISProperties.PrimaryKey = 'em_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'em_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 35
        Width = 76
      end
      object be_doc_cd2: THisButtonEdit
        Tag = 1
        Left = 342
        Top = 555
        HISProperties.DataSource = dm_master.ds_dr
        HISProperties.Lookup = e_doc_des2
        HISProperties.FieldsName = 'em_cd;em_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626#3649#3614#3607#3618#3660'";"'#3594#3639#3656#3629#3649#3614#3607#3618#3660'"'
        HISProperties.FieldsEngCaption = '"Code";"Doctor name"'
        HISProperties.ReturnValue = 'em_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKeyValue = 'em_cd'
        HISProperties.PrimaryKey = 'em_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'em_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 37
        Width = 76
      end
      object be_doc_cd3: THisButtonEdit
        Tag = 1
        Left = 342
        Top = 580
        HISProperties.DataSource = dm_master.ds_dr
        HISProperties.Lookup = e_doc_des3
        HISProperties.FieldsName = 'em_cd;em_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626#3649#3614#3607#3618#3660'";"'#3594#3639#3656#3629#3649#3614#3607#3618#3660'"'
        HISProperties.FieldsEngCaption = '"Code";"Doctor name"'
        HISProperties.ReturnValue = 'em_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKeyValue = 'em_cd'
        HISProperties.PrimaryKey = 'em_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'em_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16773070
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 39
        Width = 76
      end
      object cxGroupBox1: TcxGroupBox
        Left = 588
        Top = 184
        Caption = #3626#3635#3627#3619#3633#3610' Clinic'
        TabOrder = 76
        Height = 405
        Width = 207
        object Label30: TLabel
          Left = 6
          Top = 15
          Width = 50
          Height = 13
          Caption = #3650#3619#3588#3648#3619#3639#3656#3629#3619#3633#3591
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold, fsUnderline]
          ParentFont = False
          Transparent = True
        end
        object Label31: TLabel
          Left = 93
          Top = 15
          Width = 104
          Height = 13
          Caption = #3623#3633#3609#3607#3637#3656#3610#3633#3609#3607#3638#3585#3650#3621#3585#3648#3619#3639#3657#3629#3619#3633#3591
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold, fsUnderline]
          ParentFont = False
          Transparent = True
        end
        object e_chronic_disease_des1: TcxTextEdit
          Tag = 2
          Left = 4
          Top = 48
          TabStop = False
          Properties.ReadOnly = True
          Style.Color = 16773070
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 18
          Width = 197
        end
        object e_chronic_disease_cd1: TcxButtonEdit
          Tag = 1
          Left = 4
          Top = 29
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.CharCase = ecUpperCase
          Properties.OnButtonClick = e_chronic_disease_cdPropertiesButtonClick
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.Color = 16773070
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleDisabled.TextColor = clBlack
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          TabOrder = 0
          OnKeyDown = be_dise_cd1KeyDown
          OnKeyUp = e_chronic_disease_cd1KeyUp
          Width = 76
        end
        object de_chronic_disease1: TcxDateEdit
          Tag = 1
          Left = 79
          Top = 29
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 1
          Width = 121
        end
        object e_chronic_disease_des2: TcxTextEdit
          Tag = 2
          Left = 4
          Top = 111
          TabStop = False
          Properties.ReadOnly = True
          Style.Color = 16773070
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 19
          Width = 197
        end
        object e_chronic_disease_cd2: TcxButtonEdit
          Tag = 1
          Left = 4
          Top = 93
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.CharCase = ecUpperCase
          Properties.OnButtonClick = e_chronic_disease_cd2PropertiesButtonClick
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.Color = 16773070
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleDisabled.TextColor = clBlack
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          TabOrder = 3
          OnKeyDown = be_dise_cd1KeyDown
          OnKeyUp = e_chronic_disease_cd2KeyUp
          Width = 76
        end
        object de_chronic_disease2: TcxDateEdit
          Tag = 1
          Left = 79
          Top = 93
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 4
          Width = 121
        end
        object e_chronic_disease_des3: TcxTextEdit
          Tag = 2
          Left = 4
          Top = 175
          TabStop = False
          Properties.ReadOnly = True
          Style.Color = 16773070
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 20
          Width = 197
        end
        object e_chronic_disease_cd3: TcxButtonEdit
          Tag = 1
          Left = 4
          Top = 156
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.CharCase = ecUpperCase
          Properties.OnButtonClick = e_chronic_disease_cd3PropertiesButtonClick
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.Color = 16773070
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleDisabled.TextColor = clBlack
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          TabOrder = 6
          OnKeyDown = be_dise_cd1KeyDown
          OnKeyUp = e_chronic_disease_cd3KeyUp
          Width = 76
        end
        object de_chronic_disease3: TcxDateEdit
          Tag = 1
          Left = 79
          Top = 156
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 7
          Width = 121
        end
        object e_chronic_disease_des4: TcxTextEdit
          Tag = 2
          Left = 4
          Top = 236
          TabStop = False
          Properties.ReadOnly = True
          Style.Color = 16773070
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 21
          Width = 197
        end
        object e_chronic_disease_cd4: TcxButtonEdit
          Tag = 1
          Left = 4
          Top = 217
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.CharCase = ecUpperCase
          Properties.OnButtonClick = e_chronic_disease_cd4PropertiesButtonClick
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.Color = 16773070
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleDisabled.TextColor = clBlack
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          TabOrder = 9
          OnKeyDown = be_dise_cd1KeyDown
          OnKeyUp = e_chronic_disease_cd4KeyUp
          Width = 76
        end
        object de_chronic_disease4: TcxDateEdit
          Tag = 1
          Left = 79
          Top = 217
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 10
          Width = 121
        end
        object e_chronic_disease_des5: TcxTextEdit
          Tag = 2
          Left = 4
          Top = 299
          TabStop = False
          Properties.ReadOnly = True
          Style.Color = 16773070
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 22
          Width = 197
        end
        object e_chronic_disease_cd5: TcxButtonEdit
          Tag = 1
          Left = 4
          Top = 280
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.CharCase = ecUpperCase
          Properties.OnButtonClick = e_chronic_disease_cd5PropertiesButtonClick
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.Color = 16773070
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleDisabled.TextColor = clBlack
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          TabOrder = 12
          OnKeyDown = be_dise_cd1KeyDown
          Width = 76
        end
        object de_chronic_disease5: TcxDateEdit
          Tag = 1
          Left = 79
          Top = 280
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 13
          Width = 121
        end
        object e_chronic_disease_des6: TcxTextEdit
          Tag = 2
          Left = 4
          Top = 360
          TabStop = False
          Properties.ReadOnly = True
          Style.Color = 16773070
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 23
          Width = 197
        end
        object e_chronic_disease_cd6: TcxButtonEdit
          Tag = 1
          Left = 4
          Top = 341
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.CharCase = ecUpperCase
          Properties.OnButtonClick = e_chronic_disease_cd6PropertiesButtonClick
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.Color = 16773070
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleDisabled.TextColor = clBlack
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          TabOrder = 15
          OnKeyDown = be_dise_cd1KeyDown
          Width = 76
        end
        object de_chronic_disease6: TcxDateEdit
          Tag = 1
          Left = 78
          Top = 341
          StyleDisabled.Color = 16773070
          StyleDisabled.TextColor = clBlack
          TabOrder = 16
          Width = 121
        end
        object e_note1: TcxTextEdit
          Left = 4
          Top = 67
          TabOrder = 2
          Width = 197
        end
        object e_note2: TcxTextEdit
          Left = 4
          Top = 130
          TabOrder = 5
          Width = 197
        end
        object e_note3: TcxTextEdit
          Left = 4
          Top = 194
          TabOrder = 8
          Width = 197
        end
        object e_note4: TcxTextEdit
          Left = 4
          Top = 255
          TabOrder = 11
          Width = 197
        end
        object e_note5: TcxTextEdit
          Left = 4
          Top = 318
          TabOrder = 14
          Width = 197
        end
        object e_note6: TcxTextEdit
          Left = 4
          Top = 379
          TabOrder = 17
          Width = 197
        end
      end
      object ce_servpric: TcxCurrencyEdit
        Tag = 1
        Left = 521
        Top = 605
        EditValue = 0.000000000000000000
        Properties.DisplayFormat = '0.00'
        TabOrder = 77
        Width = 66
      end
      object cxLabel1: TcxLabel
        Left = 436
        Top = 606
        Caption = #3619#3634#3588#3634#3588#3656#3634#3627#3633#3605#3606#3585#3634#3619' :'
      end
      object de_now: TcxDateEdit
        Left = 588
        Top = 606
        Enabled = False
        StyleDisabled.Color = 16773070
        StyleDisabled.TextColor = clBlack
        TabOrder = 79
        Width = 192
      end
      object bPrint: TcxButton
        Left = 33
        Top = 630
        Width = 75
        Height = 25
        Caption = #3614#3636#3617#3614#3660
        TabOrder = 80
        OnClick = bPrintClick
      end
      object cxButton1: TcxButton
        Left = 113
        Top = 630
        Width = 75
        Height = 25
        Action = at_scan
        TabOrder = 81
      end
      object bOpdScan: TcxButton
        Left = 192
        Top = 630
        Width = 97
        Height = 25
        Action = atOpdScan
        TabOrder = 82
      end
      object e_dise_d1: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 237
        TabOrder = 8
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d2: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 262
        TabOrder = 10
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d3: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 287
        TabOrder = 13
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d4: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 312
        TabOrder = 16
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d5: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 337
        TabOrder = 19
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d6: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 362
        TabOrder = 22
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d7: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 387
        TabOrder = 25
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d8: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 415
        TabOrder = 28
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d9: TcxTextEdit
        Tag = 1
        Left = 109
        Top = 460
        TabOrder = 31
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object e_dise_d10: TcxTextEdit
        Tag = 1
        Left = 109
        Top = 487
        TabOrder = 33
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object l_user: TcxLabel
        Left = 80
        Top = 155
        Caption = 'xxxx'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'MS Sans Serif'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Transparent = True
      end
      object cxButton2: TcxButton
        Left = 630
        Top = 153
        Width = 75
        Height = 25
        Action = at_generate
        TabOrder = 84
        Visible = False
      end
      object cxButton3: TcxButton
        Left = 719
        Top = 153
        Width = 75
        Height = 25
        Action = at_autogen_pdf
        TabOrder = 85
        Visible = False
      end
      object op_procedure1: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 530
        TabOrder = 86
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object op_procedure2: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 555
        TabOrder = 87
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object op_procedure3: TcxTextEdit
        Tag = 1
        Left = 110
        Top = 580
        TabOrder = 88
        OnKeyDown = ce_type_cd2KeyDown
        Width = 113
      end
      object b_fill: TcxButton
        Left = 406
        Top = 159
        Width = 40
        Height = 21
        Caption = '<<'
        Enabled = False
        TabOrder = 89
        Visible = False
        OnClick = b_fillClick
      end
      object b_rigth_side: TcxButton
        Left = 452
        Top = 159
        Width = 40
        Height = 21
        Caption = '>>'
        Enabled = False
        TabOrder = 90
        Visible = False
        OnClick = b_rigth_sideClick
      end
      object b_fillx: TcxButton
        Left = 530
        Top = 159
        Width = 41
        Height = 32
        Caption = '<<>>'
        Enabled = False
        TabOrder = 91
        OnClick = b_fillxClick
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 385
    Height = 724
    Align = alLeft
    TabOrder = 1
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 720
    ClientRectLeft = 4
    ClientRectRight = 381
    ClientRectTop = 4
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 377
        Height = 716
        Align = alClient
        Caption = 'SCAN'
        Color = clSkyBlue
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object Panel35: TPanel
          Left = 1
          Top = 1
          Width = 375
          Height = 36
          Align = alTop
          TabOrder = 0
          object bFirst: TcxButton
            Left = 10
            Top = 5
            Width = 63
            Height = 26
            BiDiMode = bdLeftToRight
            Caption = 'First'
            Enabled = False
            LookAndFeel.Kind = lfOffice11
            OptionsImage.Glyph.Data = {
              36090000424D3609000000000000360000002800000018000000180000000100
              2000000000000009000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000020707071B0A0A0A240A0A0A240A0A
              0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240808
              081E010101040000000000000000000000000000000000000000000000000000
              000000000000010101052929297A303030E5252525FE1F1F1FFE1F1F1FFE1F1F
              1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE2323
              23FE2F2F2FEB2A2A2A880303030A000000000000000000000000000000000000
              000001010104373737B60E0E0EFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF353535C80303030B0000000000000000000000000000
              0000282828750E0E0EFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0C0C0CFF0C0C0CFF0C0C0CFE0E0E0EFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF0C0C0CFE2929298D0000000000000000000000000000
              0001323232DE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C
              0CFE0C0C0CFE0C0C0CFE373737C3363636E10C0C0CFE0C0C0CFE0C0C0CFE0C0C
              0CFE0C0C0CFE0C0C0CFE0C0C0CFE2D2D2DF00202020700000000000000000505
              05122B2B2BFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0D0D0DFF363636B60303030A2D2D2DD60C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF0C0C0CFE1B1B1BFF0D0D0D2900000000000000000606
              0618272727FE0D0D0DFF0D0D0DFF0D0D0DFE0D0D0DFF0D0D0DFF0D0D0DFE1111
              11FF333333A702020206000000002C2C2CD60D0D0DFE0D0D0DFF0D0D0DFF0D0D
              0DFE0D0D0DFF0D0D0DFF0D0D0DFE171717FF0E0E0E3000000000000000000606
              0618282828FE0F0F0FFE0F0F0FFE0F0F0FFE0F0F0FFE0F0F0FFE141414FE3030
              3098010101030000000000000000292929752B2B2B8B2B2B2B8B383838A81010
              10FE0F0F0FFE0F0F0FFE0F0F0FFE181818FE0E0E0E3000000000000000000606
              0618292929FE111111FF111111FF111111FE111111FF1A1A1AFE2B2B2B870000
              00000000000000000000000000000000000000000000000000001A1A1A3F1313
              13FE111111FF111111FF111111FE191919FF0E0E0E3000000000000000000606
              06182A2A2AFE131313FF131313FF131313FE1F1F1FFD26262675000000000000
              00000000000000000000000000000000000000000000000000001919193F1515
              15FE131313FF131313FF131313FE1B1B1BFF0E0E0E3000000000000000000606
              06182C2C2CFE151515FF151515FF232323FB2020206500000000000000000000
              00000000000000000000000000000000000000000000000000001919193F1717
              17FE151515FF151515FF151515FE1D1D1DFF0E0E0E3000000000000000000606
              06182E2E2EFE181818FE181818FE242424FB1E1E1E6500000000000000000000
              00000000000000000000000000000000000000000000000000001919193F1919
              19FE181818FE181818FE181818FE1F1F1FFE0E0E0E3000000000000000000606
              0618303030FE1B1B1BFF1B1B1BFF1B1B1BFE252525FD22222276000000000000
              00000000000000000000000000000000000000000000000000001919193F1C1C
              1CFE1B1B1BFF1B1B1BFF1B1B1BFE212121FF0E0E0E3000000000000000000606
              0618323232FE1D1D1DFE1D1D1DFE1E1E1EFE1D1D1DFE252525FE282828870000
              00000000000000000000000000000000000000000000000000001919193F1E1E
              1EFE1D1D1DFE1D1D1DFE1E1E1EFE242424FE0E0E0E3000000000000000000606
              0618343434FE202020FF202020FF202020FE202020FF202020FF242424FE2E2E
              2E98010101030000000000000000272727752B2B2B8B2B2B2B8B393939A82121
              21FE202020FF202020FF202020FE262626FF0E0E0E3000000000000000000606
              0618373737FE232323FF232323FF232323FE232323FF232323FF232323FE2525
              25FF343434A70202020600000000363636D6222222FE222222FF222222FF2323
              23FE232323FF232323FF232323FE292929FF0F0F0F3000000000000000000505
              05123D3D3DFE252525FE252525FE252525FE252525FE252525FE252525FE2525
              25FE252525FE383838B60303030A373737D6252525FE252525FE252525FE2525
              25FE252525FE252525FE252525FE2E2E2EFE0D0D0D2900000000000000000000
              0001404040DE272727FF272727FF272727FE282828FF272727FF272727FE2828
              28FF272727FF262626FF3C3C3CC3424242E1272727FE282828FF272727FF2727
              27FE282828FF272727FF272727FE3E3E3EF00202020700000000000000000000
              00002F2F2F75292929FF2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A2AFE2A2A
              2AFF2A2A2AFF2A2A2AFF292929FE2B2B2BFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A
              2AFE2A2A2AFF2A2A2AFF282828FE3131318D0000000000000000000000000000
              000001010104454545B62A2A2AFE2B2B2BFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B
              2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2B2B
              2BFE2B2B2BFE292929FE434343C70404040B0000000000000000000000000000
              000000000000020202053232327A464646E53D3D3DFF383838FF383838FE3838
              38FF383838FF383838FF383838FE383838FF383838FE383838FF383838FF3C3C
              3CFE464646EB343434870404040A000000000000000000000000000000000000
              0000000000000000000000000000010101020A0A0A1B0E0E0E240E0E0E240E0E
              0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240B0B
              0B1E010101040000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000}
            OptionsImage.ImageIndex = 5
            OptionsImage.Layout = blGlyphRight
            ParentBiDiMode = False
            TabOrder = 0
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object bPrev: TcxButton
            Left = 79
            Top = 5
            Width = 62
            Height = 26
            Caption = 'Prev'
            Enabled = False
            OptionsImage.Glyph.Data = {
              36090000424D3609000000000000360000002800000018000000180000000100
              2000000000000009000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000020707071B0A0A0A240A0A0A240A0A
              0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240808
              081E010101040000000000000000000000000000000000000000000000000000
              000000000000010101052929297A303030E5252525FE1F1F1FFE1F1F1FFE1F1F
              1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE2323
              23FE2F2F2FEB2A2A2A880303030A000000000000000000000000000000000000
              000001010104373737B60E0E0EFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF353535C80303030B0000000000000000000000000000
              0000282828750E0E0EFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF0C0C0CFE2929298D0000000000000000000000000000
              0001323232DE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C
              0CFE0C0C0CFE2D2D2DEE353535D8353535D8353535D8353535D8353535D83939
              39E0111111FE0C0C0CFE0C0C0CFE2D2D2DF00202020700000000000000000505
              05122B2B2BFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF303030DC0A0A0A1E000000000000000000000000000000000404040B3737
              37BF0C0C0CFF0C0C0CFF0C0C0CFE1B1B1BFF0D0D0D2900000000000000000606
              0618272727FE0D0D0DFF0D0D0DFF0D0D0DFE0D0D0DFF0D0D0DFF0D0D0DFE2F2F
              2FDC0A0A0A1F000000000000000000000000000000000303030B353535BE0E0E
              0EFE0D0D0DFF0D0D0DFF0D0D0DFE171717FF0E0E0E3000000000000000000606
              0618282828FE0F0F0FFE0F0F0FFE0F0F0FFE0F0F0FFE0F0F0FFE303030DD0A0A
              0A1E000000000000000000000000000000000303030B353535BF0F0F0FFE0F0F
              0FFE0F0F0FFE0F0F0FFE0F0F0FFE181818FE0E0E0E3000000000000000000606
              0618292929FE111111FF111111FF111111FE101010FF303030DC0A0A0A1E0000
              00000000000000000000000000000303030B353535BF111111FF111111FF1111
              11FE111111FF111111FF111111FE191919FF0E0E0E3000000000000000000606
              06182A2A2AFE131313FF131313FF131313FE303030DC0A0A0A1F000000000000
              000000000000000000000303030B353535BE131313FE131313FF131313FF1313
              13FE131313FF131313FF131313FE1B1B1BFF0E0E0E3000000000000000000606
              06182C2C2CFE151515FF151515FF323232DD0909091E00000000000000000000
              0000000000000303030B363636BF151515FF151515FE151515FF151515FF1515
              15FE151515FF151515FF151515FE1D1D1DFF0E0E0E3000000000000000000606
              06182E2E2EFE181818FE181818FE323232BF0303030A00000000000000000000
              0000000000000B0B0B1C363636DE171717FE181818FE181818FE181818FE1818
              18FE181818FE181818FE181818FE1F1F1FFE0E0E0E3000000000000000000606
              0618303030FE1B1B1BFF1B1B1BFF1A1A1AFE343434BC0303030B000000000000
              000000000000000000000D0D0D20383838DE1A1A1AFE1B1B1BFF1B1B1BFF1B1B
              1BFE1B1B1BFF1B1B1BFF1B1B1BFE212121FF0E0E0E3000000000000000000606
              0618323232FE1D1D1DFE1D1D1DFE1E1E1EFE1D1D1DFE353535BC0303030A0000
              00000000000000000000000000000D0D0D20393939DE1D1D1DFE1D1D1DFE1E1E
              1EFE1D1D1DFE1D1D1DFE1E1E1EFE242424FE0E0E0E3000000000000000000606
              0618343434FE202020FF202020FF202020FE202020FF1F1F1FFF373737BD0303
              030A000000000000000000000000000000000D0D0D1F3B3B3BDE1F1F1FFF2020
              20FE202020FF202020FF202020FE262626FF0E0E0E3000000000000000000606
              0618373737FE232323FF232323FF232323FE232323FF232323FF222222FE3838
              38BC0303030B000000000000000000000000000000000D0D0D203C3C3CDE2222
              22FE232323FF232323FF232323FE292929FF0F0F0F3000000000000000000505
              05123D3D3DFE252525FE252525FE252525FE252525FE252525FE252525FE2424
              24FE3A3A3ABC0303030A000000000000000000000000000000000D0D0D203F3F
              3FDE252525FE252525FE252525FE2E2E2EFE0D0D0D2900000000000000000000
              0001404040DE272727FF272727FF272727FE282828FF272727FF272727FE2828
              28FF272727FF3B3B3BCD323232A3323232A3323232A3323232A3323232A34242
              42C02B2B2BFF272727FF272727FE3E3E3EF00202020700000000000000000000
              00002F2F2F75292929FF2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A2AFE2A2A
              2AFF2A2A2AFF2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A
              2AFE2A2A2AFF2A2A2AFF282828FE3131318D0000000000000000000000000000
              000001010104454545B62A2A2AFE2B2B2BFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B
              2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2B2B
              2BFE2B2B2BFE292929FE434343C70404040B0000000000000000000000000000
              000000000000020202053232327A464646E53D3D3DFF383838FF383838FE3838
              38FF383838FF383838FF383838FE383838FF383838FE383838FF383838FF3C3C
              3CFE464646EB343434870404040A000000000000000000000000000000000000
              0000000000000000000000000000010101020A0A0A1B0E0E0E240E0E0E240E0E
              0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240B0B
              0B1E010101040000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000}
            OptionsImage.ImageIndex = 1
            OptionsImage.Layout = blGlyphRight
            TabOrder = 1
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lStatus: TcxLabel
            Left = 152
            Top = 10
            Hint = 'Left-Click select open visit.'
            AutoSize = False
            Caption = '------------'
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -12
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TextStyle = [fsBold]
            Style.IsFontAssigned = True
            Properties.Alignment.Horz = taCenter
            Properties.Alignment.Vert = taVCenter
            Properties.LabelEffect = cxleCool
            Transparent = True
            Height = 18
            Width = 82
            AnchorX = 193
            AnchorY = 19
          end
          object bNext: TcxButton
            Left = 241
            Top = 5
            Width = 64
            Height = 26
            Caption = 'Next'
            Enabled = False
            OptionsImage.Glyph.Data = {
              36090000424D3609000000000000360000002800000018000000180000000100
              2000000000000009000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000020707071B0A0A0A240A0A0A240A0A
              0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240808
              081E010101040000000000000000000000000000000000000000000000000000
              000000000000010101052929297A303030E5252525FE1F1F1FFE1F1F1FFE1F1F
              1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE2323
              23FE2F2F2FEB2A2A2A880303030A000000000000000000000000000000000000
              000001010104373737B60E0E0EFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF353535C80303030B0000000000000000000000000000
              0000282828750E0E0EFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF0C0C0CFE2929298D0000000000000000000000000000
              0001323232DE0C0C0CFE0C0C0CFE0C0C0CFE393939E4353535D8353535D83535
              35D8353535D8353535D8323232EA0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C
              0CFE0C0C0CFE0C0C0CFE0C0C0CFE2D2D2DF00202020700000000000000000505
              05122B2B2BFE0C0C0CFF0C0C0CFF0C0C0CFE323232CE07070714000000000000
              0000000000000000000007070714383838CF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF0C0C0CFE1B1B1BFF0D0D0D2900000000000000000606
              0618272727FE0D0D0DFF0D0D0DFF0D0D0DFE0D0D0DFF303030CE060606140000
              000000000000000000000000000007070714373737CF0D0D0DFF0D0D0DFF0D0D
              0DFE0D0D0DFF0D0D0DFF0D0D0DFE171717FF0E0E0E3000000000000000000606
              0618282828FE0F0F0FFE0F0F0FFE0F0F0FFE0F0F0FFE0F0F0FFE303030CE0606
              06130000000000000000000000000000000007070714373737CF0F0F0FFE0F0F
              0FFE0F0F0FFE0F0F0FFE0F0F0FFE181818FE0E0E0E3000000000000000000606
              0618292929FE111111FF111111FF111111FE111111FF111111FF101010FE3030
              30CE060606140000000000000000000000000000000007070714373737CF1010
              10FE111111FF111111FF111111FE191919FF0E0E0E3000000000000000000606
              06182A2A2AFE131313FF131313FF131313FE131313FF131313FF131313FE1313
              13FF313131CE0606061400000000000000000000000000000000070707143838
              38CF121212FF131313FF131313FE1B1B1BFF0E0E0E3000000000000000000606
              06182C2C2CFE151515FF151515FF151515FE151515FF151515FF151515FE1515
              15FF151515FF323232CE06060613000000000000000000000000000000000707
              0714393939CF151515FF151515FE1D1D1DFF0E0E0E3000000000000000000606
              06182E2E2EFE181818FE181818FE181818FE181818FE181818FE181818FE1818
              18FE181818FE2F2F2FE90F0F0F29000000000000000000000000000000000101
              0105363636AD181818FE181818FE1F1F1FFE0E0E0E3000000000000000000606
              0618303030FE1B1B1BFF1B1B1BFF1B1B1BFE1B1B1BFF1B1B1BFF1B1B1BFE1A1A
              1AFF313131E81010102D00000000000000000000000000000000010101053535
              35AA1C1C1CFF1B1B1BFF1B1B1BFE212121FF0E0E0E3000000000000000000606
              0618323232FE1D1D1DFE1D1D1DFE1E1E1EFE1D1D1DFE1D1D1DFE1D1D1DFE3232
              32E91010102D0000000000000000000000000000000001010105363636AA1F1F
              1FFE1D1D1DFE1D1D1DFE1E1E1EFE242424FE0E0E0E3000000000000000000606
              0618343434FE202020FF202020FF202020FE202020FF1F1F1FFF343434E91010
              102C0000000000000000000000000000000002020205373737AA212121FF2020
              20FE202020FF202020FF202020FE262626FF0E0E0E3000000000000000000606
              0618373737FE232323FF232323FF232323FE222222FF373737E91010102D0000
              000000000000000000000000000002020205393939AA232323FF232323FF2323
              23FE232323FF232323FF232323FE292929FF0F0F0F3000000000000000000505
              05123D3D3DFE252525FE252525FE252525FE393939E91010102D000000000000
              00000000000000000000020202053A3A3AAA262626FE252525FE252525FE2525
              25FE252525FE252525FE252525FE2E2E2EFE0D0D0D2900000000000000000000
              0001404040DE272727FF272727FF272727FE444444C9323232A3323232A33232
              32A3323232A3323232A33C3C3CC5282828FF272727FE282828FF272727FF2727
              27FE282828FF272727FF272727FE3E3E3EF00202020700000000000000000000
              00002F2F2F75292929FF2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A2AFE2A2A
              2AFF2A2A2AFF2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A
              2AFE2A2A2AFF2A2A2AFF282828FE3131318D0000000000000000000000000000
              000001010104454545B62A2A2AFE2B2B2BFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B
              2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2B2B
              2BFE2B2B2BFE292929FE434343C70404040B0000000000000000000000000000
              000000000000020202053232327A464646E53D3D3DFF383838FF383838FE3838
              38FF383838FF383838FF383838FE383838FF383838FE383838FF383838FF3C3C
              3CFE464646EB343434870404040A000000000000000000000000000000000000
              0000000000000000000000000000010101020A0A0A1B0E0E0E240E0E0E240E0E
              0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240B0B
              0B1E010101040000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000}
            OptionsImage.ImageIndex = 0
            TabOrder = 3
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object bLast: TcxButton
            Left = 308
            Top = 5
            Width = 64
            Height = 26
            Caption = 'Last'
            Enabled = False
            OptionsImage.Glyph.Data = {
              36090000424D3609000000000000360000002800000018000000180000000100
              2000000000000009000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000020707071B0A0A0A240A0A0A240A0A
              0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240A0A0A240808
              081E010101040000000000000000000000000000000000000000000000000000
              000000000000010101052929297A303030E5252525FE1F1F1FFE1F1F1FFE1F1F
              1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE1F1F1FFE2323
              23FE2F2F2FEB2A2A2A880303030A000000000000000000000000000000000000
              000001010104373737B60E0E0EFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF353535C80303030B0000000000000000000000000000
              0000282828750E0E0EFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF0D0D0DFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF0C0C0CFE2929298D0000000000000000000000000000
              0001323232DE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C
              0CFE313131F1383838B30E0E0EFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C0CFE0C0C
              0CFE0C0C0CFE0C0C0CFE0C0C0CFE2D2D2DF00202020700000000000000000505
              05122B2B2BFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C0CFF0C0C0CFF0C0C0CFE0C0C
              0CFF2D2D2DED02020206393939A4101010FF0C0C0CFE0C0C0CFF0C0C0CFF0C0C
              0CFE0C0C0CFF0C0C0CFF0C0C0CFE1B1B1BFF0D0D0D2900000000000000000606
              0618272727FE0D0D0DFF0D0D0DFF0D0D0DFE0D0D0DFF0D0D0DFF0D0D0DFE0D0D
              0DFF2D2D2DED000000010101010234343493151515FE0D0D0DFF0D0D0DFF0D0D
              0DFE0D0D0DFF0D0D0DFF0D0D0DFE171717FF0E0E0E3000000000000000000606
              0618282828FE0F0F0FFE0F0F0FFE0F0F0FFE0F0F0FFE373737B32B2B2B8B2B2B
              2B8B2D2D2D820000000000000000000000012F2F2F821A1A1AFE0F0F0FFE0F0F
              0FFE0F0F0FFE0F0F0FFE0F0F0FFE181818FE0E0E0E3000000000000000000606
              0618292929FE111111FF111111FF111111FE101010FF1F1F1F57000000000000
              00000000000000000000000000000000000000000000292929711F1F1FFD1111
              11FE111111FF111111FF111111FE191919FF0E0E0E3000000000000000000606
              06182A2A2AFE131313FF131313FF131313FE121212FF1F1F1F57000000000000
              0000000000000000000000000000000000000000000000000000232323612424
              24FA131313FF131313FF131313FE1B1B1BFF0E0E0E3000000000000000000606
              06182C2C2CFE151515FF151515FF151515FE141414FF1E1E1E57000000000000
              0000000000000000000000000000000000000000000000000000000000001E1E
              1E51292929F7151515FF151515FE1D1D1DFF0E0E0E3000000000000000000606
              06182E2E2EFE181818FE181818FE181818FE171717FE1F1F1F57000000000000
              0000000000000000000000000000000000000000000000000000000000001A1A
              1A51292929F7181818FE181818FE1F1F1FFE0E0E0E3000000000000000000606
              0618303030FE1B1B1BFF1B1B1BFF1B1B1BFE191919FF1F1F1F57000000000000
              00000000000000000000000000000000000000000000000000001E1E1E612828
              28FA1B1B1BFF1B1B1BFF1B1B1BFE212121FF0E0E0E3000000000000000000606
              0618323232FE1D1D1DFE1D1D1DFE1E1E1EFE1C1C1CFE1F1F1F57000000000000
              0000000000000000000000000000000000000000000024242471292929FD1D1D
              1DFE1D1D1DFE1D1D1DFE1E1E1EFE242424FE0E0E0E3000000000000000000606
              0618343434FE202020FF202020FF202020FE1F1F1FFF383838B32B2B2B8B2B2B
              2B8B2B2B2B820000000000000000000000012B2B2B82282828FE202020FF2020
              20FE202020FF202020FF202020FE262626FF0E0E0E3000000000000000000606
              0618373737FE232323FF232323FF232323FE232323FF222222FF222222FE2222
              22FF393939ED000000010101010231313193282828FE232323FF232323FF2323
              23FE232323FF232323FF232323FE292929FF0F0F0F3000000000000000000505
              05123D3D3DFE252525FE252525FE252525FE252525FE252525FE252525FE2525
              25FE3B3B3BED02020206373737A4272727FE252525FE252525FE252525FE2525
              25FE252525FE252525FE252525FE2E2E2EFE0D0D0D2900000000000000000000
              0001404040DE272727FF272727FF272727FE282828FF272727FF272727FE2828
              28FF414141F13A3A3AB3282828FE272727FF272727FE282828FF272727FF2727
              27FE282828FF272727FF272727FE3E3E3EF00202020700000000000000000000
              00002F2F2F75292929FF2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A2AFE2A2A
              2AFF2B2B2BFF2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFE2A2A2AFF2A2A2AFF2A2A
              2AFE2A2A2AFF2A2A2AFF282828FE3131318D0000000000000000000000000000
              000001010104454545B62A2A2AFE2B2B2BFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B
              2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2C2C2CFE2B2B2BFE2B2B2BFE2B2B
              2BFE2B2B2BFE292929FE434343C70404040B0000000000000000000000000000
              000000000000020202053232327A464646E53D3D3DFF383838FF383838FE3838
              38FF383838FF383838FF383838FE383838FF383838FE383838FF383838FF3C3C
              3CFE464646EB343434870404040A000000000000000000000000000000000000
              0000000000000000000000000000010101020A0A0A1B0E0E0E240E0E0E240E0E
              0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240E0E0E240B0B
              0B1E010101040000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000}
            OptionsImage.ImageIndex = 6
            TabOrder = 4
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object cxButton15: TcxButton
            Left = 500
            Top = 5
            Width = 122
            Height = 27
            Caption = 'Search Date'
            LookAndFeel.NativeStyle = False
            OptionsImage.ImageIndex = 4
            TabOrder = 5
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object deVisitDate: TcxDateEdit
            Left = 378
            Top = 5
            TabStop = False
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 6
            Width = 118
          end
        end
        object WPViewPDF1: TWPViewPDF
          Left = 1
          Top = 37
          Width = 375
          Height = 648
          ViewControls = [wpVertScrollBar, wpHorzScrollBar, wpPropertyPanel, wpNavigationPanel, wpViewPanel]
          ViewOptions = [wpSelectPage, wpPageMultiSelection, wpShowPageSelection, wpHighlightFields, wpAllowPageDragging, wpInteractiveThumbnails]
          SecurityOptions = []
          AllowMovePages = False
          Align = alClient
        end
        object Panel1: TPanel
          Left = 1
          Top = 685
          Width = 375
          Height = 30
          Align = alBottom
          TabOrder = 2
          object cxLabel4: TcxLabel
            Left = 20
            Top = 3
            Caption = 'Page'
            ParentFont = False
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -15
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel3: TcxLabel
            Left = 62
            Top = 3
            Caption = '--'
            ParentFont = False
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -15
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel2: TcxLabel
            Left = 224
            Top = 3
            Caption = '--'
            ParentFont = False
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -15
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel5: TcxLabel
            Left = 149
            Top = 3
            Caption = 'Max Page'
            ParentFont = False
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -15
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            Transparent = True
          end
        end
      end
    end
  end
  object spMain: TcxSplitter
    Left = 385
    Top = 0
    Width = 6
    Height = 724
    Control = cxPageControl2
  end
  object cds_icd10h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 583
    Top = 90
  end
  object cds_icd10d: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 506
    Top = 239
  end
  object cds_icd9: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 458
    Top = 250
  end
  object al_list: TActionList
    Left = 467
    Top = 322
    object ac_search: TAction
      Caption = #3588#3657#3609#3627#3634
      OnExecute = ac_searchExecute
    end
    object ac_edit: TAction
      Caption = #3649#3585#3657#3652#3586' F3'
      ShortCut = 114
      OnExecute = ac_editExecute
    end
    object ac_save: TAction
      Caption = #3610#3633#3609#3607#3638#3585' F5'
      ShortCut = 116
      OnExecute = ac_saveExecute
    end
    object ac_cancel: TAction
      Caption = #3618#3585#3648#3621#3636#3585' F4'
      ShortCut = 115
      OnExecute = ac_cancelExecute
    end
    object ac_del: TAction
      Caption = #3621#3610
    end
    object ac_clear: TAction
      Caption = #3621#3657#3634#3591#3588#3656#3634' F7'
      ShortCut = 118
      OnExecute = ac_clearExecute
    end
    object ac_recept: TAction
      Caption = #3619#3633#3610#3610#3633#3605#3619#3588#3639#3609' F6'
      ShortCut = 117
      OnExecute = ac_receptExecute
    end
    object at_scan: TAction
      Caption = 'Scan'
      OnExecute = at_scanExecute
    end
    object atOpdScan: TAction
      Caption = 'View OPD Scan'
      OnExecute = atOpdScanExecute
    end
    object at_generate: TAction
      Caption = 'Gen PDF'
      OnExecute = at_generateExecute
    end
    object at_autogen_pdf: TAction
      Caption = 'Autogen'
      OnExecute = at_autogen_pdfExecute
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 499
    Top = 55
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 679
    Top = 88
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 616
    Top = 7
  end
  object cds_search1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 738
    Top = 102
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 369
    Top = 72
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 8421631
      TextColor = clWhite
    end
  end
  object siLang1: TsiLang
    Version = '6.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDispatcher = dm_master.siLangDispatcher1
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
    Left = 140
    Top = 163
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A005400460072006D004900430044003100300039004F005000
      44000100250E070E2000490043004400310030002C002000390020001C0E390E
      490E1B0E480E270E220E190E2D0E010E010001000D000A006300780054006100
      6200530068006500650074003100010063007800540061006200530068006500
      650074003100010001000D000A004C006100620065006C0031000100150E310E
      490E070E410E150E480E270E310E190E170E350E480E20003A00010001000D00
      0A004C006100620065006C0032000100470048004E0020003A00010001000D00
      0A004C006100620065006C00330001000A0E370E480E2D0E20002D0020002A0E
      010E380E250E010001000D000A004C006100620065006C0038000100400E250E
      020E170E350E480E430E1A0E220E320E010001000D000A004C00610062006500
      6C003500010056004E00010001000D000A004C006100620065006C0037000100
      0A0E370E480E2D0E410E1E0E170E220E4C0E010001000D000A004C0061006200
      65006C0039000100230E2B0E310E2A0E410E1E0E170E220E4C0E010001000D00
      0A004C006100620065006C00310030000100230E2B0E310E2A0E420E230E040E
      010001000D000A004C006100620065006C003100310001000A0E370E480E2D0E
      420E230E040E010001000D000A004C006100620065006C003100320001000A0E
      190E340E140E020E2D0E070E420E230E040E010001000D000A004C0061006200
      65006C0031003300010031002E00010001000D000A004C006100620065006C00
      31003400010032002E00010001000D000A004C006100620065006C0031003500
      010033002E00010001000D000A004C006100620065006C003100360001003400
      2E00010001000D000A004C006100620065006C0031003800010035002E000100
      01000D000A004C006100620065006C0031003900010036002E00010001000D00
      0A004C006100620065006C0032003000010037002E00010001000D000A004C00
      6100620065006C0032003100010038002E00010001000D000A004C0061006200
      65006C003100370001002A0E320E400E2B0E150E380E010E320E230E1A0E320E
      140E400E080E470E1A0E200E320E220E190E2D0E010E010001000D000A004C00
      6100620065006C0032003200010031002E00010001000D000A004C0061006200
      65006C0032003300010032002E00010001000D000A004C006100620065006C00
      320034000100500072006F006300650064007500720065007300010001000D00
      0A004C006100620065006C0032003500010031002E00010001000D000A004C00
      6100620065006C0032003600010032002E00010001000D000A004C0061006200
      65006C0032003700010033002E00010001000D000A004C006100620065006C00
      320038000100410E1E0E170E220E4C0E010001000D000A004C00610062006500
      6C003400010048004E0020003A00010001000D000A004C006100620065006C00
      36000100080E320E010E20003A00010001000D000A004C006100620065006C00
      320039000100160E360E070E270E310E190E170E350E480E20003A0001000100
      0D000A006300780047007200690064003100440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E00380001002A0E160E320E
      190E300E010001000D000A006300780047007200690064003100440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003300
      0100270E310E190E170E350E480E210E320E230E310E1A0E010E320E230E230E
      310E010E290E320E010001000D000A0063007800470072006900640031004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E003100010056004E00010001000D000A006300780047007200690064003100
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0034000100400E250E020E170E350E480E430E1A0E220E320E01000100
      0D000A006300780047007200690064003100440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E00350001000A0E370E480E
      2D0E2D00190E320E210E2A0E010E380E250E010001000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E00320001002A0E340E170E180E340E4C0E01000100
      0D000A006300780047007200690064003100440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E0036000100410E1E0E170E
      220E4C0E010001000D000A006300780047007200690064003100440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003700
      01002D0E320E220E380E010001000D000A006300780047007200690064003100
      4C006500760065006C0031000100010001000D000A00610063005F0073006500
      61007200630068000100040E490E190E2B0E320E010001000D000A0061006300
      5F0065006400690074000100410E010E490E440E020E20004600330001000100
      0D000A00610063005F00730061007600650001001A0E310E190E170E360E010E
      200046003500010001000D000A00610063005F00630061006E00630065006C00
      0100220E010E400E250E340E010E200046003400010001000D000A0061006300
      5F00640065006C000100250E1A0E010001000D000A00610063005F0063006C00
      6500610072000100250E490E320E070E040E480E320E20004600370001000100
      0D000A00610063005F007200650063006500700074000100230E310E1A0E1A0E
      310E150E230E040E370E190E200046003600010001000D000A00730074004800
      69006E00740073005F0055006E00690063006F00640065000D000A0054004600
      72006D004900430044003100300039004F00500044000100010001000D000A00
      63007800500061006700650043006F006E00740072006F006C00310001000100
      01000D000A006300780054006100620053006800650065007400310001000100
      01000D000A004C006100620065006C0031000100010001000D000A004C006100
      620065006C0032000100010001000D000A004C006100620065006C0033000100
      010001000D000A004C006100620065006C0038000100010001000D000A004C00
      6100620065006C0035000100010001000D000A004C006100620065006C003700
      0100010001000D000A004C006100620065006C0039000100010001000D000A00
      4C006100620065006C00310030000100010001000D000A004C00610062006500
      6C00310031000100010001000D000A004C006100620065006C00310032000100
      010001000D000A004C006100620065006C00310033000100010001000D000A00
      4C006100620065006C00310034000100010001000D000A004C00610062006500
      6C00310035000100010001000D000A004C006100620065006C00310036000100
      010001000D000A004C006100620065006C00310038000100010001000D000A00
      4C006100620065006C00310039000100010001000D000A004C00610062006500
      6C00320030000100010001000D000A004C006100620065006C00320031000100
      010001000D000A004C006100620065006C00310037000100010001000D000A00
      4C006100620065006C00320032000100010001000D000A004C00610062006500
      6C00320033000100010001000D000A004C006100620065006C00320034000100
      010001000D000A004C006100620065006C00320035000100010001000D000A00
      4C006100620065006C00320036000100010001000D000A004C00610062006500
      6C00320037000100010001000D000A004C006100620065006C00320038000100
      010001000D000A004C006100620065006C0034000100010001000D000A004C00
      6100620065006C0036000100010001000D000A004C006100620065006C003200
      39000100010001000D000A00640065005F006400610074006500010001000100
      0D000A0065005F0068006E000100010001000D000A0065005F00700074006E00
      61006D0065000100010001000D000A00630065005F006100730067006E000100
      010001000D000A00630065005F0076006E000100010001000D000A0065005F00
      64006F0063005F006400650073000100010001000D000A0065005F0064006900
      730065005F0064006500730031000100010001000D000A00630065005F007400
      7900700065005F0064006500730031000100010001000D000A00630065005F00
      74007900700065005F006300640031000100010001000D000A0065005F006400
      6900730065005F0064006500730032000100010001000D000A00630065005F00
      74007900700065005F0064006500730032000100010001000D000A0063006500
      5F0074007900700065005F006300640032000100010001000D000A0065005F00
      64006900730065005F0064006500730033000100010001000D000A0063006500
      5F0074007900700065005F0064006500730033000100010001000D000A006300
      65005F0074007900700065005F006300640033000100010001000D000A006500
      5F0064006900730065005F0064006500730034000100010001000D000A006300
      65005F0074007900700065005F0064006500730034000100010001000D000A00
      630065005F0074007900700065005F006300640034000100010001000D000A00
      65005F0064006900730065005F0064006500730035000100010001000D000A00
      630065005F0074007900700065005F0064006500730035000100010001000D00
      0A00630065005F0074007900700065005F006300640035000100010001000D00
      0A0065005F0064006900730065005F0064006500730036000100010001000D00
      0A00630065005F0074007900700065005F006400650073003600010001000100
      0D000A00630065005F0074007900700065005F00630064003600010001000100
      0D000A0065005F0064006900730065005F006400650073003700010001000100
      0D000A00630065005F0074007900700065005F00640065007300370001000100
      01000D000A00630065005F0074007900700065005F0063006400370001000100
      01000D000A0065005F0064006900730065005F00640065007300380001000100
      01000D000A00630065005F0074007900700065005F0064006500730038000100
      010001000D000A00630065005F0074007900700065005F006300640038000100
      010001000D000A0065005F0064006900730065005F0064006500730039000100
      010001000D000A0065005F0064006900730065005F0064006500730031003000
      0100010001000D000A0065005F006F0072005F00640065007300310001000100
      01000D000A0065005F006F0072005F0064006500730032000100010001000D00
      0A0065005F006F0072005F0064006500730033000100010001000D000A006500
      5F0064006F0063005F0064006500730031000100010001000D000A0065005F00
      64006F0063005F0064006500730032000100010001000D000A0065005F006400
      6F0063005F0064006500730033000100010001000D000A006300780047007200
      6900640031000100010001000D000A0065005F006C0068006E00010001000100
      0D000A00730065005F006200650074007700650065006E000100010001000D00
      0A00640065005F0074006F0064006100740065000100010001000D000A006200
      65005F0064006900730065005F006300640031000100010001000D000A006200
      65005F0064006900730065005F006300640032000100010001000D000A006200
      65005F0064006900730065005F006300640033000100010001000D000A006200
      65005F0064006900730065005F006300640034000100010001000D000A006200
      65005F0064006900730065005F006300640035000100010001000D000A006200
      65005F0064006900730065005F006300640036000100010001000D000A006200
      65005F0064006900730065005F006300640037000100010001000D000A006200
      65005F0064006900730065005F006300640038000100010001000D000A006200
      65005F0064006900730065005F006300640039000100010001000D000A006200
      65005F0064006900730065005F0063006400310030000100010001000D000A00
      620065005F006F0072005F006300640031000100010001000D000A0062006500
      5F006F0072005F006300640032000100010001000D000A00620065005F006F00
      72005F006300640033000100010001000D000A00620065005F0064006F006300
      5F00630064000100010001000D000A00620065005F0064006F0063005F006300
      640031000100010001000D000A00620065005F0064006F0063005F0063006400
      32000100010001000D000A00620065005F0064006F0063005F00630064003300
      0100010001000D000A00610063005F0073006500610072006300680001000100
      01000D000A00610063005F0065006400690074000100010001000D000A006100
      63005F0073006100760065000100010001000D000A00610063005F0063006100
      6E00630065006C000100010001000D000A00610063005F00640065006C000100
      010001000D000A00610063005F0063006C006500610072000100010001000D00
      0A00610063005F007200650063006500700074000100010001000D000A007300
      740044006900730070006C00610079004C006100620065006C0073005F005500
      6E00690063006F00640065000D000A007300740046006F006E00740073005F00
      55006E00690063006F00640065000D000A005400460072006D00490043004400
      3100300039004F005000440001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A004C006100
      620065006C00330001004D0053002000530061006E0073002000530065007200
      6900660001005400610068006F006D00610001000D000A004C00610062006500
      6C00380001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D00610001000D000A004C006100620065006C003500
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A004C006100620065006C00370001004D00
      53002000530061006E0073002000530065007200690066000100540061006800
      6F006D00610001000D000A004C006100620065006C00390001004D0053002000
      530061006E00730020005300650072006900660001005400610068006F006D00
      610001000D000A004C006100620065006C003100300001004D00530020005300
      61006E00730020005300650072006900660001005400610068006F006D006100
      01000D000A004C006100620065006C003100310001004D005300200053006100
      6E00730020005300650072006900660001005400610068006F006D0061000100
      0D000A004C006100620065006C003100320001004D0053002000530061006E00
      730020005300650072006900660001005400610068006F006D00610001000D00
      0A004C006100620065006C003100370001004D0053002000530061006E007300
      20005300650072006900660001005400610068006F006D00610001000D000A00
      4C006100620065006C003200340001004D0053002000530061006E0073002000
      5300650072006900660001005400610068006F006D00610001000D000A004C00
      6100620065006C003200380001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A0063007800
      5300740079006C006500310001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A0073007400
      4D0075006C00740069004C0069006E00650073005F0055006E00690063006F00
      640065000D000A0065005F0068006E002E00500072006F007000650072007400
      6900650073002E004C006F006F006B00750070004900740065006D0073000100
      010001000D000A0065005F00700074006E0061006D0065002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A0065005F0064006F0063005F0064006500
      73002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A0065005F006400
      6900730065005F0064006500730031002E00500072006F007000650072007400
      6900650073002E004C006F006F006B00750070004900740065006D0073000100
      010001000D000A00630065005F0074007900700065005F006400650073003100
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0064006900
      730065005F0064006500730032002E00500072006F0070006500720074006900
      650073002E004C006F006F006B00750070004900740065006D00730001000100
      01000D000A00630065005F0074007900700065005F0064006500730032002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A0065005F00640069007300
      65005F0064006500730033002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A00630065005F0074007900700065005F0064006500730033002E005000
      72006F0070006500720074006900650073002E004C006F006F006B0075007000
      4900740065006D0073000100010001000D000A0065005F006400690073006500
      5F0064006500730034002E00500072006F007000650072007400690065007300
      2E004C006F006F006B00750070004900740065006D0073000100010001000D00
      0A00630065005F0074007900700065005F0064006500730034002E0050007200
      6F0070006500720074006900650073002E004C006F006F006B00750070004900
      740065006D0073000100010001000D000A0065005F0064006900730065005F00
      64006500730035002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      630065005F0074007900700065005F0064006500730035002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A0065005F0064006900730065005F006400
      6500730036002E00500072006F0070006500720074006900650073002E004C00
      6F006F006B00750070004900740065006D0073000100010001000D000A006300
      65005F0074007900700065005F0064006500730036002E00500072006F007000
      6500720074006900650073002E004C006F006F006B0075007000490074006500
      6D0073000100010001000D000A0065005F0064006900730065005F0064006500
      730037002E00500072006F0070006500720074006900650073002E004C006F00
      6F006B00750070004900740065006D0073000100010001000D000A0063006500
      5F0074007900700065005F0064006500730037002E00500072006F0070006500
      720074006900650073002E004C006F006F006B00750070004900740065006D00
      73000100010001000D000A0065005F0064006900730065005F00640065007300
      38002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A00630065005F00
      74007900700065005F0064006500730038002E00500072006F00700065007200
      74006900650073002E004C006F006F006B00750070004900740065006D007300
      0100010001000D000A0065005F0064006900730065005F006400650073003900
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0064006900
      730065005F00640065007300310030002E00500072006F007000650072007400
      6900650073002E004C006F006F006B00750070004900740065006D0073000100
      010001000D000A0065005F006F0072005F0064006500730031002E0050007200
      6F0070006500720074006900650073002E004C006F006F006B00750070004900
      740065006D0073000100010001000D000A0065005F006F0072005F0064006500
      730032002E00500072006F0070006500720074006900650073002E004C006F00
      6F006B00750070004900740065006D0073000100010001000D000A0065005F00
      6F0072005F0064006500730033002E00500072006F0070006500720074006900
      650073002E004C006F006F006B00750070004900740065006D00730001000100
      01000D000A0065005F0064006F0063005F0064006500730031002E0050007200
      6F0070006500720074006900650073002E004C006F006F006B00750070004900
      740065006D0073000100010001000D000A0065005F0064006F0063005F006400
      6500730032002E00500072006F0070006500720074006900650073002E004C00
      6F006F006B00750070004900740065006D0073000100010001000D000A006500
      5F0064006F0063005F0064006500730033002E00500072006F00700065007200
      74006900650073002E004C006F006F006B00750070004900740065006D007300
      0100010001000D000A0065005F006C0068006E002E00500072006F0070006500
      720074006900650073002E004C006F006F006B00750070004900740065006D00
      73000100010001000D000A00620065005F0064006900730065005F0063006400
      31002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A00620065005F00
      64006900730065005F006300640032002E00500072006F007000650072007400
      6900650073002E004C006F006F006B00750070004900740065006D0073000100
      010001000D000A00620065005F0064006900730065005F006300640033002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A00620065005F0064006900
      730065005F006300640034002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A00620065005F0064006900730065005F006300640035002E0050007200
      6F0070006500720074006900650073002E004C006F006F006B00750070004900
      740065006D0073000100010001000D000A00620065005F006400690073006500
      5F006300640036002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      620065005F0064006900730065005F006300640037002E00500072006F007000
      6500720074006900650073002E004C006F006F006B0075007000490074006500
      6D0073000100010001000D000A00620065005F0064006900730065005F006300
      640038002E00500072006F0070006500720074006900650073002E004C006F00
      6F006B00750070004900740065006D0073000100010001000D000A0062006500
      5F0064006900730065005F006300640039002E00500072006F00700065007200
      74006900650073002E004C006F006F006B00750070004900740065006D007300
      0100010001000D000A00620065005F0064006900730065005F00630064003100
      30002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A00620065005F00
      6F0072005F006300640031002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A00620065005F006F0072005F006300640032002E00500072006F007000
      6500720074006900650073002E004C006F006F006B0075007000490074006500
      6D0073000100010001000D000A00620065005F006F0072005F00630064003300
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A00620065005F006400
      6F0063005F00630064002E00500072006F007000650072007400690065007300
      2E004C006F006F006B00750070004900740065006D0073000100010001000D00
      0A00620065005F0064006F0063005F006300640031002E00500072006F007000
      6500720074006900650073002E004C006F006F006B0075007000490074006500
      6D0073000100010001000D000A00620065005F0064006F0063005F0063006400
      32002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A00620065005F00
      64006F0063005F006300640033002E00500072006F0070006500720074006900
      650073002E004C006F006F006B00750070004900740065006D00730001000100
      01000D000A007300740044006C0067007300430061007000740069006F006E00
      73005F0055006E00690063006F00640065000D000A005700610072006E006900
      6E00670001005700610072006E0069006E006700010001000D000A0045007200
      72006F00720001004500720072006F007200010001000D000A0049006E006600
      6F0072006D006100740069006F006E00010049006E0066006F0072006D006100
      740069006F006E00010001000D000A0043006F006E006600690072006D000100
      43006F006E006600690072006D00010001000D000A0059006500730001002600
      590065007300010001000D000A004E006F00010026004E006F00010001000D00
      0A004F004B0001004F004B00010001000D000A00430061006E00630065006C00
      0100430061006E00630065006C00010001000D000A00410062006F0072007400
      01002600410062006F0072007400010001000D000A0052006500740072007900
      0100260052006500740072007900010001000D000A00490067006E006F007200
      650001002600490067006E006F0072006500010001000D000A0041006C006C00
      0100260041006C006C00010001000D000A004E006F00200054006F0020004100
      6C006C0001004E0026006F00200074006F00200041006C006C00010001000D00
      0A00590065007300200054006F00200041006C006C0001005900650073002000
      74006F002000260041006C006C00010001000D000A00480065006C0070000100
      2600480065006C007000010001000D000A007300740053007400720069006E00
      670073005F0055006E00690063006F00640065000D000A00730074004F007400
      68006500720053007400720069006E00670073005F0055006E00690063006F00
      640065000D000A005400460072006D004900430044003100300039004F005000
      44002E00480065006C007000460069006C0065000100010001000D000A006400
      65005F0064006100740065002E00500072006F00700065007200740069006500
      73002E0049006D0065004E0061006D0065000100010001000D000A0065005F00
      68006E002E00500072006F0070006500720074006900650073002E0049006D00
      65004E0061006D0065000100010001000D000A0065005F0068006E002E005400
      6500780074000100010001000D000A0065005F00700074006E0061006D006500
      2E00500072006F0070006500720074006900650073002E0049006D0065004E00
      61006D0065000100010001000D000A0065005F00700074006E0061006D006500
      2E0054006500780074000100010001000D000A00630065005F00610073006700
      6E002E00500072006F0070006500720074006900650073002E00440069007300
      70006C006100790046006F0072006D006100740001003000010001000D000A00
      630065005F006100730067006E002E00500072006F0070006500720074006900
      650073002E00450064006900740046006F0072006D0061007400010001000100
      0D000A00630065005F006100730067006E002E00500072006F00700065007200
      74006900650073002E0049006D0065004E0061006D0065000100010001000D00
      0A00630065005F006100730067006E002E00500072006F007000650072007400
      6900650073002E004E0075006C006C0053007400720069006E00670001000100
      01000D000A00630065005F0076006E002E00500072006F007000650072007400
      6900650073002E0044006900730070006C006100790046006F0072006D006100
      740001003000010001000D000A00630065005F0076006E002E00500072006F00
      70006500720074006900650073002E00450064006900740046006F0072006D00
      610074000100010001000D000A00630065005F0076006E002E00500072006F00
      70006500720074006900650073002E0049006D0065004E0061006D0065000100
      010001000D000A00630065005F0076006E002E00500072006F00700065007200
      74006900650073002E004E0075006C006C0053007400720069006E0067000100
      010001000D000A0065005F0064006F0063005F006400650073002E0050007200
      6F0070006500720074006900650073002E0049006D0065004E0061006D006500
      0100010001000D000A0065005F0064006F0063005F006400650073002E005400
      6500780074000100010001000D000A0065005F0064006900730065005F006400
      6500730031002E00500072006F0070006500720074006900650073002E004900
      6D0065004E0061006D0065000100010001000D000A0065005F00640069007300
      65005F0064006500730031002E0054006500780074000100010001000D000A00
      630065005F0074007900700065005F0064006500730031002E00500072006F00
      70006500720074006900650073002E0049006D0065004E0061006D0065000100
      010001000D000A00630065005F0074007900700065005F006400650073003100
      2E0054006500780074000100420E230E040E2B0E250E310E010E010001000D00
      0A00630065005F0074007900700065005F006300640031002E00500072006F00
      70006500720074006900650073002E0044006900730070006C00610079004600
      6F0072006D006100740001003000010001000D000A00630065005F0074007900
      700065005F006300640031002E00500072006F00700065007200740069006500
      73002E00450064006900740046006F0072006D00610074000100010001000D00
      0A00630065005F0074007900700065005F006300640031002E00500072006F00
      70006500720074006900650073002E0049006D0065004E0061006D0065000100
      010001000D000A00630065005F0074007900700065005F006300640031002E00
      500072006F0070006500720074006900650073002E004E0075006C006C005300
      7400720069006E0067000100010001000D000A0065005F006400690073006500
      5F0064006500730032002E00500072006F007000650072007400690065007300
      2E0049006D0065004E0061006D0065000100010001000D000A0065005F006400
      6900730065005F0064006500730032002E005400650078007400010001000100
      0D000A00630065005F0074007900700065005F0064006500730032002E005000
      72006F0070006500720074006900650073002E0049006D0065004E0061006D00
      65000100010001000D000A00630065005F0074007900700065005F0064006500
      730032002E0054006500780074000100420E230E040E230E480E270E210E0100
      01000D000A00630065005F0074007900700065005F006300640032002E005000
      72006F0070006500720074006900650073002E0044006900730070006C006100
      790046006F0072006D006100740001003000010001000D000A00630065005F00
      74007900700065005F006300640032002E00500072006F007000650072007400
      6900650073002E00450064006900740046006F0072006D006100740001000100
      01000D000A00630065005F0074007900700065005F006300640032002E005000
      72006F0070006500720074006900650073002E0049006D0065004E0061006D00
      65000100010001000D000A00630065005F0074007900700065005F0063006400
      32002E00500072006F0070006500720074006900650073002E004E0075006C00
      6C0053007400720069006E0067000100010001000D000A0065005F0064006900
      730065005F0064006500730033002E00500072006F0070006500720074006900
      650073002E0049006D0065004E0061006D0065000100010001000D000A006500
      5F0064006900730065005F0064006500730033002E0054006500780074000100
      010001000D000A00630065005F0074007900700065005F006400650073003300
      2E00500072006F0070006500720074006900650073002E0049006D0065004E00
      61006D0065000100010001000D000A00630065005F0074007900700065005F00
      64006500730033002E0054006500780074000100420E230E040E230E480E270E
      210E010001000D000A00630065005F0074007900700065005F00630064003300
      2E00500072006F0070006500720074006900650073002E004400690073007000
      6C006100790046006F0072006D006100740001003000010001000D000A006300
      65005F0074007900700065005F006300640033002E00500072006F0070006500
      720074006900650073002E00450064006900740046006F0072006D0061007400
      0100010001000D000A00630065005F0074007900700065005F00630064003300
      2E00500072006F0070006500720074006900650073002E0049006D0065004E00
      61006D0065000100010001000D000A00630065005F0074007900700065005F00
      6300640033002E00500072006F0070006500720074006900650073002E004E00
      75006C006C0053007400720069006E0067000100010001000D000A0065005F00
      64006900730065005F0064006500730034002E00500072006F00700065007200
      74006900650073002E0049006D0065004E0061006D0065000100010001000D00
      0A0065005F0064006900730065005F0064006500730034002E00540065007800
      74000100010001000D000A00630065005F0074007900700065005F0064006500
      730034002E00500072006F0070006500720074006900650073002E0049006D00
      65004E0061006D0065000100010001000D000A00630065005F00740079007000
      65005F0064006500730034002E0054006500780074000100420E230E040E230E
      480E270E210E010001000D000A00630065005F0074007900700065005F006300
      640034002E00500072006F0070006500720074006900650073002E0044006900
      730070006C006100790046006F0072006D006100740001003000010001000D00
      0A00630065005F0074007900700065005F006300640034002E00500072006F00
      70006500720074006900650073002E00450064006900740046006F0072006D00
      610074000100010001000D000A00630065005F0074007900700065005F006300
      640034002E00500072006F0070006500720074006900650073002E0049006D00
      65004E0061006D0065000100010001000D000A00630065005F00740079007000
      65005F006300640034002E00500072006F007000650072007400690065007300
      2E004E0075006C006C0053007400720069006E0067000100010001000D000A00
      65005F0064006900730065005F0064006500730035002E00500072006F007000
      6500720074006900650073002E0049006D0065004E0061006D00650001000100
      01000D000A0065005F0064006900730065005F0064006500730035002E005400
      6500780074000100010001000D000A00630065005F0074007900700065005F00
      64006500730035002E00500072006F0070006500720074006900650073002E00
      49006D0065004E0061006D0065000100010001000D000A00630065005F007400
      7900700065005F0064006500730035002E0054006500780074000100420E230E
      040E230E480E270E210E010001000D000A00630065005F007400790070006500
      5F006300640035002E00500072006F0070006500720074006900650073002E00
      44006900730070006C006100790046006F0072006D0061007400010030000100
      01000D000A00630065005F0074007900700065005F006300640035002E005000
      72006F0070006500720074006900650073002E00450064006900740046006F00
      72006D00610074000100010001000D000A00630065005F007400790070006500
      5F006300640035002E00500072006F0070006500720074006900650073002E00
      49006D0065004E0061006D0065000100010001000D000A00630065005F007400
      7900700065005F006300640035002E00500072006F0070006500720074006900
      650073002E004E0075006C006C0053007400720069006E006700010001000100
      0D000A0065005F0064006900730065005F0064006500730036002E0050007200
      6F0070006500720074006900650073002E0049006D0065004E0061006D006500
      0100010001000D000A0065005F0064006900730065005F006400650073003600
      2E0054006500780074000100010001000D000A00630065005F00740079007000
      65005F0064006500730036002E00500072006F00700065007200740069006500
      73002E0049006D0065004E0061006D0065000100010001000D000A0063006500
      5F0074007900700065005F0064006500730036002E0054006500780074000100
      420E230E040E230E480E270E210E010001000D000A00630065005F0074007900
      700065005F006300640036002E00500072006F00700065007200740069006500
      73002E0044006900730070006C006100790046006F0072006D00610074000100
      3000010001000D000A00630065005F0074007900700065005F00630064003600
      2E00500072006F0070006500720074006900650073002E004500640069007400
      46006F0072006D00610074000100010001000D000A00630065005F0074007900
      700065005F006300640036002E00500072006F00700065007200740069006500
      73002E0049006D0065004E0061006D0065000100010001000D000A0063006500
      5F0074007900700065005F006300640036002E00500072006F00700065007200
      74006900650073002E004E0075006C006C0053007400720069006E0067000100
      010001000D000A0065005F0064006900730065005F0064006500730037002E00
      500072006F0070006500720074006900650073002E0049006D0065004E006100
      6D0065000100010001000D000A0065005F0064006900730065005F0064006500
      730037002E0054006500780074000100010001000D000A00630065005F007400
      7900700065005F0064006500730037002E00500072006F007000650072007400
      6900650073002E0049006D0065004E0061006D0065000100010001000D000A00
      630065005F0074007900700065005F0064006500730037002E00540065007800
      74000100420E230E040E230E480E270E210E010001000D000A00630065005F00
      74007900700065005F006300640037002E00500072006F007000650072007400
      6900650073002E0044006900730070006C006100790046006F0072006D006100
      740001003000010001000D000A00630065005F0074007900700065005F006300
      640037002E00500072006F0070006500720074006900650073002E0045006400
      6900740046006F0072006D00610074000100010001000D000A00630065005F00
      74007900700065005F006300640037002E00500072006F007000650072007400
      6900650073002E0049006D0065004E0061006D0065000100010001000D000A00
      630065005F0074007900700065005F006300640037002E00500072006F007000
      6500720074006900650073002E004E0075006C006C0053007400720069006E00
      67000100010001000D000A0065005F0064006900730065005F00640065007300
      38002E00500072006F0070006500720074006900650073002E0049006D006500
      4E0061006D0065000100010001000D000A0065005F0064006900730065005F00
      64006500730038002E0054006500780074000100010001000D000A0063006500
      5F0074007900700065005F0064006500730038002E00500072006F0070006500
      720074006900650073002E0049006D0065004E0061006D006500010001000100
      0D000A00630065005F0074007900700065005F0064006500730038002E005400
      6500780074000100420E230E040E230E480E270E210E010001000D000A006300
      65005F0074007900700065005F006300640038002E00500072006F0070006500
      720074006900650073002E0044006900730070006C006100790046006F007200
      6D006100740001003000010001000D000A00630065005F007400790070006500
      5F006300640038002E00500072006F0070006500720074006900650073002E00
      450064006900740046006F0072006D00610074000100010001000D000A006300
      65005F0074007900700065005F006300640038002E00500072006F0070006500
      720074006900650073002E0049006D0065004E0061006D006500010001000100
      0D000A00630065005F0074007900700065005F006300640038002E0050007200
      6F0070006500720074006900650073002E004E0075006C006C00530074007200
      69006E0067000100010001000D000A0065005F0064006900730065005F006400
      6500730039002E00500072006F0070006500720074006900650073002E004900
      6D0065004E0061006D0065000100010001000D000A0065005F00640069007300
      65005F0064006500730039002E0054006500780074000100010001000D000A00
      65005F0064006900730065005F00640065007300310030002E00500072006F00
      70006500720074006900650073002E0049006D0065004E0061006D0065000100
      010001000D000A0065005F0064006900730065005F0064006500730031003000
      2E0054006500780074000100010001000D000A0065005F006F0072005F006400
      6500730031002E00500072006F0070006500720074006900650073002E004900
      6D0065004E0061006D0065000100010001000D000A0065005F006F0072005F00
      64006500730031002E0054006500780074000100010001000D000A0065005F00
      6F0072005F0064006500730032002E00500072006F0070006500720074006900
      650073002E0049006D0065004E0061006D0065000100010001000D000A006500
      5F006F0072005F0064006500730032002E005400650078007400010001000100
      0D000A0065005F006F0072005F0064006500730033002E00500072006F007000
      6500720074006900650073002E0049006D0065004E0061006D00650001000100
      01000D000A0065005F006F0072005F0064006500730033002E00540065007800
      74000100010001000D000A0065005F0064006F0063005F006400650073003100
      2E00500072006F0070006500720074006900650073002E0049006D0065004E00
      61006D0065000100010001000D000A0065005F0064006F0063005F0064006500
      730031002E0054006500780074000100010001000D000A0065005F0064006F00
      63005F0064006500730032002E00500072006F00700065007200740069006500
      73002E0049006D0065004E0061006D0065000100010001000D000A0065005F00
      64006F0063005F0064006500730032002E005400650078007400010001000100
      0D000A0065005F0064006F0063005F0064006500730033002E00500072006F00
      70006500720074006900650073002E0049006D0065004E0061006D0065000100
      010001000D000A0065005F0064006F0063005F0064006500730033002E005400
      6500780074000100010001000D000A0063007800470072006900640031004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E0038002E0041006C007400650072006E006100740065004300610070007400
      69006F006E000100010001000D000A00730074004C006F00630061006C006500
      73005F0055006E00690063006F00640065000D000A007300740043006F006C00
      6C0065006300740069006F006E0073005F0055006E00690063006F0064006500
      0D000A00620065005F0064006900730065005F006300640031002E0050007200
      6F0070006500720074006900650073002E0042007500740074006F006E007300
      5B0030005D002E00430061007000740069006F006E000100010001000D000A00
      620065005F0064006900730065005F006300640032002E00500072006F007000
      6500720074006900650073002E0042007500740074006F006E0073005B003000
      5D002E00430061007000740069006F006E000100010001000D000A0062006500
      5F0064006900730065005F006300640033002E00500072006F00700065007200
      74006900650073002E0042007500740074006F006E0073005B0030005D002E00
      430061007000740069006F006E000100010001000D000A00620065005F006400
      6900730065005F006300640034002E00500072006F0070006500720074006900
      650073002E0042007500740074006F006E0073005B0030005D002E0043006100
      7000740069006F006E000100010001000D000A00620065005F00640069007300
      65005F006300640035002E00500072006F007000650072007400690065007300
      2E0042007500740074006F006E0073005B0030005D002E004300610070007400
      69006F006E000100010001000D000A00620065005F0064006900730065005F00
      6300640036002E00500072006F0070006500720074006900650073002E004200
      7500740074006F006E0073005B0030005D002E00430061007000740069006F00
      6E000100010001000D000A00620065005F0064006900730065005F0063006400
      37002E00500072006F0070006500720074006900650073002E00420075007400
      74006F006E0073005B0030005D002E00430061007000740069006F006E000100
      010001000D000A00620065005F0064006900730065005F006300640038002E00
      500072006F0070006500720074006900650073002E0042007500740074006F00
      6E0073005B0030005D002E00430061007000740069006F006E00010001000100
      0D000A00620065005F0064006900730065005F006300640039002E0050007200
      6F0070006500720074006900650073002E0042007500740074006F006E007300
      5B0030005D002E00430061007000740069006F006E000100010001000D000A00
      620065005F0064006900730065005F0063006400310030002E00500072006F00
      70006500720074006900650073002E0042007500740074006F006E0073005B00
      30005D002E00430061007000740069006F006E000100010001000D000A006200
      65005F006F0072005F006300640031002E00500072006F007000650072007400
      6900650073002E0042007500740074006F006E0073005B0030005D002E004300
      61007000740069006F006E000100010001000D000A00620065005F006F007200
      5F006300640032002E00500072006F0070006500720074006900650073002E00
      42007500740074006F006E0073005B0030005D002E0043006100700074006900
      6F006E000100010001000D000A00620065005F006F0072005F00630064003300
      2E00500072006F0070006500720074006900650073002E004200750074007400
      6F006E0073005B0030005D002E00430061007000740069006F006E0001000100
      01000D000A00620065005F0064006F0063005F00630064002E00500072006F00
      70006500720074006900650073002E0042007500740074006F006E0073005B00
      30005D002E00430061007000740069006F006E000100010001000D000A006200
      65005F0064006F0063005F006300640031002E00500072006F00700065007200
      74006900650073002E0042007500740074006F006E0073005B0030005D002E00
      430061007000740069006F006E000100010001000D000A00620065005F006400
      6F0063005F006300640032002E00500072006F00700065007200740069006500
      73002E0042007500740074006F006E0073005B0030005D002E00430061007000
      740069006F006E000100010001000D000A00620065005F0064006F0063005F00
      6300640033002E00500072006F0070006500720074006900650073002E004200
      7500740074006F006E0073005B0030005D002E00430061007000740069006F00
      6E000100010001000D000A007300740043006800610072005300650074007300
      5F0055006E00690063006F00640065000D000A005400460072006D0049004300
      44003100300039004F00500044000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      430048004100520053004500540001000D000A004C006100620065006C003300
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004C006100620065006C0038000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A004C00610062006500
      6C0035000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A004C006100620065006C00370001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A004C006100
      620065006C0039000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A004C006100620065006C003100300001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A004C006100620065006C00310031000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F00430048004100520053004500540001000D000A004C006100620065006C00
      310032000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A004C006100620065006C00310037000100440045004600
      410055004C0054005F0043004800410052005300450054000100440045004600
      410055004C0054005F00430048004100520053004500540001000D000A004C00
      6100620065006C00320034000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A004C006100620065006C0032003800
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A00630078005300740079006C006500310001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A00}
  end
  object cds_cronic: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 503
    Top = 114
  end
  object xPDFViewer1: TxPDFViewer
    PdfView = WPViewPDF1
    Left = 200
    Top = 168
  end
  object clHttp1: TclHttp
    UserAgent = 'Mozilla/4.0 (compatible; Clever Internet Suite)'
    Left = 168
    Top = 344
  end
  object IdHTTP1: TIdHTTP
    AllowCookies = True
    ProxyParams.BasicAuthentication = False
    ProxyParams.ProxyPort = 0
    Request.ContentLength = -1
    Request.Accept = 'text/html, */*'
    Request.BasicAuthentication = False
    Request.UserAgent = 'Mozilla/3.0 (compatible; Indy Library)'
    HTTPOptions = [hoForceEncodeParams]
    Left = 168
    Top = 280
  end
  object cds_icd10Chornic: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 387
    Top = 151
  end
end
