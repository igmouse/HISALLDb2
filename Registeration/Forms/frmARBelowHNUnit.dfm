object frmARBelowHN: TfrmARBelowHN
  Left = 183
  Top = 51
  Caption = #3588#3641#3656#3626#3633#3597#3597#3634
  ClientHeight = 486
  ClientWidth = 1055
  Color = clBtnFace
  Font.Charset = THAI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object AdvOfficeImage1: TAdvOfficeImage
    Left = 607
    Top = 182
    Width = 128
    Height = 128
    Version = '1.1.1.0'
  end
  object g_rigth: TcxGrid
    Left = 0
    Top = 31
    Width = 1055
    Height = 257
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 728
    object g_rigthDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.Edit.Enabled = False
      OnCellDblClick = g_rigthDBTableView1CellDblClick
      OnCustomDrawCell = g_rigthDBTableView1CustomDrawCell
      DataController.DataSource = ds_load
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
      object g_rigthDBTableView1Column10: TcxGridDBColumn
        Caption = #3621#3635#3604#3633#3610
        DataBinding.FieldName = 'op_importance'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Filtering = False
        Width = 39
      end
      object g_rigthDBTableView1Column1: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3588#3641#3656#3626#3633#3597#3597#3634
        DataBinding.FieldName = 'op_ar_cd'
        HeaderAlignmentHorz = taCenter
        Width = 94
      end
      object g_rigthDBTableView1Column2: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607#3588#3641#3656#3626#3633#3597#3597#3634
        DataBinding.FieldName = 'op_ar_des'
        HeaderAlignmentHorz = taCenter
        Width = 243
      end
      object g_rigthDBTableView1Column3: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3605#3657#3609
        DataBinding.FieldName = 'op_start_show'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 89
      end
      object g_rigthDBTableView1Column4: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3626#3636#3657#3609#3626#3640#3604
        DataBinding.FieldName = 'op_end_show'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 94
      end
      object g_rigthDBTableView1Column5: TcxGridDBColumn
        Caption = #3623#3591#3648#3591#3636#3609#3629#3640#3610#3633#3605#3636#3648#3627#3605#3640
        DataBinding.FieldName = 'op_acci_amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#,##0'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 128
      end
      object g_rigthDBTableView1Column6: TcxGridDBColumn
        Caption = #3623#3591#3648#3591#3636#3609' OPD'
        DataBinding.FieldName = 'op_opd_amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#,##0'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 112
      end
      object g_rigthDBTableView1Column7: TcxGridDBColumn
        Caption = #3623#3591#3648#3591#3636#3609' ER'
        DataBinding.FieldName = 'op_er_amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#,##0'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 103
      end
      object g_rigthDBTableView1Column8: TcxGridDBColumn
        Caption = #3623#3591#3648#3591#3636#3609' IPD'
        DataBinding.FieldName = 'op_ipd_amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#,##0'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 110
      end
      object g_rigthDBTableView1Column9: TcxGridDBColumn
        DataBinding.FieldName = 'op_sts'
        Visible = False
      end
    end
    object g_rigthLevel1: TcxGridLevel
      GridView = g_rigthDBTableView1
    end
  end
  object cxPageControl4: TcxPageControl
    Left = 0
    Top = 288
    Width = 1055
    Height = 198
    Align = alBottom
    TabOrder = 1
    Properties.ActivePage = cxTabSheet7
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ExplicitWidth = 728
    ClientRectBottom = 194
    ClientRectLeft = 4
    ClientRectRight = 1051
    ClientRectTop = 4
    object cxTabSheet7: TcxTabSheet
      Caption = 'cxTabSheet7'
      ImageIndex = 0
      ExplicitWidth = 720
      object Label23: TLabel
        Left = 49
        Top = 41
        Width = 72
        Height = 13
        AutoSize = False
        Caption = #3610#3619#3636#3625#3633#3607#3588#3641#3656#3626#3633#3597#3597#3634' :'
        Transparent = True
      end
      object Label29: TLabel
        Left = 64
        Top = 87
        Width = 57
        Height = 13
        AutoSize = False
        Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3605#3657#3609' :'
        Transparent = True
      end
      object Label30: TLabel
        Left = 270
        Top = 86
        Width = 55
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3626#3636#3657#3609#3626#3640#3604' :'
        Transparent = True
      end
      object Label32: TLabel
        Left = 49
        Top = 109
        Width = 72
        Height = 13
        AutoSize = False
        Caption = #3623#3591#3648#3591#3636#3609#3629#3640#3610#3633#3605#3636#3648#3627#3605#3640' :'
        Transparent = True
      end
      object Label33: TLabel
        Left = 268
        Top = 110
        Width = 57
        Height = 13
        Caption = #3623#3591#3648#3591#3636#3609' OPD :'
        Transparent = True
      end
      object Label35: TLabel
        Left = 72
        Top = 134
        Width = 49
        Height = 13
        AutoSize = False
        Caption = #3623#3591#3648#3591#3636#3609' ER :'
        Transparent = True
      end
      object Label36: TLabel
        Left = 272
        Top = 133
        Width = 53
        Height = 13
        Caption = #3623#3591#3648#3591#3636#3609' IPD :'
        Transparent = True
      end
      object l_page: TLabel
        Left = 1091
        Top = 41
        Width = 32
        Height = 13
        Caption = 'l_page'
        Visible = False
      end
      object Label2: TLabel
        Left = 34
        Top = 64
        Width = 87
        Height = 13
        AutoSize = False
        Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3605#3657#3609#3626#3633#3597#3597#3634' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 240
        Top = 64
        Width = 85
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3626#3636#3657#3609#3626#3640#3604#3626#3633#3597#3597#3634' :'
        Transparent = True
      end
      object Label4: TLabel
        Left = 59
        Top = 19
        Width = 62
        Height = 13
        BiDiMode = bdLeftToRight
        Caption = #3621#3635#3604#3633#3610#3585#3634#3619#3651#3594#3657' :'
        ParentBiDiMode = False
        Transparent = True
      end
      object e_ar_cd: THisButtonEdit
        Tag = 1
        Left = 123
        Top = 38
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ar1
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
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 0
        OnExit = e_ar_cdExit
        Width = 103
      end
      object e_ar1: TcxTextEdit
        Left = 227
        Top = 39
        Properties.ReadOnly = True
        Style.Color = 16510691
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        TabOrder = 7
        Width = 202
      end
      object de_start: TcxDateEdit
        Left = 123
        Top = 84
        Enabled = False
        Properties.SaveTime = False
        Properties.ShowTime = False
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 1
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object de_end: TcxDateEdit
        Left = 326
        Top = 84
        Enabled = False
        Properties.ShowTime = False
        Properties.UseLeftAlignmentOnEditing = False
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 2
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object ce_acci_amount: TcxCurrencyEdit
        Left = 123
        Top = 107
        EditValue = 0.000000000000000000
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#'#3610#3634#3607
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 3
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object ce_opd_amount: TcxCurrencyEdit
        Left = 326
        Top = 107
        EditValue = 0.000000000000000000
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#'#3610#3634#3607
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 4
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object ce_er_amount: TcxCurrencyEdit
        Left = 123
        Top = 130
        EditValue = 0.000000000000000000
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#'#3610#3634#3607
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 5
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object ce_ipd_amount: TcxCurrencyEdit
        Left = 326
        Top = 130
        EditValue = 0.000000000000000000
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#'#3610#3634#3607
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 6
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object m_image: TcxImage
        Left = 816
        Top = 75
        Properties.Stretch = True
        TabOrder = 14
        Visible = False
        Height = 120
        Width = 205
      end
      object gb_add: TcxButton
        Left = 47
        Top = 158
        Width = 73
        Height = 22
        Caption = #3648#3614#3639#3656#3617
        TabOrder = 8
        TabStop = False
        OnClick = gb_addClick
      end
      object gb_edit: TcxButton
        Left = 124
        Top = 158
        Width = 73
        Height = 22
        Caption = #3649#3585#3657#3652#3586
        Enabled = False
        TabOrder = 9
        TabStop = False
        OnClick = gb_editClick
      end
      object gb_cancel: TcxButton
        Left = 201
        Top = 158
        Width = 73
        Height = 22
        Caption = #3618#3585#3648#3621#3636#3585
        Enabled = False
        TabOrder = 10
        TabStop = False
        OnClick = gb_cancelClick
      end
      object gb_save: TcxButton
        Left = 277
        Top = 158
        Width = 73
        Height = 22
        Caption = #3592#3633#3604#3648#3585#3655#3610
        Enabled = False
        TabOrder = 11
        TabStop = False
        OnClick = gb_saveClick
      end
      object b_add: TcxButton
        Left = 892
        Top = 63
        Width = 44
        Height = 21
        Caption = #3648#3614#3636#3656#3617
        Enabled = False
        TabOrder = 12
        TabStop = False
        Visible = False
        OnClick = b_addClick
      end
      object gb_close_sts: TcxButton
        Left = 646
        Top = 158
        Width = 73
        Height = 22
        Caption = #3611#3636#3604#3626#3606#3634#3609#3632
        Enabled = False
        TabOrder = 13
        TabStop = False
        OnClick = gb_close_stsClick
      end
      object b_close: TcxButton
        Left = 437
        Top = 158
        Width = 73
        Height = 22
        Cancel = True
        Caption = #3611#3636#3604
        ModalResult = 2
        TabOrder = 15
        TabStop = False
      end
      object b_prev: TcxButton
        Left = 1055
        Top = 40
        Width = 29
        Height = 25
        OptionsImage.Glyph.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFF9F9F9FFF4F4F4FFFCFCFCFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFA
          FAFFE8E8E8FFC6C5C3FFA89983FFA49272FFD9D8D6FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFFEEEEEEFFD0D0CFFFABA1
          90FFB99756FFEEC03EFFFDE145FFFEE847FFCAC4B7FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFEFEFEFFF4F4F4FFDADADAFFB2ACA3FFB19361FFE3B43FFFFDD6
          3FFFFEE948FFFEED4AFFFEEE4BFFFFE044FFCBC6B9FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7
          F7FFE1E1E1FFBBB8B3FFAA936FFFD6A542FFFCC939FFFEDD41FFFFE344FFFFE5
          45FFFFE646FFFFE847FFFFE948FFFFD23CFFCEC8BCFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFAFAFFE8E8E8FFC5C4C2FFA897
          7EFFC49749FFF6BA35FFFDCE3BFFFED840FFFEDA41FFFFDC41FFFEDE43FFFEE0
          44FFFFE34AFFFEE86AFFFEEE8DFFFED980FFDDDBD5FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFDFDFDFFEFEFEFFFD2D1D1FFA99E8FFFB58C52FFEBA833FFFCBF
          33FFFECA38FFFFCE39FFFED03CFFFED33DFFFED53FFFFFD943FFFEE064FFFEE8
          87FFFFEEA7FFFEEC9BFFFEE477FFF5BF4DFFF6F6F6FFFFFFFFFFFFFFFFFFF5F5
          F5FFD9D9D9FFAFA8A0FFA9865DFFDC9532FFF9AE2BFFFEBC30FFFFC032FFFFC3
          34FFFFC736FFFFC937FFFFCD3DFFFFD65BFFFFE181FFFFE9A4FFFFE89CFFFFE2
          7AFFFFDC57FFFFDA47FFFFD040FFD6B065FFFFFFFFFFFFFFFFFFFAFAFAFFAB94
          7FFFC27C36FFE88D23FFF19D27FFF7A92BFFFCB32CFFFEB92FFFFEBC31FFFFC0
          35FFFECB54FFFFD87AFFFEE39FFFFEE39DFFFEDC7BFFFFD65FFFFED556FFFED9
          61FFFFDB67FFFEDD6CFFFECD5BFFC6B594FFFFFFFFFFFFFFFFFFEDEDECFFF4AC
          2FFFEF9D27FFE78C22FFEC9424FFF19E27FFF7A82BFFFCBB48FFFECE72FFFFDC
          9BFFFFDE9EFFFFD579FFFFCB54FFFFCB4CFFFFD05BFFFFD463FFFFD668FFFFD8
          6CFFFFDA71FFFFDB75FFFDC04FFFD8D4CDFFFFFFFFFFFFFFFFFFE9E8E7FFFEB9
          30FFFEBB31FFFBB530FFF1A641FFF1B46AFFF7CC96FFFAD39DFFFBCA7AFFFDC0
          4FFFFEBA33FFFFC246FFFECA5EFFFECE65FFFED06AFFFFD36DFFFED573FFFED8
          77FFFFD97AFFFED87FFFF3B34AFFFBFBFBFFFFFFFFFFFFFFFFFFE6E4E1FFFEBB
          3AFFFECC6DFFFFD995FFFEDDA1FFFDCF80FFF4B04FFFEF9B2BFFF3A229FFF8AE
          36FFFCBF59FFFEC764FFFECB6AFFFECE6FFFFED074FFFFD377FFFED57DFFFED7
          80FFFFD985FFFCD282FFCEA567FFFFFFFFFFFFFFFFFFFFFFFFFFF6F5F5FFF6BD
          56FFFDCF80FFFDC157FFFDB533FFFDB32DFFFDB32CFFF8AA2BFFF2A641FFF4B5
          62FFF7BD6AFFFAC36EFFFDC974FFFECD79FFFED17EFFFFD381FFFED586FFFED8
          8AFFFFD98EFFF8C477FFC4B096FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0DD
          D8FFD4AD6BFFF8AB2DFFF8AB2AFFF8AB2AFFF8AB2AFFF8B547FFF9C26DFFF6BD
          71FFF4BB74FFF6BF78FFF8C57DFFFACA82FFFCCF87FFFDD38CFFFED690FFFED9
          94FFFEDA98FFF2B261FFD7D3CDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFDDD9D3FFD3AB6EFFF3A32CFFF4A634FFF7BF73FFF7C179FFF7C2
          7CFFF6C380FFF5C284FFF4C388FFF6C78CFFF8CC91FFFAD096FFFBD49AFFFCD7
          9EFFFCD8A2FFE1A055FFF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFE1DDD8FFD3A86EFFF0A74AFFF3BA76FFF4C2
          87FFF4C48BFFF4C58FFFF4C693FFF4C797FFF5CA9BFFF7CE9FFFF8D2A3FFF9D5
          A7FFF7D1A6FFC69A6CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2DED9FFCEA26DFFEAA0
          4EFFF0BB83FFF3C79AFFF3C89DFFF3C9A1FFF3CBA5FFF4CEA9FFF5D2AEFFF7D5
          B2FFF0C195FFC1AD99FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1DF
          DCFFC29A70FFE69A51FFEFBD90FFF2CCACFFF2CEB0FFF3D0B4FFF3D2B8FFF5D6
          BDFFE8A977FFE2DFDCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFE1DEDCFFBF946EFFE39350FFEEC09DFFF3D4BFFFF3D6C3FFF4DB
          CBFFD99768FFFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E0DEFFBF9372FFDC8B53FFEDC2A7FFF5DF
          D3FFC19377FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4E1DFFFBC8E71FFD886
          58FFCCBCB4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFC
          FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        TabOrder = 16
        Visible = False
        OnClick = b_prevClick
      end
      object b_next: TcxButton
        Left = 1169
        Top = 33
        Width = 29
        Height = 25
        OptionsImage.Glyph.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFA
          FAFFF2F2F2FFF8F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFB7AE
          9EFFA28E6AFFA59C8DFFC7C6C6FFE8E8E8FFFAFAFAFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFE1C2
          57FFFEED4BFFFCD841FFDCAF41FFAA8F61FFABA69DFFD1D1D1FFEEEEEEFFFCFC
          FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFE2BC
          51FFFEED4BFFFFED4AFFFEEC4AFFFEE446FFF9CC3CFFCDA245FFA4906DFFB4B2
          AFFFD9D9D9FFF3F3F3FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2B9
          56FFFFE446FFFFE847FFFFE747FFFFE646FFFFE445FFFFE244FFFED73EFFF6C0
          38FFBE964CFFA1937CFFBDBCBAFFE1E1E1FFF7F7F7FFFEFEFEFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0B5
          7AFFFEEA9DFFFFEC80FFFEE65EFFFEE146FFFFDF42FFFEDD42FFFEDB41FFFFD9
          3FFFFED53FFFFDC837FFE9AD37FFB08D54FFA3998BFFC7C6C6FFE8E8E8FFFAFA
          FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC7B8
          96FFFED057FFFFE985FFFEEEA6FFFEEC9EFFFFE57AFFFEDD57FFFED740FFFFD4
          3DFFFED23CFFFFCF3AFFFECC39FFFEC737FFFAB831FFD89B39FFA6885EFFAAA4
          9DFFD1D1D1FFEEEEEEFFFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD7D4
          CCFFFEBF35FFFFDB49FFFFDA4AFFFFDE64FFFFE487FFFFE9A5FFFFE79AFFFFDD
          73FFFFD24EFFFFCB39FFFFC836FFFFC535FFFFC233FFFFBF31FFFDB82FFFF5A6
          2AFFC5893CFF9E866AFFB2AFACFFD9D9D9FFF5F5F5FFFFFFFFFFFFFFFFFFF8F8
          F8FFF5B946FFFFDB6DFFFEDC6BFFFEDA66FFFFD85CFFFED555FFFED869FFFFDE
          87FFFEE5A4FFFFDF94FFFED36DFFFEC646FFFEBE32FFFFBB2FFFFEB62EFFFAAF
          2CFFF5A528FFED9726FFDF8624FFB17943FFB8B2ACFFFFFFFFFFFFFFFFFFFFFF
          FFFFD5AD64FFFED471FFFFDB74FFFFD96FFFFFD76BFFFFD566FFFFD361FFFFCE
          56FFFFCA4AFFFFCE60FFFFD888FFFFE0A5FFFFD78EFFFEC763FFFAB33AFFF4A4
          28FFEF9A25FFEA9023FFEA9123FFF6AD2CFFC3A476FFFFFFFFFFFFFFFFFFFFFF
          FFFFC4B396FFFBC765FFFEDA7EFFFED97AFFFFD675FFFED471FFFED26DFFFFCF
          67FFFECD63FFFFC756FFFEBE3CFFFEBA38FFFCC360FFFACD88FFF9D4A2FFF5C4
          87FFF0AC59FFF6AD39FFFEBB31FFFFBB30FFC9AC74FFFFFFFFFFFFFFFFFFFFFF
          FFFFDAD5CFFFF7B755FFFEDA87FFFED983FFFFD67EFFFED47BFFFED277FFFFCF
          71FFFECD6DFFFEC967FFFDC563FFFAB94CFFF6A72DFFF19E26FFEF9F34FFF9BF
          63FFFED68EFFFEDEA4FFFED587FFFFC65AFFCCAF77FFFFFFFFFFFFFFFFFFFFFF
          FFFFFCFCFCFFEDA94BFFFDD790FFFED98DFFFFD789FFFED484FFFED280FFFECF
          7BFFFDCC77FFFBC772FFF9C06DFFF6BA68FFF2B05AFFF4A530FFFBB02CFFFDB3
          2DFFFDB32CFFFDB83DFFFDC668FFFDCC79FFC8B38BFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFC89D65FFFAD193FFFED997FFFED793FFFED48FFFFDD18AFFFBCD
          86FFF9C880FFF7C37BFFF5BD77FFF5BC73FFF8C070FFF9BF65FFF8AD31FFF8AA
          2AFFF8AA2AFFF8AA2AFFE8A941FFC9B99FFFFAFAFAFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFC3AE97FFF4C082FFFCD8A0FFFCD59CFFFAD298FFF9CE94FFF7CA
          8FFFF5C58BFFF4C287FFF6C283FFF6C280FFF7C17CFFF7C077FFF5B65DFFF3A1
          28FFE6A340FFC8B79EFFF7F6F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFDBD6D1FFECAA68FFF9D7AAFFF8D4A6FFF7D0A2FFF6CD9DFFF4C9
          99FFF4C796FFF4C692FFF4C58EFFF4C38AFFF4C184FFF1B05EFFE3A14CFFC9B8
          A3FFF8F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFF9F9F9FFDD9555FFF7D6B4FFF6D4B0FFF5D0ACFFF3CCA8FFF3CA
          A4FFF3C8A0FFF3C79CFFF2C494FFEEAD67FFDD9A4BFFC8B8A3FFFAFAFAFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFC08F67FFF4D4BAFFF4D4BAFFF3D1B6FFF2CFB2FFF3CD
          AEFFF2C9A6FFEBAA6EFFD8934CFFC7B6A3FFF8F8F8FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFBDA898FFEEC5A9FFF3D7C5FFF3D5C1FFF2D0B8FFE8A7
          74FFD58B4BFFC8B6A6FFFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFDAD6D3FFE7AE8BFFF3D6C6FFE5A47AFFCD814AFFC7B5
          A6FFFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFBFBFBFFC58968FFBE7A51FFC4B5ABFFFBFBFBFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        TabOrder = 17
        Visible = False
        OnClick = b_nextClick
      end
      object b_edit: TcxButton
        Left = 892
        Top = 86
        Width = 44
        Height = 21
        Caption = #3649#3585#3657#3652#3586
        Enabled = False
        TabOrder = 18
        TabStop = False
        Visible = False
        OnClick = b_add1Click
      end
      object b_del: TcxButton
        Left = 892
        Top = 109
        Width = 44
        Height = 21
        Caption = #3621#3610
        Enabled = False
        TabOrder = 19
        TabStop = False
        Visible = False
        OnClick = b_add1Click
      end
      object dbi_image: TcxDBImage
        Left = 1090
        Top = 64
        DataBinding.DataField = 'FN_IMAGE'
        DataBinding.DataSource = ds_image
        TabOrder = 20
        Visible = False
        Height = 129
        Width = 201
      end
      object b_scan: TcxButton
        Tag = 1
        Left = 892
        Top = 40
        Width = 44
        Height = 21
        Caption = 'Scan'
        Enabled = False
        TabOrder = 21
        TabStop = False
        Visible = False
        OnClick = b_scanClick
      end
      object b_scan_setup: TcxButton
        Tag = 1
        Left = 939
        Top = 40
        Width = 88
        Height = 21
        Caption = 'Scan setup'
        Enabled = False
        TabOrder = 22
        TabStop = False
        Visible = False
        OnClick = b_scan_setupClick
      end
      object DBAdvSmoothImageListBox1: TDBAdvSmoothImageListBox
        Left = 769
        Top = 151
        Width = 258
        Height = 147
        ScrollType = stNormal
        ZoomAnimationFactor = 1.500000000000000000
        SelectedItemIndex = 0
        Items = <>
        TopLayerItems = <>
        ItemAppearance.ImageMargin.Left = 0
        ItemAppearance.ImageMargin.Top = 0
        ItemAppearance.ImageMargin.Right = 0
        ItemAppearance.ImageMargin.Bottom = 0
        ItemAppearance.TextMargin.Left = 0
        ItemAppearance.TextMargin.Top = 0
        ItemAppearance.TextMargin.Right = 0
        ItemAppearance.TextMargin.Bottom = 0
        ItemAppearance.Fill.Color = 16773091
        ItemAppearance.Fill.ColorTo = 16768452
        ItemAppearance.Fill.ColorMirror = 16765357
        ItemAppearance.Fill.ColorMirrorTo = 16767936
        ItemAppearance.Fill.GradientType = gtVertical
        ItemAppearance.Fill.GradientMirrorType = gtVertical
        ItemAppearance.Fill.BorderColor = 16765357
        ItemAppearance.Fill.Rounding = 0
        ItemAppearance.Fill.ShadowOffset = 0
        ItemAppearance.Fill.Glow = gmNone
        ItemAppearance.SelectedFill.Color = 11196927
        ItemAppearance.SelectedFill.ColorTo = 7257087
        ItemAppearance.SelectedFill.ColorMirror = 4370174
        ItemAppearance.SelectedFill.ColorMirrorTo = 8053246
        ItemAppearance.SelectedFill.GradientType = gtVertical
        ItemAppearance.SelectedFill.GradientMirrorType = gtVertical
        ItemAppearance.SelectedFill.BorderColor = 16765357
        ItemAppearance.SelectedFill.Rounding = 0
        ItemAppearance.SelectedFill.ShadowOffset = 0
        ItemAppearance.SelectedFill.Glow = gmNone
        ItemAppearance.DisabledFill.Color = 15921906
        ItemAppearance.DisabledFill.ColorTo = 11974326
        ItemAppearance.DisabledFill.ColorMirror = 11974326
        ItemAppearance.DisabledFill.ColorMirrorTo = 15921906
        ItemAppearance.DisabledFill.GradientType = gtVertical
        ItemAppearance.DisabledFill.GradientMirrorType = gtVertical
        ItemAppearance.DisabledFill.BorderColor = 16765357
        ItemAppearance.DisabledFill.Rounding = 0
        ItemAppearance.DisabledFill.ShadowOffset = 0
        ItemAppearance.DisabledFill.Glow = gmNone
        ItemAppearance.HoverFill.Color = 15465983
        ItemAppearance.HoverFill.ColorTo = 11332863
        ItemAppearance.HoverFill.ColorMirror = 5888767
        ItemAppearance.HoverFill.ColorMirrorTo = 10807807
        ItemAppearance.HoverFill.GradientType = gtVertical
        ItemAppearance.HoverFill.GradientMirrorType = gtVertical
        ItemAppearance.HoverFill.BorderColor = 10079963
        ItemAppearance.HoverFill.Rounding = 0
        ItemAppearance.HoverFill.ShadowOffset = 0
        ItemAppearance.HoverFill.Glow = gmNone
        ItemAppearance.Splitter.Fill.Color = 11196927
        ItemAppearance.Splitter.Fill.ColorTo = 7257087
        ItemAppearance.Splitter.Fill.ColorMirror = clNone
        ItemAppearance.Splitter.Fill.ColorMirrorTo = clNone
        ItemAppearance.Splitter.Fill.GradientType = gtHorizontal
        ItemAppearance.Splitter.Fill.GradientMirrorType = gtSolid
        ItemAppearance.Splitter.Fill.BorderColor = 16765357
        ItemAppearance.Splitter.Fill.Rounding = 0
        ItemAppearance.Splitter.Fill.ShadowOffset = 0
        ItemAppearance.Splitter.Fill.Glow = gmNone
        ItemAppearance.Splitter.TextFont.Charset = DEFAULT_CHARSET
        ItemAppearance.Splitter.TextFont.Color = clWindowText
        ItemAppearance.Splitter.TextFont.Height = -11
        ItemAppearance.Splitter.TextFont.Name = 'Tahoma'
        ItemAppearance.Splitter.TextFont.Style = []
        ItemAppearance.Splitter.ExpanderColor = 16773091
        ItemAppearance.Splitter.ExpanderDownColor = 7257087
        ItemAppearance.Splitter.ExpanderHoverColor = 11196927
        Header.Caption = 'Header'
        Header.Font.Charset = DEFAULT_CHARSET
        Header.Font.Color = 7485192
        Header.Font.Height = -13
        Header.Font.Name = 'Tahoma'
        Header.Font.Style = []
        Header.Fill.Color = 16773091
        Header.Fill.ColorTo = 16765615
        Header.Fill.ColorMirror = clNone
        Header.Fill.ColorMirrorTo = clNone
        Header.Fill.GradientType = gtVertical
        Header.Fill.GradientMirrorType = gtSolid
        Header.Fill.BorderColor = 16765615
        Header.Fill.Rounding = 0
        Header.Fill.ShadowOffset = 0
        Header.Fill.Glow = gmNone
        Header.Visible = False
        Header.Navigator.Visible = False
        Header.Navigator.Color = 16773091
        Header.Navigator.HintNext = 'Next Item'
        Header.Navigator.HintPrevious = 'Previous Item'
        Header.Navigator.HintNextPage = 'Next Page'
        Header.Navigator.HintPreviousPage = 'Previous Page'
        Header.Navigator.DisabledColor = clGray
        Header.Navigator.HoverColor = 11196927
        Header.Navigator.DownColor = 7257087
        Header.Navigator.BorderColor = clBlack
        Footer.Caption = 'Footer'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = 7485192
        Footer.Font.Height = -13
        Footer.Font.Name = 'Tahoma'
        Footer.Font.Style = []
        Footer.Fill.Color = 16773091
        Footer.Fill.ColorTo = 16765615
        Footer.Fill.ColorMirror = clNone
        Footer.Fill.ColorMirrorTo = clNone
        Footer.Fill.GradientType = gtVertical
        Footer.Fill.GradientMirrorType = gtSolid
        Footer.Fill.BorderColor = 16765615
        Footer.Fill.Rounding = 0
        Footer.Fill.ShadowOffset = 0
        Footer.Fill.Glow = gmNone
        Footer.Visible = False
        Footer.Navigator.Visible = True
        Footer.Navigator.Color = 16773091
        Footer.Navigator.HintNext = 'Next Item'
        Footer.Navigator.HintPrevious = 'Previous Item'
        Footer.Navigator.HintNextPage = 'Next Page'
        Footer.Navigator.HintPreviousPage = 'Previous Page'
        Footer.Navigator.DisabledColor = clGray
        Footer.Navigator.HoverColor = 11196927
        Footer.Navigator.DownColor = 7257087
        Footer.Navigator.BorderColor = clBlack
        Fill.Color = 14464664
        Fill.ColorTo = 14464664
        Fill.ColorMirror = clNone
        Fill.ColorMirrorTo = clNone
        Fill.GradientType = gtVertical
        Fill.GradientMirrorType = gtSolid
        Fill.BorderColor = clNone
        Fill.Rounding = 0
        Fill.ShadowOffset = 0
        Fill.Glow = gmNone
        DefaultHTMLText.Location = cpTopLeft
        DefaultHTMLText.Font.Charset = DEFAULT_CHARSET
        DefaultHTMLText.Font.Color = clWindowText
        DefaultHTMLText.Font.Height = -11
        DefaultHTMLText.Font.Name = 'Tahoma'
        DefaultHTMLText.Font.Style = []
        Rows = 1
        ZoomMode = zmAspectRatio
        ZoomOnTop = True
        TabOrder = 23
        Visible = False
        DataBinding.ImageField = 'fn_image'
        DataSource = ds_image
      end
      object de_BEGINCONTRACT: TcxDateEdit
        Left = 123
        Top = 61
        Enabled = False
        Properties.Nullstring = 'No date set'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.UseNullString = True
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 24
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object de_ENDCONTRACT: TcxDateEdit
        Left = 326
        Top = 61
        Enabled = False
        Properties.Nullstring = 'No date set'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.UseNullString = True
        Style.TextColor = clBlack
        StyleDisabled.Color = 16510691
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 12900351
        StyleFocused.TextColor = clBlack
        StyleHot.Color = 13828095
        TabOrder = 25
        OnKeyDown = de_startKeyDown
        Width = 103
      end
      object mm_contract: TcxMemo
        Left = 436
        Top = 39
        Properties.ReadOnly = True
        Properties.WantTabs = True
        Style.Color = clInfoBk
        TabOrder = 26
        Height = 89
        Width = 185
      end
      object b_ok: TcxButton
        Left = 513
        Top = 158
        Width = 73
        Height = 22
        Cancel = True
        Caption = #3605#3585#3621#3591
        ModalResult = 1
        TabOrder = 27
        TabStop = False
        Visible = False
      end
      object b_ar_picture: TcxButton
        Left = 626
        Top = 40
        Width = 73
        Height = 22
        Caption = #3616#3634#3614#3585#3619#3617#3608#3619#3619#3617#3660
        LookAndFeel.Kind = lfUltraFlat
        LookAndFeel.NativeStyle = False
        TabOrder = 28
        Visible = False
        OnClick = b_ar_pictureClick
      end
      object cb_ar_default: TcxCheckBox
        Left = 433
        Top = 132
        Caption = 'Default AR'
        Enabled = False
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.TextColor = clBlack
        TabOrder = 29
        Transparent = True
        Width = 74
      end
      object cb_sequence: TcxComboBox
        Left = 123
        Top = 15
        Enabled = False
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          '1'
          '2'
          '3'
          '4'
          '5'
          '6'
          '7'
          '8'
          '9'
          '10')
        TabOrder = 30
        Width = 103
      end
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 1055
    Height = 31
    Align = alTop
    TabOrder = 2
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ExplicitWidth = 728
    ClientRectBottom = 27
    ClientRectLeft = 4
    ClientRectRight = 1051
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitWidth = 720
      object l_hn_local: TLabel
        Left = 53
        Top = 6
        Width = 45
        Height = 18
        Caption = 'XXXXX'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label52: TLabel
        Left = 19
        Top = 6
        Width = 30
        Height = 18
        Alignment = taRightJustify
        Caption = 'HN :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label1: TLabel
        Left = 156
        Top = 6
        Width = 85
        Height = 18
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621' :'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object l_ptname: TLabel
        Left = 247
        Top = 7
        Width = 45
        Height = 18
        Caption = 'XXXXX'
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
    end
  end
  object cds_image: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 390
    Top = 181
  end
  object ds_load: TDataSource
    DataSet = cds_load
    Left = 174
    Top = 144
  end
  object cds_load: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_loadAfterScroll
    Left = 153
    Top = 120
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 355
    Top = 99
  end
  object t_main: TTimer
    Enabled = False
    Interval = 100
    OnTimer = t_mainTimer
    Left = 231
    Top = 76
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 156
    Top = 74
    PixelsPerInch = 96
    object cs_close: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clRed
      Font.Charset = THAI_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object opd_open: TOpenPictureDialog
    Left = 352
    Top = 175
  end
  object ic_image: TcxImageCollection
    Left = 787
    Top = 390
  end
  object ds_image: TDataSource
    DataSet = cds_image
    Left = 430
    Top = 208
  end
  object cds_update_image: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_image'
    RemoteServer = dm_master.socket_conn
    Left = 569
    Top = 206
  end
  object cds_procedure: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_procedure'
    RemoteServer = dm_master.socket_conn
    Left = 269
    Top = 141
    object IntegerField4: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'cal_order'
      Calculated = True
    end
    object StringField58: TStringField
      DisplayWidth = 15
      FieldName = 'op_hn'
      Size = 15
    end
    object StringField59: TStringField
      DisplayWidth = 13
      FieldName = 'op_id_no'
      Size = 13
    end
    object StringField60: TStringField
      FieldName = 'pb_dep_des'
      Size = 50
    end
    object StringField61: TStringField
      FieldName = 'fn_pay_des'
      Size = 40
    end
    object StringField62: TStringField
      FieldName = 'op_card_sts'
      Size = 1
    end
    object StringField63: TStringField
      FieldName = 'ptname'
      Size = 50
    end
    object StringField64: TStringField
      FieldName = 'disease_sts'
    end
    object StringField65: TStringField
      DisplayWidth = 25
      FieldKind = fkCalculated
      FieldName = 'cal_age_yr'
      Size = 25
      Calculated = True
    end
    object StringField66: TStringField
      FieldName = 'op_hn_local'
    end
    object StringField67: TStringField
      FieldName = 'op_name'
      Size = 40
    end
    object StringField68: TStringField
      FieldName = 'op_sname'
      Size = 40
    end
    object StringField69: TStringField
      FieldName = 'op_passport_no'
      Size = 10
    end
    object StringField70: TStringField
      FieldName = 'op_dep_cd'
    end
    object DateField3: TDateField
      FieldName = 'op_vt_date'
    end
    object TimeField3: TTimeField
      FieldName = 'op_opd_card_time'
    end
    object StringField71: TStringField
      FieldName = 'fn_pay_cd'
    end
    object StringField72: TStringField
      FieldName = 'pb_rec_des'
      Size = 40
    end
    object StringField73: TStringField
      FieldName = 'AD_STS'
    end
    object StringField74: TStringField
      FieldName = 'ar_code'
    end
    object StringField75: TStringField
      FieldName = 'card_sts'
      Size = 15
    end
    object FloatField3: TFloatField
      FieldName = 'op_gen_id'
    end
    object StringField76: TStringField
      FieldName = 'op_opd_card_date'
    end
    object StringField77: TStringField
      FieldName = 'op_birth_local'
    end
    object StringField78: TStringField
      FieldName = 'op_opd_card_datetime'
      Size = 25
    end
    object StringField79: TStringField
      FieldName = 'FN_PAY_CD3'
    end
    object StringField80: TStringField
      FieldName = 'pb_cmp_des'
      Size = 100
    end
    object StringField81: TStringField
      FieldName = 'pb_cmp_cd'
    end
    object StringField82: TStringField
      FieldName = 'ip_admit_an'
    end
    object StringField83: TStringField
      FieldName = 'ip_admit_datetime'
    end
    object StringField84: TStringField
      FieldName = 'op_hn_local_show'
    end
    object StringField85: TStringField
      FieldName = 'op_pay'
    end
    object StringField86: TStringField
      FieldName = 'op_pay_ar'
    end
    object StringField87: TStringField
      FieldName = 'Ages'
      Size = 50
    end
    object StringField88: TStringField
      FieldName = 'pb_user_card'
    end
    object StringField89: TStringField
      FieldName = 'pb_datetime_card_show'
      Size = 30
    end
    object SQLTimeStampField3: TSQLTimeStampField
      FieldName = 'pb_now'
    end
    object SQLTimeStampField4: TSQLTimeStampField
      FieldName = 'op_birth'
    end
    object StringField90: TStringField
      FieldName = 'op_memo'
      Size = 255
    end
  end
  object cds_check: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 491
    Top = 99
  end
end
