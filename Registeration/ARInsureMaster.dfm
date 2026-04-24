object FrmARInsureMaster: TFrmARInsureMaster
  Left = 0
  Top = 0
  Caption = 'Set '#3611#3619#3632#3585#3633#3609#3585#3621#3640#3656#3617#3586#3629#3591#3610#3619#3636#3625#3633#3607
  ClientHeight = 654
  ClientWidth = 982
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = [fsBold]
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 982
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitTop = -6
    object Label33: TLabel
      Left = 38
      Top = 13
      Width = 66
      Height = 16
      Alignment = taRightJustify
      Caption = #3610#3619#3636#3625#3633#3607' AR :'
      Transparent = True
    end
    object e_old_search: TcxButton
      Left = 558
      Top = 11
      Width = 93
      Height = 22
      Caption = #3588#3657#3609#3627#3634
      LookAndFeel.Kind = lfOffice11
      OptionsImage.Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FF006CC6FF00FFFF00FFFF00FFFF00FF96909696909696909696909696909696
        9096969096969096969096969096006CC663DCFF006CC6FF00FFFF00FFFF00FF
        969096FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006CC655D6
        FF006CC6BC04D3FF00FFFF00FFFF00FF969096FFFFFFEFEFEFEEEEEE61616361
        6163616163616163006CC643C9FF006CC66C778BFF00FFFF00FFFF00FFFF00FF
        969096FFFFFFF1F1F1616163DDD9DCDDD9DCE4DCD9DDD9DC616163006CC6BCC7
        DB969096FF00FFFF00FFFF00FFFF00FF969096FFFFFF616163DDD9DCDDD9DCC1
        7D25C17D25DDD9DCDDD9DC616163FFFFFF969096FF00FFFF00FFFF00FFFF00FF
        969096FFFFFF616163DDD9DCC17D25FFFBC8FFFBC8C17D25DDD9DC616163FFFF
        FF969096FF00FFFF00FFFF00FFFF00FF969096FFFFFF616163DDD9DCC17D25FF
        FFF4FFF2D3C17D25DDD9DC616163FFFFFF969096FF00FFFF00FFFF00FFFF00FF
        969096FFFFFF616163DDD9DCDDD9DCC17D25C17D25DDD9DCDDD9DC616163FFFF
        FF969096FF00FFFF00FFFF00FFFF00FF969096FFFFFFFAFAFA616163DDD9DCDD
        D9DCDDD9DCDDD9DC616163F3F3F3F5F5F5969096FF00FFFF00FFFF00FFFF00FF
        969096FFFFFFFBFBFBFAFAFA6161636161636161636161639690969690969690
        96969096FF00FFFF00FFFF00FFFF00FF969096FFFFFFFDFDFDFCFCFCFBFBFBFA
        FAFAFAFAFA969096E1E1E1E1E1E1B7B1B7969096FF00FFFF00FFFF00FFFF00FF
        969096FFFFFFFFFFFFFEFEFEFDFDFDFCFCFCFBFBFB969096E1E1E1B7B1B79690
        96FF00FFFF00FFFF00FFFF00FFFF00FF969096FFFFFFFFFFFFFFFFFFFEFEFEFE
        FEFEFDFDFD969096B7B1B7969096FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        969096969096969096969096969096969096969096969096969096FF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      TabOrder = 0
      OnClick = e_old_searchClick
    end
    object e_ar_cd: THisButtonEdit
      Tag = 1
      Left = 106
      Top = 10
      HISProperties.DataSource = dm_master.ds_ar_code
      HISProperties.Lookup = e_ar_des
      HISProperties.FieldsName = 'ar_cd;ar_des'
      HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
      HISProperties.FieldsEngCaption = '"Code";"Description"'
      HISProperties.ReturnValue = 'ar_cd'
      HISProperties.FieldsHeaderWidth = '80;300'
      HISProperties.DropDownWidth = 395
      HISProperties.DropDownHeight = 195
      HISProperties.PrimaryKey = 'ar_cd'
      HISProperties.NextEnter = True
      HISProperties.LookupField = 'ar_des'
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
      TabOrder = 1
      Width = 96
    end
    object e_ar_des: TcxTextEdit
      Left = 202
      Top = 10
      TabStop = False
      Enabled = False
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 2
      Width = 349
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 552
    Width = 982
    Height = 61
    Align = alBottom
    TabOrder = 1
    Visible = False
    object Label1: TLabel
      Left = 9
      Top = 21
      Width = 87
      Height = 16
      Alignment = taRightJustify
      Caption = #3610#3619#3636#3625#3633#3607' '#3611#3619#3632#3585#3633#3609' :'
      Transparent = True
    end
    object Label2: TLabel
      Left = 558
      Top = 21
      Width = 45
      Height = 16
      Alignment = taRightJustify
      Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617
      Transparent = True
    end
    object Label3: TLabel
      Left = 764
      Top = 21
      Width = 59
      Height = 16
      Alignment = taRightJustify
      Caption = #3623#3633#3609#3607#3637#3656#3626#3636#3657#3609#3626#3640#3604
      Transparent = True
    end
    object e_insure_cd: THisButtonEdit
      Tag = 1
      Left = 98
      Top = 18
      HISProperties.DataSource = dm_master.ds_ar_code
      HISProperties.Lookup = cxTextEdit1
      HISProperties.FieldsName = 'ar_cd;ar_des'
      HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
      HISProperties.FieldsEngCaption = '"Code";"Description"'
      HISProperties.ReturnValue = 'ar_cd'
      HISProperties.FieldsHeaderWidth = '80;300'
      HISProperties.DropDownWidth = 395
      HISProperties.DropDownHeight = 195
      HISProperties.PrimaryKey = 'ar_cd'
      HISProperties.NextEnter = True
      HISProperties.LookupField = 'ar_des'
      HISProperties.DefaultSearch = 1
      Properties.Buttons = <
        item
          Default = True
        end>
      Properties.ClickKey = 40
      Properties.OnEditValueChanged = HisButtonEdit1PropertiesEditValueChanged
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.Color = 15263999
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 96
    end
    object cxTextEdit1: TcxTextEdit
      Left = 194
      Top = 18
      TabStop = False
      Enabled = False
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 1
      Width = 349
    end
    object e_start: TcxDateEdit
      Tag = 1
      Left = 610
      Top = 18
      TabStop = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.InputKind = ikStandard
      Properties.YearsInMonthList = False
      Properties.OnChange = e_birthPropertiesChange
      Style.LookAndFeel.Kind = lfOffice11
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.Kind = lfOffice11
      StyleDisabled.TextColor = clBlack
      StyleFocused.Color = 15263999
      StyleFocused.LookAndFeel.Kind = lfOffice11
      StyleHot.LookAndFeel.Kind = lfOffice11
      TabOrder = 3
      Width = 136
    end
    object e_end: TcxDateEdit
      Tag = 1
      Left = 826
      Top = 18
      TabStop = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.InputKind = ikStandard
      Properties.YearsInMonthList = False
      Properties.OnChange = cxDateEdit1PropertiesChange
      Style.LookAndFeel.Kind = lfOffice11
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.Kind = lfOffice11
      StyleDisabled.TextColor = clBlack
      StyleFocused.Color = 15263999
      StyleFocused.LookAndFeel.Kind = lfOffice11
      StyleHot.LookAndFeel.Kind = lfOffice11
      TabOrder = 4
      Width = 136
    end
    object end_date: TcxMaskEdit
      Tag = 1
      Left = 825
      Top = 18
      Properties.MaskKind = emkRegExprEx
      Properties.EditMask = 
        '([012]?[1-9] | [123]0 |31) / (0?[1-9] | 1[012]) / ([123][0-9])? ' +
        '[0-9][0-9]'
      Properties.MaxLength = 0
      Style.LookAndFeel.Kind = lfOffice11
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.SkinName = ''
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.Kind = lfOffice11
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.SkinName = ''
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.Kind = lfOffice11
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.SkinName = ''
      StyleHot.LookAndFeel.Kind = lfOffice11
      StyleHot.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.SkinName = ''
      TabOrder = 5
      OnExit = end_dateExit
      OnKeyDown = end_dateKeyDown
      Width = 119
    end
    object start_date: TcxMaskEdit
      Tag = 1
      Left = 609
      Top = 18
      Properties.MaskKind = emkRegExprEx
      Properties.EditMask = 
        '([012]?[1-9] | [123]0 |31) / (0?[1-9] | 1[012]) / ([123][0-9])? ' +
        '[0-9][0-9]'
      Properties.MaxLength = 0
      Style.LookAndFeel.Kind = lfOffice11
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.SkinName = ''
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.Kind = lfOffice11
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.SkinName = ''
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.Kind = lfOffice11
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.SkinName = ''
      StyleHot.LookAndFeel.Kind = lfOffice11
      StyleHot.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.SkinName = ''
      TabOrder = 2
      OnExit = start_dateExit
      OnKeyDown = start_dateKeyDown
      Width = 119
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 613
    Width = 982
    Height = 41
    Align = alBottom
    TabOrder = 2
    ExplicitLeft = 336
    ExplicitTop = 520
    ExplicitWidth = 185
    object b_save: TcxButton
      Left = 889
      Top = 3
      Width = 90
      Height = 35
      Caption = #3610#3633#3609#3607#3638#3585
      LookAndFeel.NativeStyle = False
      OptionsImage.Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF406F47373737E7E7E7E7E7E73
        7373707070707070707070707070707070737373737373FF00FFFF00FFFF00FF
        EF01EF8C708C707070FFFFFF949495949495E5E5E5E4E4E4E4E4E4FFFFFF7070
        70F2F2F2707070FF00FFFF00FFF406F48C708CF2F2F2707070FFFFFF94949594
        9495DCDCDCDBDBDBDADADAFFFFFF707070F2F2F2707070FF00FFFF00FF737373
        F2F2F2E9E9E9707070FFFFFFEBEBEBEBEBEBEAEAEAE9E9E9E8E8E8FFFFFF7878
        78F2F2F2707070FF00FFFF00FF707070F2F2F2B4B4B478787878787870707070
        7070707070707070707070707070787878F2F2F2707070FF00FFFF00FF707070
        F2F2F2B4B4B4B4B4B4B5B5B6B5B5B5B4B4B5B4B4B4B4B4B4B3B3B3B4B4B4B4B4
        B4F2F2F2707070FF00FFFF00FF707070F2F2F2B4B4B45793A55094A85094A850
        94A85094A85094A85094A85094A85293A7F2F2F2707070FF00FFFF00FF707070
        F2F2F25593A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5094
        A8F2F2F2707070FF00FFFF00FF707070F2F2F25094A8FFFFFF99EDFF95ECFF90
        ECFF8CEBFF88EAFF84EAFFFFFFFF5094A8F2F2F2707070FF00FFFF00FF707070
        F2F2F25094A8FFFFFFA8F0FFA4EFFFA0EEFF9BEEFF97EDFF93ECFFFFFFFF5094
        A8F2F2F2707070FF00FFFF00FF707070F2F2F25094A8FFFFFFB7F2FFB3F2FFAF
        F1FFAAF0FFA6EFFFA2EFFFFFFFFF5094A8F2F2F2707070FF00FFFF00FF707070
        F2F2F25094A8FFFFFFC6F5FFC2F4FFBEF4FFBAF3FFB5F2FFB1F1FFFFFFFF5094
        A8F2F2F2707070FF00FFFF00FF737373F2F2F25094A8F4FFFFD6F8FFD1F7FFCD
        F6FFC9F5FFC4F5FFC0F4FFFFFFFF5094A8E9E9E9737373FF00FFFF00FFEF31EF
        7E7E7E5394A85094A85094A85094A85094A85094A85094A85094A85094A85B93
        AA737373737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      TabOrder = 0
      OnClick = b_saveClick
    end
    object b_insert: TcxButton
      Left = 8
      Top = 3
      Width = 90
      Height = 35
      Caption = #3648#3614#3636#3656#3617
      TabOrder = 1
      OnClick = b_insertClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 982
    Height = 511
    Align = alClient
    TabOrder = 3
    ExplicitTop = 40
    ExplicitHeight = 531
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      OnCellDblClick = cxGrid1DBTableView1CellDblClick
      OnCustomDrawCell = cxGrid1DBTableView1CustomDrawCell
      DataController.DataSource = ds_insure999
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3610#3619#3636#3625#3633#3607#3611#3619#3632#3585#3633#3609
        DataBinding.FieldName = 'AR_INSUR_CD'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Options.Focusing = False
        Width = 104
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3594#3639#3656#3629#3610#3619#3636#3625#3633#3607
        DataBinding.FieldName = 'AR_INSUR_DES'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Options.Focusing = False
        Width = 366
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617
        DataBinding.FieldName = 'AR_START_DATE'
        HeaderAlignmentHorz = taCenter
        Options.Filtering = False
        Width = 116
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3626#3636#3657#3609#3626#3640#3604
        DataBinding.FieldName = 'AR_END_DATE'
        HeaderAlignmentHorz = taCenter
        Options.Filtering = False
        Width = 93
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'AR_STS'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Items.Strings = (
          ''
          'Hold')
        HeaderAlignmentHorz = taCenter
        Options.Filtering = False
        Width = 141
      end
      object cxGrid1DBTableView1Column6: TcxGridDBColumn
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cds_insure999: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    BeforePost = cds_insure999BeforePost
    Left = 157
    Top = 235
  end
  object ds_insure999: TDataSource
    DataSet = cds_insure999
    Left = 229
    Top = 236
  end
  object cds: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 402
    Top = 206
  end
  object ds: TDataSource
    DataSet = cds
    OnDataChange = dsDataChange
    OnUpdateData = dsUpdateData
    Left = 468
    Top = 207
  end
  object cds_datachange: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 395
    Top = 405
  end
  object cdschk: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 114
    Top = 358
  end
end
