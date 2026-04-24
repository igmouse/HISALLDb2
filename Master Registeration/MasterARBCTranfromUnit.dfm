object MasterARBCTranfromFra: TMasterARBCTranfromFra
  Left = 0
  Top = 0
  Width = 847
  Height = 466
  Align = alClient
  TabOrder = 0
  ExplicitWidth = 451
  ExplicitHeight = 304
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 316
    Width = 847
    Height = 150
    Align = alBottom
    TabOrder = 0
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ExplicitTop = 154
    ExplicitWidth = 451
    ClientRectBottom = 146
    ClientRectLeft = 4
    ClientRectRight = 843
    ClientRectTop = 4
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      ExplicitWidth = 443
      object Label2: TLabel
        Left = 60
        Top = 11
        Width = 59
        Height = 13
        Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609' :'
        Transparent = True
      end
      object Label1: TLabel
        Left = 79
        Top = 84
        Width = 42
        Height = 13
        Caption = #3619#3627#3633#3626' BC :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 51
        Top = 60
        Width = 70
        Height = 13
        Caption = #3611#3619#3632#3648#3616#3607#3588#3609#3652#3586#3657' :'
        Transparent = True
      end
      object Label4: TLabel
        Left = 220
        Top = 61
        Width = 78
        Height = 13
        Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619' :'
        Transparent = True
      end
      object Label5: TLabel
        Left = 19
        Top = 36
        Width = 98
        Height = 13
        Caption = #3611#3619#3632#3648#3616#3607#3585#3634#3619#3594#3635#3619#3632#3648#3591#3636#3609' :'
        Transparent = True
      end
      object Label6: TLabel
        Left = 490
        Top = 83
        Width = 56
        Height = 13
        Caption = 'Book code :'
        Transparent = True
      end
      object e_fn_bc_des: TcxTextEdit
        Left = 215
        Top = 81
        Enabled = False
        ParentColor = True
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16768443
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 4
        Width = 273
      end
      object b_add: TcxButton
        Left = 124
        Top = 111
        Width = 75
        Height = 25
        Caption = #3648#3614#3636#3656#3617
        Enabled = False
        TabOrder = 5
        OnClick = b_addClick
      end
      object b_edit: TcxButton
        Left = 201
        Top = 111
        Width = 75
        Height = 25
        Caption = #3649#3585#3657#3652#3586
        Enabled = False
        TabOrder = 6
        OnClick = b_editClick
      end
      object b_del: TcxButton
        Left = 355
        Top = 111
        Width = 75
        Height = 25
        Caption = #3621#3610
        Enabled = False
        TabOrder = 7
        OnClick = b_delClick
      end
      object b_cancel: TcxButton
        Left = 278
        Top = 111
        Width = 75
        Height = 25
        Caption = #3618#3585#3648#3621#3636#3585
        Enabled = False
        TabOrder = 8
        OnClick = b_cancelClick
      end
      object b_save: TcxButton
        Left = 432
        Top = 111
        Width = 75
        Height = 25
        Caption = #3610#3633#3609#3607#3638#3585
        Enabled = False
        TabOrder = 3
        OnClick = b_saveClick
      end
      object hbe_bc_cd: THisButtonEdit
        Tag = 1
        Left = 123
        Top = 81
        HISProperties.DataSource = dm_master.ds_BCCHARTOFACCOUNT
        HISProperties.Lookup = e_fn_bc_des
        HISProperties.FieldsName = 'code;name1'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626' BC";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = 'Code;Description'
        HISProperties.ReturnValue = 'code'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'code'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'name1'
        HISProperties.DefaultSearch = 0
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Style.Color = clWhite
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16768443
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 2
        Width = 91
      end
      object e_fn_des: TcxTextEdit
        Left = 215
        Top = 9
        Enabled = False
        StyleDisabled.Color = 16768443
        StyleDisabled.TextColor = clBlack
        TabOrder = 9
        Width = 390
      end
      object e_fn_cd: TcxTextEdit
        Left = 123
        Top = 9
        Enabled = False
        StyleDisabled.Color = 16768443
        StyleDisabled.TextColor = clBlack
        TabOrder = 10
        Width = 91
      end
      object cb_io: TcxComboBox
        Left = 124
        Top = 57
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          #3588#3609#3652#3586#3657#3609#3629#3585
          #3588#3609#3652#3586#3657#3651#3609
          #3652#3617#3656#3617#3637#3588#3656#3634)
        StyleDisabled.Color = 16768443
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Width = 91
      end
      object cb_cb: TcxComboBox
        Left = 301
        Top = 57
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'CREDIT'
          'DEBIT')
        StyleDisabled.Color = 16768443
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Width = 91
      end
      object cb_bookcode: TcxComboBox
        Left = 550
        Top = 81
        Enabled = False
        Properties.Items.Strings = (
          '01'
          '02'
          '03'
          '04'
          '05'
          '06'
          '07'
          '08'
          '09'
          '10'
          '11'
          '12'
          '13'
          '14'
          '15'
          '16'
          '17'
          '18'
          '19'
          '20')
        StyleDisabled.Color = 16768443
        StyleDisabled.TextColor = clBlack
        TabOrder = 12
        Text = '01'
        Width = 55
      end
      object b_print: TcxButton
        Left = 509
        Top = 111
        Width = 75
        Height = 25
        Caption = #3614#3636#3617#3614#3660
        TabOrder = 13
        OnClick = b_printClick
      end
      object bCopy: TcxButton
        Left = 585
        Top = 111
        Width = 75
        Height = 25
        Caption = 'Copy'
        TabOrder = 14
        Visible = False
        OnClick = bCopyClick
      end
      object bPaste: TcxButton
        Left = 662
        Top = 111
        Width = 75
        Height = 25
        Caption = 'Paste'
        TabOrder = 15
        Visible = False
      end
      object cxTextEdit1: TcxTextEdit
        Left = 214
        Top = 33
        Enabled = False
        ParentColor = True
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16768443
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 16
        Width = 391
      end
      object hbe_type: THisButtonEdit
        Tag = 1
        Left = 123
        Top = 33
        HISProperties.DataSource = dm_master.ds_fnm_document_type
        HISProperties.Lookup = cxTextEdit1
        HISProperties.FieldsName = 'fn_doc_type;fn_doc_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = 'Code;Description'
        HISProperties.ReturnValue = 'fn_doc_type'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_doc_type'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_doc_des'
        HISProperties.DefaultSearch = 0
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Style.Color = clWhite
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.Color = 16768443
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 11
        Width = 91
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 0
    Width = 452
    Height = 316
    Align = alLeft
    TabOrder = 1
    ExplicitHeight = 154
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = ds_fn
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
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
        DataBinding.FieldName = 'fn_cd'
        HeaderAlignmentHorz = taCenter
        Width = 116
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3652#3607#3618
        DataBinding.FieldName = 'FN_DESTHI'
        HeaderAlignmentHorz = taCenter
        Width = 266
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3629#3633#3591#3585#3620#3625
        DataBinding.FieldName = 'FN_DESENG'
        HeaderAlignmentHorz = taCenter
        Width = 281
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 452
    Top = 0
    Width = 8
    Height = 316
    HotZoneClassName = 'TcxXPTaskBarStyle'
    Control = cxGrid1
    ExplicitHeight = 154
  end
  object cxPageControl1: TcxPageControl
    Left = 460
    Top = 0
    Width = 387
    Height = 316
    Align = alClient
    TabOrder = 3
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    Properties.HotTrack = True
    ExplicitWidth = 352
    ExplicitHeight = 154
    ClientRectBottom = 312
    ClientRectLeft = 4
    ClientRectRight = 383
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitWidth = 344
      ExplicitHeight = 146
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 379
        Height = 308
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 344
        ExplicitHeight = 146
        object cxGridDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = ds_bc
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Indicator = True
          Styles.ContentOdd = cxStyle1
          object cxGridDBTableView1Column2: TcxGridDBColumn
            Caption = #3611#3619#3632#3648#3616#3607#3585#3634#3619#3594#3635#3619#3632#3648#3591#3636#3609
            DataBinding.FieldName = 'FN_DOC_TYPE'
            PropertiesClassName = 'TcxRadioGroupProperties'
            Properties.Items = <
              item
                Caption = #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609
                Value = '001'
              end
              item
                Caption = #3651#3610#3649#3592#3657#3591#3627#3609#3637#3657
                Value = '002'
              end
              item
                Caption = #3651#3610#3649#3592#3657#3591#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
                Value = '003'
              end
              item
                Caption = #3651#3610#3594#3635#3619#3632#3627#3609#3637#3657
                Value = '006'
              end
              item
                Caption = #3651#3610#3648#3626#3619#3655#3592' Extra'
                Value = '004'
              end
              item
                Caption = #3648#3591#3636#3609#3613#3634#3585
                Value = #3648#3591#3636#3609#3613#3634#3585
              end
              item
                Caption = #3648#3591#3636#3609#3617#3633#3604#3592#3635
                Value = #3648#3591#3636#3609#3617#3633#3604#3592#3635
              end
              item
                Caption = #3651#3610#3649#3592#3657#3591#3627#3609#3637#3657#3614#3636#3648#3624#3625
                Value = '009'
              end
              item
                Caption = #3651#3610#3648#3626#3619#3655#3592#3619#3633#3610#3648#3591#3636#3609#3614#3636#3648#3624#3625
                Value = '007'
              end>
            Visible = False
            GroupIndex = 0
            HeaderAlignmentHorz = taCenter
            Width = 118
          end
          object cxGridDBColumn1: TcxGridDBColumn
            Caption = #3611#3619#3632#3648#3616#3607#3588#3609#3652#3586#3657
            DataBinding.FieldName = 'IO_STS'
            PropertiesClassName = 'TcxRadioGroupProperties'
            Properties.Items = <
              item
                Caption = #3588#3609#3652#3586#3657#3609#3629#3585
                Value = #3588#3609#3652#3586#3657#3609#3629#3585
              end
              item
                Caption = #3588#3609#3652#3586#3657#3651#3609
                Value = #3588#3609#3652#3586#3657#3651#3609
              end
              item
                Caption = #3652#3617#3656#3617#3637#3588#3656#3634
                Value = #3652#3617#3656#3617#3637#3588#3656#3634
              end>
            Visible = False
            GroupIndex = 1
            HeaderAlignmentHorz = taCenter
            Width = 94
          end
          object cxGridDBColumn2: TcxGridDBColumn
            Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'CB_STS'
            PropertiesClassName = 'TcxRadioGroupProperties'
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = 'DEBIT'
                Value = 'DEBIT'
              end
              item
                Caption = 'CREDIT'
                Value = 'CREDIT'
              end>
            HeaderAlignmentHorz = taCenter
            Width = 124
          end
          object cxGridDBColumn3: TcxGridDBColumn
            Caption = #3619#3627#3633#3626' BC'
            DataBinding.FieldName = 'BC_CD'
            HeaderAlignmentHorz = taCenter
            Width = 92
          end
          object cxGridDBTableView1Column1: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            DataBinding.FieldName = 'BC_DES'
            HeaderAlignmentHorz = taCenter
            Width = 294
          end
          object cxGridDBTableView1Column3: TcxGridDBColumn
            Caption = 'Book code'
            DataBinding.FieldName = 'BC_BOOK_CD'
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            MinWidth = 30
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
  object cds_fn: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_fnAfterScroll
    Left = 189
    Top = 68
  end
  object cds_bc: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_bcAfterScroll
    Left = 550
    Top = 73
  end
  object ds_fn: TDataSource
    DataSet = cds_fn
    Left = 203
    Top = 129
  end
  object ds_bc: TDataSource
    DataSet = cds_bc
    Left = 578
    Top = 130
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cds_bcAfterScroll
    Left = 338
    Top = 152
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 59
    Top = 42
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 16773345
    end
  end
end
