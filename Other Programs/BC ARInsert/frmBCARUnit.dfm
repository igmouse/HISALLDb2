object frmBCAR: TfrmBCAR
  Left = 201
  Top = 119
  Caption = 'HIS to BC AR - 1.1.0.2'
  ClientHeight = 542
  ClientWidth = 928
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  DesignSize = (
    928
    542)
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 928
    Height = 161
    Align = alTop
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ClientRectBottom = 160
    ClientRectLeft = 1
    ClientRectRight = 927
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 58
        Top = 36
        Width = 46
        Height = 14
        Caption = #3605#3633#3623#3648#3621#3639#3629#3585' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label2: TLabel
        Left = 73
        Top = 62
        Width = 30
        Height = 14
        Caption = #3623#3633#3609#3607#3637#3656' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label3: TLabel
        Left = 242
        Top = 61
        Width = 21
        Height = 14
        Caption = #3606#3638#3591' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label4: TLabel
        Left = 233
        Top = 37
        Width = 30
        Height = 14
        Caption = #3594#3609#3636#3604' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label6: TLabel
        Left = 233
        Top = 113
        Width = 73
        Height = 14
        Caption = #3611#3619#3632#3648#3616#3607#3588#3609#3652#3586#3657' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label31: TLabel
        Left = 38
        Top = 9
        Width = 66
        Height = 14
        Alignment = taRightJustify
        Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label7: TLabel
        Left = 66
        Top = 136
        Width = 37
        Height = 14
        Alignment = taRightJustify
        Caption = #3621#3641#3585#3627#3609#3637#3657' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label8: TLabel
        Left = 79
        Top = 87
        Width = 24
        Height = 14
        Alignment = taRightJustify
        Caption = 'HN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label9: TLabel
        Left = 239
        Top = 87
        Width = 24
        Height = 14
        Alignment = taRightJustify
        Caption = 'AN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object cb_select_show: TcxComboBox
        Tag = 1
        Left = 106
        Top = 33
        ParentFont = False
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          #3618#3633#3591#3652#3617#3656#3652#3604#3657#3626#3656#3591
          #3626#3656#3591#3649#3621#3657#3623
          #3607#3633#3657#3591#3627#3617#3604)
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Text = #3618#3633#3591#3652#3617#3656#3652#3604#3657#3626#3656#3591
        Width = 121
      end
      object de_start: TcxDateEdit
        Tag = 1
        Left = 106
        Top = 59
        ParentFont = False
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = de_startPropertiesChange
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 121
      end
      object de_end: TcxDateEdit
        Tag = 1
        Left = 265
        Top = 59
        ParentFont = False
        Properties.SaveTime = False
        Properties.ShowTime = False
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 121
      end
      object b_search: TcxButton
        Tag = 1
        Left = 396
        Top = 32
        Width = 77
        Height = 21
        Caption = #3588#3657#3609#3627#3634
        LookAndFeel.Kind = lfOffice11
        TabOrder = 10
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_searchClick
      end
      object b_logon: TcxButton
        Left = 560
        Top = 32
        Width = 83
        Height = 21
        Caption = #3648#3586#3657#3634#3619#3632#3610#3610
        LookAndFeel.Kind = lfOffice11
        TabOrder = 11
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_logonClick
      end
      object b_logout: TcxButton
        Tag = 1
        Left = 645
        Top = 32
        Width = 78
        Height = 21
        Caption = #3629#3629#3585#3592#3634#3585#3619#3632#3610#3610
        LookAndFeel.Kind = lfOffice11
        TabOrder = 12
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_logoutClick
      end
      object b_checkall: TcxButton
        Tag = 1
        Left = 396
        Top = 55
        Width = 77
        Height = 21
        Caption = #3648#3621#3639#3629#3585#3607#3633#3657#3591#3627#3617#3604
        TabOrder = 13
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_checkallClick
      end
      object b_clr_all: TcxButton
        Tag = 1
        Left = 475
        Top = 55
        Width = 83
        Height = 21
        Caption = #3648#3621#3639#3629#3585#3621#3610#3607#3633#3657#3591#3627#3617#3604
        TabOrder = 14
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_clr_allClick
      end
      object b_save: TcxButton
        Tag = 1
        Left = 560
        Top = 55
        Width = 78
        Height = 21
        Caption = #3610#3633#3609#3607#3638#3585
        TabOrder = 15
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_saveClick
      end
      object b_report: TcxButton
        Tag = 1
        Left = 640
        Top = 55
        Width = 75
        Height = 21
        Caption = #3619#3634#3618#3591#3634#3609
        TabOrder = 16
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_reportClick
      end
      object b_exit: TcxButton
        Tag = 1
        Left = 725
        Top = 32
        Width = 75
        Height = 21
        Caption = 'Exit'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 17
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_exitClick
      end
      object e_doc_no: TcxTextEdit
        Tag = 1
        Left = 106
        Top = 109
        ParentFont = False
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 7
        Width = 121
      end
      object cb_doc_no: TcxCheckBox
        Tag = 1
        Left = 12
        Top = 110
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619' :'
        ParentFont = False
        Properties.OnChange = cb_doc_noPropertiesChange
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 6
        Transparent = True
        Width = 94
      end
      object cb_type: TcxComboBox
        Tag = 1
        Left = 265
        Top = 33
        ParentFont = False
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609
          #3651#3610#3649#3592#3657#3591#3627#3609#3637#3657
          #3651#3610#3649#3592#3657#3591#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
          #3651#3610#3594#3635#3619#3632#3627#3609#3637#3657
          #3651#3610#3648#3626#3619#3655#3592' Extra'
          #3648#3591#3636#3609#3613#3634#3585
          #3648#3591#3636#3609#3617#3633#3604#3592#3635)
        Properties.OnChange = cb_typePropertiesChange
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Text = #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609
        Width = 121
      end
      object cb_check: TcxComboBox
        Tag = 1
        Left = 307
        Top = 109
        ParentFont = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          ''
          #3588#3609#3652#3586#3657#3609#3629#3585
          #3588#3609#3652#3586#3657#3651#3609)
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 8
        Width = 121
      end
      object b_ar_convert: TcxButton
        Tag = 1
        Left = 717
        Top = 55
        Width = 152
        Height = 21
        Caption = #3648#3611#3621#3637#3656#3618#3609#3621#3641#3585#3627#3609#3637#3657
        Enabled = False
        TabOrder = 18
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_ar_convertClick
      end
      object e_hospital_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 6
        HISProperties.DataSource = ds_company
        HISProperties.Lookup = e_hospital
        HISProperties.FieldsName = 'pb_cmp_cd;pb_cmp_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3650#3619#3591#3614#3618#3634#3610#3634#3621'"'
        HISProperties.FieldsEngCaption = '"Code";"Hospital"'
        HISProperties.ReturnValue = 'pb_cmp_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'pb_cmp_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'pb_cmp_des'
        HISProperties.DefaultSearch = 1
        ParentFont = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.CharCase = ecUpperCase
        Properties.ClickKey = 40
        Properties.OnChange = e_hospital_cdPropertiesChange
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = 15263999
        TabOrder = 0
        Width = 55
      end
      object e_hospital: TcxTextEdit
        Left = 162
        Top = 6
        Enabled = False
        ParentFont = False
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.TextColor = clWindowText
        Style.IsFontAssigned = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 19
        Width = 260
      end
      object e_ar_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 134
        HISProperties.DataSource = ds_ar1
        HISProperties.Lookup = e_ar_des
        HISProperties.FieldsName = 'Code;name1'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'code'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'code'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'name1'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 9
        Width = 95
      end
      object e_ar_des: TcxTextEdit
        Left = 202
        Top = 134
        TabStop = False
        Enabled = False
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.Color = 16444124
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 20
        Width = 349
      end
      object e_hn_local: TcxTextEdit
        Tag = 1
        Left = 106
        Top = 84
        ParentFont = False
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 5
        Width = 121
      end
      object e_an: TcxTextEdit
        Tag = 1
        Left = 265
        Top = 84
        ParentFont = False
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 21
        Width = 121
      end
      object b_clear: TcxButton
        Tag = 1
        Left = 475
        Top = 32
        Width = 83
        Height = 21
        Caption = #3621#3657#3634#3591#3588#3656#3634
        LookAndFeel.Kind = lfOffice11
        TabOrder = 22
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = b_clearClick
      end
    end
  end
  object dxStatusBar1: TdxStatusBar
    Left = 0
    Top = 522
    Width = 928
    Height = 20
    Panels = <
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        MinWidth = 20
        Width = 400
      end
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        Width = 270
      end
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
      end>
    PaintStyle = stpsOffice11
    LookAndFeel.NativeStyle = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
  end
  object cxPageControl2: TcxPageControl
    Left = 324
    Top = 227
    Width = 289
    Height = 80
    Anchors = []
    TabOrder = 2
    Visible = False
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 79
    ClientRectLeft = 1
    ClientRectRight = 288
    ClientRectTop = 1
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      object Label5: TLabel
        Left = 72
        Top = 2
        Width = 143
        Height = 66
        Caption = 'Waiting ...'
        Font.Charset = THAI_CHARSET
        Font.Color = clNavy
        Font.Height = -48
        Font.Name = 'Angsana New'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 161
    Width = 928
    Height = 361
    Align = alClient
    Font.Charset = THAI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_credit
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'FN_PAYING'
          Column = cxGrid1DBTableView1Column9
          DisplayText = '#,##0.00'
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'FN_PAID'
          Column = cxGrid1DBTableView1Column9
          DisplayText = '#,##0.00'
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'FN_DISC'
          Column = cxGrid1DBTableView1Column5
          DisplayText = '#,##0.00'
        end
        item
          Format = '#,##0'
          Kind = skCount
          Column = cxGrid1DBTableView1Column4
          DisplayText = '#,##0'
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.Indicator = True
      object cxGrid1DBTableView1Column6: TcxGridDBColumn
        Caption = #3626#3656#3591
        DataBinding.FieldName = 'FN_SEND1'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ValueChecked = 'Y'
        Properties.ValueUnchecked = 'N'
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'FN_DOC_NO'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 108
      end
      object cxGrid1DBTableView1Column7: TcxGridDBColumn
        Caption = #3594#3639#3656#3629#3612#3641#3657#3611#3656#3623#3618
        DataBinding.FieldName = 'pt_name'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 226
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 115
      end
      object cxGrid1DBTableView1Column10: TcxGridDBColumn
        Caption = 'AN'
        DataBinding.FieldName = 'ip_an'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object cxGrid1DBTableView1Column8: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'fn_doc_date'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 85
      end
      object cxGrid1DBTableView1Column12: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607
        DataBinding.FieldName = 'AR_CD'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.DropDownAutoSize = True
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownSizeable = True
        Properties.KeyFieldNames = 'code'
        Properties.ListColumns = <
          item
            Fixed = True
            MinWidth = 64
            FieldName = 'code'
          end
          item
            Fixed = True
            MinWidth = 500
            Width = 500
            FieldName = 'Name1'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = ds_ar
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 82
      end
      object cxGrid1DBTableView1Column13: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607
        DataBinding.FieldName = 'ar_cd'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'code'
        Properties.ListColumns = <
          item
            FieldName = 'name1'
          end>
        Properties.ListSource = ds_ar
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 231
      end
      object cxGrid1DBTableView1Column9: TcxGridDBColumn
        Caption = #3619#3634#3588#3634
        DataBinding.FieldName = 'FN_PAID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 102
      end
      object cxGrid1DBTableView1Column11: TcxGridDBColumn
        Caption = #3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'FN_PAY_DES'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 113
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'FN_DOC_DES'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 124
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        DataBinding.FieldName = 'FN_DOC_TYPE'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 113
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = #3626#3656#3623#3609#3621#3604
        DataBinding.FieldName = 'FN_DISC'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '#,##0.00'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 98
      end
      object cxGrid1DBTableView1Column14: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'FN_SEND3'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object cxGrid1DBTableView1Column15: TcxGridDBColumn
        DataBinding.FieldName = 'fn_pay_cd'
      end
    end
    object cxGrid1DBTableView2: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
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
      object cxGrid1DBTableView2Column1: TcxGridDBColumn
      end
      object cxGrid1DBTableView2Column2: TcxGridDBColumn
      end
      object cxGrid1DBTableView2Column3: TcxGridDBColumn
      end
      object cxGrid1DBTableView2Column4: TcxGridDBColumn
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
    object cxGrid1Level2: TcxGridLevel
      GridView = cxGrid1DBTableView2
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = False
    SkinName = 'MoneyTwins'
    Left = 218
    Top = 408
  end
  object cds_credit: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 207
    Top = 161
  end
  object ds_credit: TDataSource
    DataSet = cds_credit
    Left = 262
    Top = 161
  end
  object sc_connect: TSocketConnection
    Port = 5555
    Left = 63
    Top = 149
  end
  object Network: TMiTeC_Network
    Left = 297
    Top = 253
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 315
    Top = 169
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 500
    OnTimer = Timer1Timer
    Left = 137
    Top = 238
  end
  object cds_h1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 275
    Top = 330
  end
  object cds_d1: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = sc_connect
    Left = 274
    Top = 387
  end
  object pl_h1: TppDBPipeline
    DataSource = ds_h1
    UserName = 'pl_h1'
    Left = 415
    Top = 329
    object pl_h1ppField1: TppField
      FieldAlias = 'OP_HN'
      FieldName = 'OP_HN'
      FieldLength = 15
      DisplayWidth = 15
      Position = 0
    end
    object pl_h1ppField2: TppField
      FieldAlias = 'PB_PFX_DES'
      FieldName = 'PB_PFX_DES'
      FieldLength = 30
      DisplayWidth = 30
      Position = 1
    end
    object pl_h1ppField3: TppField
      FieldAlias = 'PB_RACE_CD'
      FieldName = 'PB_RACE_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 2
    end
    object pl_h1ppField4: TppField
      FieldAlias = 'PB_NATL_CD'
      FieldName = 'PB_NATL_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 3
    end
    object pl_h1ppField5: TppField
      FieldAlias = 'PB_RELI_CD'
      FieldName = 'PB_RELI_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 4
    end
    object pl_h1ppField6: TppField
      FieldAlias = 'PB_OCCP_CD'
      FieldName = 'PB_OCCP_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 5
    end
    object pl_h1ppField7: TppField
      FieldAlias = 'OP_NAME'
      FieldName = 'OP_NAME'
      FieldLength = 40
      DisplayWidth = 40
      Position = 6
    end
    object pl_h1ppField8: TppField
      FieldAlias = 'OP_SNAME'
      FieldName = 'OP_SNAME'
      FieldLength = 40
      DisplayWidth = 40
      Position = 7
    end
    object pl_h1ppField9: TppField
      FieldAlias = 'OP_SOUNDDEX'
      FieldName = 'OP_SOUNDDEX'
      FieldLength = 15
      DisplayWidth = 15
      Position = 8
    end
    object pl_h1ppField10: TppField
      FieldAlias = 'OP_NAME_ENG'
      FieldName = 'OP_NAME_ENG'
      FieldLength = 40
      DisplayWidth = 40
      Position = 9
    end
    object pl_h1ppField11: TppField
      FieldAlias = 'OP_SNAME_ENG'
      FieldName = 'OP_SNAME_ENG'
      FieldLength = 40
      DisplayWidth = 40
      Position = 10
    end
    object pl_h1ppField12: TppField
      FieldAlias = 'OP_ALIAS_NAME'
      FieldName = 'OP_ALIAS_NAME'
      FieldLength = 40
      DisplayWidth = 40
      Position = 11
    end
    object pl_h1ppField13: TppField
      FieldAlias = 'OP_NICK_NAME'
      FieldName = 'OP_NICK_NAME'
      FieldLength = 40
      DisplayWidth = 40
      Position = 12
    end
    object pl_h1ppField14: TppField
      FieldAlias = 'OP_SEX'
      FieldName = 'OP_SEX'
      FieldLength = 20
      DisplayWidth = 20
      Position = 13
    end
    object pl_h1ppField15: TppField
      FieldAlias = 'OP_BIRTH'
      FieldName = 'OP_BIRTH'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 14
    end
    object pl_h1ppField16: TppField
      FieldAlias = 'OP_BLD_GRP'
      FieldName = 'OP_BLD_GRP'
      FieldLength = 20
      DisplayWidth = 20
      Position = 15
    end
    object pl_h1ppField17: TppField
      FieldAlias = 'OP_BLD_RH'
      FieldName = 'OP_BLD_RH'
      FieldLength = 20
      DisplayWidth = 20
      Position = 16
    end
    object pl_h1ppField18: TppField
      FieldAlias = 'OP_ID_NO'
      FieldName = 'OP_ID_NO'
      FieldLength = 13
      DisplayWidth = 13
      Position = 17
    end
    object pl_h1ppField19: TppField
      FieldAlias = 'OP_SSN_NO'
      FieldName = 'OP_SSN_NO'
      FieldLength = 13
      DisplayWidth = 13
      Position = 18
    end
    object pl_h1ppField20: TppField
      FieldAlias = 'OP_ID30_NO'
      FieldName = 'OP_ID30_NO'
      FieldLength = 13
      DisplayWidth = 13
      Position = 19
    end
    object pl_h1ppField21: TppField
      FieldAlias = 'OP_PASSPORT_NO'
      FieldName = 'OP_PASSPORT_NO'
      FieldLength = 10
      DisplayWidth = 10
      Position = 20
    end
    object pl_h1ppField22: TppField
      FieldAlias = 'OP_CAR_LICENCE_NO'
      FieldName = 'OP_CAR_LICENCE_NO'
      FieldLength = 8
      DisplayWidth = 8
      Position = 21
    end
    object pl_h1ppField23: TppField
      FieldAlias = 'OP_OTHER_NO'
      FieldName = 'OP_OTHER_NO'
      FieldLength = 15
      DisplayWidth = 15
      Position = 22
    end
    object pl_h1ppField24: TppField
      FieldAlias = 'OP_OTHER_NO1'
      FieldName = 'OP_OTHER_NO1'
      FieldLength = 15
      DisplayWidth = 15
      Position = 23
    end
    object pl_h1ppField25: TppField
      FieldAlias = 'OP_MRY_STS'
      FieldName = 'OP_MRY_STS'
      FieldLength = 20
      DisplayWidth = 20
      Position = 24
    end
    object pl_h1ppField26: TppField
      FieldAlias = 'OP_ID_HOME'
      FieldName = 'OP_ID_HOME'
      FieldLength = 11
      DisplayWidth = 11
      Position = 25
    end
    object pl_h1ppField27: TppField
      FieldAlias = 'OP_ADDR'
      FieldName = 'OP_ADDR'
      FieldLength = 60
      DisplayWidth = 60
      Position = 26
    end
    object pl_h1ppField28: TppField
      FieldAlias = 'PB_STREET_DES'
      FieldName = 'PB_STREET_DES'
      FieldLength = 40
      DisplayWidth = 40
      Position = 27
    end
    object pl_h1ppField29: TppField
      FieldAlias = 'PB_DIST_CD'
      FieldName = 'PB_DIST_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 28
    end
    object pl_h1ppField30: TppField
      FieldAlias = 'PB_AMPR_CD'
      FieldName = 'PB_AMPR_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 29
    end
    object pl_h1ppField31: TppField
      FieldAlias = 'PB_PROV_CD'
      FieldName = 'PB_PROV_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 30
    end
    object pl_h1ppField32: TppField
      FieldAlias = 'PB_CTRY_CD'
      FieldName = 'PB_CTRY_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 31
    end
    object pl_h1ppField33: TppField
      FieldAlias = 'PB_POST_CD'
      FieldName = 'PB_POST_CD'
      FieldLength = 5
      DisplayWidth = 5
      Position = 32
    end
    object pl_h1ppField34: TppField
      FieldAlias = 'OP_TEL'
      FieldName = 'OP_TEL'
      FieldLength = 30
      DisplayWidth = 30
      Position = 33
    end
    object pl_h1ppField35: TppField
      FieldAlias = 'AR_CODE'
      FieldName = 'AR_CODE'
      FieldLength = 20
      DisplayWidth = 20
      Position = 34
    end
    object pl_h1ppField36: TppField
      FieldAlias = 'OP_REF_NAME'
      FieldName = 'OP_REF_NAME'
      FieldLength = 60
      DisplayWidth = 60
      Position = 35
    end
    object pl_h1ppField37: TppField
      FieldAlias = 'OP_REF_ADDR1'
      FieldName = 'OP_REF_ADDR1'
      FieldLength = 60
      DisplayWidth = 60
      Position = 36
    end
    object pl_h1ppField38: TppField
      FieldAlias = 'OP_REF_ADDR2'
      FieldName = 'OP_REF_ADDR2'
      FieldLength = 60
      DisplayWidth = 60
      Position = 37
    end
    object pl_h1ppField39: TppField
      FieldAlias = 'OP_REF_TEL'
      FieldName = 'OP_REF_TEL'
      FieldLength = 20
      DisplayWidth = 20
      Position = 38
    end
    object pl_h1ppField40: TppField
      FieldAlias = 'OP_ADD_STS'
      FieldName = 'OP_ADD_STS'
      FieldLength = 1
      DisplayWidth = 1
      Position = 39
    end
    object pl_h1ppField41: TppField
      FieldAlias = 'OP_EMAIL'
      FieldName = 'OP_EMAIL'
      FieldLength = 30
      DisplayWidth = 30
      Position = 40
    end
    object pl_h1ppField42: TppField
      FieldAlias = 'OP_ALLERGY'
      FieldName = 'OP_ALLERGY'
      FieldLength = 80
      DisplayWidth = 80
      Position = 41
    end
    object pl_h1ppField43: TppField
      FieldAlias = 'OP_FOOD'
      FieldName = 'OP_FOOD'
      FieldLength = 80
      DisplayWidth = 80
      Position = 42
    end
    object pl_h1ppField44: TppField
      FieldAlias = 'FN_PAY_CD'
      FieldName = 'FN_PAY_CD'
      FieldLength = 20
      DisplayWidth = 20
      Position = 43
    end
    object pl_h1ppField45: TppField
      FieldAlias = 'FN_PAY_CD2'
      FieldName = 'FN_PAY_CD2'
      FieldLength = 20
      DisplayWidth = 20
      Position = 44
    end
    object pl_h1ppField46: TppField
      FieldAlias = 'FN_PAY_CD3'
      FieldName = 'FN_PAY_CD3'
      FieldLength = 20
      DisplayWidth = 20
      Position = 45
    end
    object pl_h1ppField47: TppField
      FieldAlias = 'OP_FATHER_NAME'
      FieldName = 'OP_FATHER_NAME'
      FieldLength = 80
      DisplayWidth = 80
      Position = 46
    end
    object pl_h1ppField48: TppField
      FieldAlias = 'OP_MOTHER_NAME'
      FieldName = 'OP_MOTHER_NAME'
      FieldLength = 80
      DisplayWidth = 80
      Position = 47
    end
    object pl_h1ppField49: TppField
      FieldAlias = 'OP_ID_HOME1'
      FieldName = 'OP_ID_HOME1'
      FieldLength = 11
      DisplayWidth = 11
      Position = 48
    end
    object pl_h1ppField50: TppField
      FieldAlias = 'OP_ADDR1'
      FieldName = 'OP_ADDR1'
      FieldLength = 60
      DisplayWidth = 60
      Position = 49
    end
    object pl_h1ppField51: TppField
      FieldAlias = 'PB_STREET_DES1'
      FieldName = 'PB_STREET_DES1'
      FieldLength = 40
      DisplayWidth = 40
      Position = 50
    end
    object pl_h1ppField52: TppField
      FieldAlias = 'PB_DIST_CD1'
      FieldName = 'PB_DIST_CD1'
      FieldLength = 5
      DisplayWidth = 5
      Position = 51
    end
    object pl_h1ppField53: TppField
      FieldAlias = 'PB_AMPR_CD1'
      FieldName = 'PB_AMPR_CD1'
      FieldLength = 5
      DisplayWidth = 5
      Position = 52
    end
    object pl_h1ppField54: TppField
      FieldAlias = 'PB_PROV_CD1'
      FieldName = 'PB_PROV_CD1'
      FieldLength = 5
      DisplayWidth = 5
      Position = 53
    end
    object pl_h1ppField55: TppField
      FieldAlias = 'PB_CTRY_CD1'
      FieldName = 'PB_CTRY_CD1'
      FieldLength = 5
      DisplayWidth = 5
      Position = 54
    end
    object pl_h1ppField56: TppField
      FieldAlias = 'PB_POST_CD1'
      FieldName = 'PB_POST_CD1'
      FieldLength = 5
      DisplayWidth = 5
      Position = 55
    end
    object pl_h1ppField57: TppField
      FieldAlias = 'OP_TEL1'
      FieldName = 'OP_TEL1'
      FieldLength = 30
      DisplayWidth = 30
      Position = 56
    end
    object pl_h1ppField58: TppField
      FieldAlias = 'OP_DISEASE_STS'
      FieldName = 'OP_DISEASE_STS'
      FieldLength = 1
      DisplayWidth = 1
      Position = 57
    end
    object pl_h1ppField59: TppField
      FieldAlias = 'OP_THAI_STS'
      FieldName = 'OP_THAI_STS'
      FieldLength = 7
      DisplayWidth = 7
      Position = 58
    end
    object pl_h1ppField60: TppField
      FieldAlias = 'PB_USER_CREATE'
      FieldName = 'PB_USER_CREATE'
      FieldLength = 15
      DisplayWidth = 15
      Position = 59
    end
    object pl_h1ppField61: TppField
      FieldAlias = 'PB_USER_LAST'
      FieldName = 'PB_USER_LAST'
      FieldLength = 15
      DisplayWidth = 15
      Position = 60
    end
    object pl_h1ppField62: TppField
      FieldAlias = 'PB_USER_NOW'
      FieldName = 'PB_USER_NOW'
      FieldLength = 15
      DisplayWidth = 15
      Position = 61
    end
    object pl_h1ppField63: TppField
      FieldAlias = 'PB_NOW'
      FieldName = 'PB_NOW'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 62
    end
    object pl_h1ppField64: TppField
      FieldAlias = 'OP_CARD_STS'
      FieldName = 'OP_CARD_STS'
      FieldLength = 15
      DisplayWidth = 15
      Position = 63
    end
  end
  object ds_h1: TDataSource
    DataSet = cds_h1
    Left = 338
    Top = 332
  end
  object ds_d1: TDataSource
    DataSet = cds_d1
    Left = 338
    Top = 388
  end
  object pl_d1: TppDBPipeline
    DataSource = ds_d1
    UserName = 'pl_d1'
    Left = 417
    Top = 390
    MasterDataPipelineName = 'pl_h1'
  end
  object rp: TppReport
    AutoStop = False
    DataPipeline = pl_d1
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Microsoft XPS Document Writer'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297127
    PrinterSetup.mmPaperWidth = 210079
    PrinterSetup.PaperSize = 9
    Template.FileName = 'E:\Projects\HIS\KNT NEW\EXE\Reports\FIN_IP_DEPOSIT.rtm'
    AllowPrintToFile = True
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    LanguageID = 'Default'
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zsPageWidth
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    ShowCancelDialog = False
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    Left = 495
    Top = 329
    Version = '15.03'
    mmColumnWidth = 135202
    DataPipelineName = 'pl_d1'
    object ppHeaderBand2: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 39158
      mmPrintPosition = 0
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        VarType = vtDateTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 8202
        mmTop = 2117
        mmWidth = 27234
        BandType = 0
      end
      object ppLabel1: TppLabel
        UserName = 'Label1'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = #3648#3591#3636#3609#3613#3634#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 20
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 9790
        mmLeft = 90223
        mmTop = 6879
        mmWidth = 14288
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = 'AN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 33073
        mmTop = 32279
        mmWidth = 4763
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = 'HN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 53181
        mmTop = 32015
        mmWidth = 4657
        BandType = 0
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3597#3594#3637
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 8467
        mmTop = 32808
        mmWidth = 13758
        BandType = 0
      end
      object ppLabel6: TppLabel
        UserName = 'Label6'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 82286
        mmTop = 32544
        mmWidth = 16863
        BandType = 0
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = #3648#3591#3636#3609#3613#3634#3585#3607#3633#3657#3591#3627#3617#3604
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 114829
        mmTop = 32544
        mmWidth = 20038
        BandType = 0
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = #3618#3629#3604#3648#3591#3636#3609#3613#3634#3585#3607#3637#3656#3651#3594#3657#3652#3611
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 138642
        mmTop = 32544
        mmWidth = 25118
        BandType = 0
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = #3618#3629#3604#3648#3591#3636#3609#3613#3634#3585#3588#3591#3648#3627#3621#3639#3629
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 166952
        mmTop = 32544
        mmWidth = 26194
        BandType = 0
      end
      object ppDBText8: TppDBText
        UserName = 'DBText8'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        DataField = 'STS'
        DataPipeline = pl_h1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'pl_h1'
        mmHeight = 6615
        mmLeft = 8467
        mmTop = 19050
        mmWidth = 184680
        BandType = 0
      end
    end
    object ppDetailBand2: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 6615
      mmPrintPosition = 0
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        HyperlinkEnabled = False
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'ip_an'
        DataPipeline = pl_d1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'pl_d1'
        mmHeight = 6632
        mmLeft = 27517
        mmTop = 0
        mmWidth = 16933
        BandType = 4
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        HyperlinkEnabled = False
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'op_hn'
        DataPipeline = pl_d1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'pl_d1'
        mmHeight = 6632
        mmLeft = 47625
        mmTop = 0
        mmWidth = 16933
        BandType = 4
      end
      object ppDBText4: TppDBText
        UserName = 'DBText4'
        HyperlinkEnabled = False
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'ptname'
        DataPipeline = pl_d1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'pl_d1'
        mmHeight = 6632
        mmLeft = 67204
        mmTop = 0
        mmWidth = 28081
        BandType = 4
      end
      object ppDBText5: TppDBText
        UserName = 'DBText5'
        HyperlinkEnabled = False
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'fn_deposit_amt'
        DataPipeline = pl_d1
        DisplayFormat = '#,0.00;-#,0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'pl_d1'
        mmHeight = 6632
        mmLeft = 125625
        mmTop = 0
        mmWidth = 9313
        BandType = 4
      end
      object ppDBText6: TppDBText
        UserName = 'DBText6'
        HyperlinkEnabled = False
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'fn_deposit'
        DataPipeline = pl_d1
        DisplayFormat = '#,0.00;-#,0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'pl_d1'
        mmHeight = 6773
        mmLeft = 150090
        mmTop = 0
        mmWidth = 13688
        BandType = 4
      end
      object ppDBText3: TppDBText
        UserName = 'DBText3'
        HyperlinkEnabled = False
        AutoSize = True
        Border.Weight = 1.000000000000000000
        DataField = 'FN_DEPOSIT_NO'
        DataPipeline = pl_d1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'pl_d1'
        mmHeight = 6632
        mmLeft = 7408
        mmTop = 0
        mmWidth = 16933
        BandType = 4
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = 'Label10'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 6615
        mmLeft = 182034
        mmTop = 0
        mmWidth = 10848
        BandType = 4
      end
    end
    object ppFooterBand2: TppFooterBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 15346
      mmPrintPosition = 0
      object ppLabel2: TppLabel
        UserName = 'Label2'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = #3619#3623#3617
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 6615
        mmLeft = 158221
        mmTop = 0
        mmWidth = 5556
        BandType = 8
      end
      object ppDBCalc2: TppDBCalc
        UserName = 'DBCalc2'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        DataField = 'FN_DEPOSIT_AMT'
        DataPipeline = pl_d1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        Visible = False
        DataPipelineName = 'pl_d1'
        mmHeight = 6615
        mmLeft = 98954
        mmTop = 265
        mmWidth = 17198
        BandType = 8
      end
      object ppDBCalc3: TppDBCalc
        UserName = 'DBCalc3'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        DataField = 'FN_DEPOSIT'
        DataPipeline = pl_d1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        Visible = False
        DataPipelineName = 'pl_d1'
        mmHeight = 6615
        mmLeft = 120386
        mmTop = 0
        mmWidth = 17198
        BandType = 8
      end
      object ppLabel11: TppLabel
        UserName = 'Label101'
        HyperlinkEnabled = False
        Border.Weight = 1.000000000000000000
        Caption = 'Label101'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 6615
        mmLeft = 180182
        mmTop = 0
        mmWidth = 12435
        BandType = 8
      end
    end
    object raCodeModule1: TraCodeModule
      ProgramStream = {
        01060F5472614576656E7448616E646C65720B50726F6772616D4E616D650610
        444254657874364F6E476574546578740B50726F6772616D54797065070B7474
        50726F63656475726506536F75726365066770726F6365647572652044425465
        7874364F6E476574546578742876617220546578743A20537472696E67293B0D
        0A626567696E0D0A0D0A2020696620546578743D2727207468656E0D0A202020
        2054657874203A3D27302E3030273B0D0A0D0A656E643B0D0A0D436F6D706F6E
        656E744E616D65060744425465787436094576656E744E616D6506094F6E4765
        7454657874074576656E7449440235084361726574506F730102000200000001
        060F5472614576656E7448616E646C65720B50726F6772616D4E616D6506104C
        6162656C31304F6E476574546578740B50726F6772616D54797065070B747450
        726F63656475726506536F75726365069170726F636564757265204C6162656C
        31304F6E476574546578742876617220546578743A20537472696E67293B0D0A
        626567696E0D0A0D0A202054657874203A3D2020666F726D6174437572722827
        232C2323302E3030272C20706C5F64315B27464E5F4445504F5349545F414D54
        275D2D706C5F64315B27464E5F4445504F534954275D293B0D0A0D0A656E643B
        0D0A0D436F6D706F6E656E744E616D6506074C6162656C3130094576656E744E
        616D6506094F6E47657454657874074576656E7449440235084361726574506F
        730102000200000001060F5472614576656E7448616E646C65720B50726F6772
        616D4E616D6506114C6162656C3130314F6E476574546578740B50726F677261
        6D54797065070B747450726F63656475726506536F75726365068170726F6365
        64757265204C6162656C3130314F6E476574546578742876617220546578743A
        20537472696E67293B0D0A626567696E0D0A0D0A202054657874203A3D20666F
        726D6174437572722827232C2323302E3030272C20444243616C63322E76616C
        75652D444243616C63332E76616C7565293B0D0A0D0A656E643B0D0A0D436F6D
        706F6E656E744E616D6506084C6162656C313031094576656E744E616D650609
        4F6E47657454657874074576656E7449440235084361726574506F7301020002
        00000000}
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object ppDesigner1: TppDesigner
    Caption = 'ReportBuilder'
    DataSettings.SessionType = 'BDESession'
    DataSettings.AllowEditSQL = False
    DataSettings.DatabaseType = dtParadox
    DataSettings.GuidCollationType = gcString
    DataSettings.IsCaseSensitive = True
    DataSettings.SQLType = sqBDELocal
    Position = poScreenCenter
    Report = rp
    IniStorageType = 'IniFile'
    IniStorageName = '($WINSYS)\RBuilder.ini'
    WindowHeight = 400
    WindowLeft = 100
    WindowTop = 50
    WindowWidth = 600
    Left = 493
    Top = 388
  end
  object cds_bank: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 366
    Top = 166
  end
  object cds_branch: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 366
    Top = 221
  end
  object cds_accounttype: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 454
    Top = 221
  end
  object cds_genno: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_procedure'
    RemoteServer = sc_connect
    Left = 457
    Top = 208
  end
  object ds_bank: TDataSource
    DataSet = cds_bank
    Left = 389
    Top = 174
  end
  object ds_branch: TDataSource
    DataSet = cds_branch
    Left = 388
    Top = 244
  end
  object ds_accounttype: TDataSource
    DataSet = cds_accounttype
    Left = 471
    Top = 237
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 215
    Top = 248
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 14145535
    end
  end
  object sc_connect_target: TKHSSocketConnection
    ServerGUID = '{4CA6FCEB-5A30-4FD2-9660-B7553C93D4D5}'
    ServerName = 'AppAR.Data'
    Host = '127.0.0.1'
    Left = 59
    Top = 213
  end
  object cds_updatetarget: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCommandQuery'
    RemoteServer = sc_connect_target
    Left = 70
    Top = 291
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 71
    Top = 354
  end
  object cds_BCARTRANSFORM: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 155
    Top = 326
  end
  object DataSource1: TDataSource
    DataSet = cds_BCARTRANSFORM
    Left = 169
    Top = 364
  end
  object cds_checkdata: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCommandQuery'
    RemoteServer = sc_connect_target
    Left = 81
    Top = 402
  end
  object cds_credit1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 586
    Top = 144
  end
  object cds_bc: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 447
    Top = 158
  end
  object cds_bookcode: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 569
    Top = 220
  end
  object ds_bookcode: TDataSource
    DataSet = cds_bookcode
    Left = 594
    Top = 240
  end
  object cds_ar: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 628
    Top = 189
  end
  object ds_ar: TDataSource
    DataSet = cds_ar
    Left = 657
    Top = 229
  end
  object ds_sale: TDataSource
    DataSet = cds_sale
    Left = 728
    Top = 169
  end
  object cds_sale: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 709
    Top = 153
  end
  object cds_copy_ar: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 548
    Top = 183
  end
  object ds_copy_ar: TDataSource
    DataSet = cds_copy_ar
    Left = 516
    Top = 279
  end
  object cds_company: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 207
    Top = 209
  end
  object ds_company: TDataSource
    DataSet = cds_company
    Left = 294
    Top = 209
  end
  object cds_connection: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 111
    Top = 161
  end
  object cxLookAndFeelController2: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = False
    SkinName = 'MoneyTwins'
    Left = 632
    Top = 320
  end
  object cds_datatimeserver: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_procedure'
    RemoteServer = sc_connect
    Left = 579
    Top = 379
  end
  object cds_temp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 759
    Top = 265
  end
  object cds_ar1: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 820
    Top = 197
  end
  object ds_ar1: TDataSource
    DataSet = cds_ar1
    Left = 841
    Top = 237
  end
end
