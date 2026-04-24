object frmAR: TfrmAR
  Left = 298
  Top = 105
  BorderStyle = bsDialog
  Caption = #3626#3636#3607#3608#3636#3660
  ClientHeight = 255
  ClientWidth = 630
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 630
    Height = 255
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    LookAndFeel.NativeStyle = False
    TabOrder = 0
    ClientRectBottom = 254
    ClientRectLeft = 1
    ClientRectRight = 629
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label96: TLabel
        Left = 37
        Top = 154
        Width = 49
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660#3621#3656#3634#3626#3640#3604' :'
        Transparent = True
      end
      object Label130: TLabel
        Left = 32
        Top = 178
        Width = 54
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660#3614#3636#3648#3624#3625' :'
        Transparent = True
      end
      object Label131: TLabel
        Left = 52
        Top = 64
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660' 1 :'
        Transparent = True
      end
      object Label39: TLabel
        Left = 52
        Top = 87
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660' 2 :'
        Transparent = True
      end
      object Label43: TLabel
        Left = 52
        Top = 110
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660' 3 :'
        Transparent = True
      end
      object Label52: TLabel
        Left = 52
        Top = 132
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660' 4 :'
        Transparent = True
      end
      object Label1: TLabel
        Left = 9
        Top = 27
        Width = 76
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660#3607#3637#3656#3629#3629#3585#3651#3610#3618#3634' :'
        Transparent = True
      end
      object e_ar_cd1: THisButtonEdit
        Tag = 1
        Left = 279
        Top = 60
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
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 0
        Text = 'EDB_AR_CODE'
        Width = 75
      end
      object e_right_cd1: THisButtonEdit
        Tag = 1
        Left = 89
        Top = 60
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_right1
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 1
        Text = 'EDB_RIGHT_CD'
        Width = 48
      end
      object e_option_right_cd: THisButtonEdit
        Tag = 1
        Left = 89
        Top = 175
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_opinion_right
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 2
        Text = 'EDB_OPINION_RIGHT_CD'
        Width = 48
      end
      object e_old_right_cd: THisButtonEdit
        Tag = 1
        Left = 89
        Top = 151
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_old_right
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 3
        Text = 'EDB_NEW_RIGHT_CD'
        Width = 48
      end
      object e_ar1: TcxTextEdit
        Left = 356
        Top = 60
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Text = 'e_ar1'
        Width = 195
      end
      object e_right1: TcxTextEdit
        Left = 137
        Top = 60
        Enabled = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 5
        Text = 'e_right1'
        Width = 140
      end
      object e_opinion_right: TcxTextEdit
        Left = 137
        Top = 175
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 6
        Text = 'e_opinion_right'
        Width = 140
      end
      object e_old_right: TcxTextEdit
        Left = 137
        Top = 151
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 7
        Text = 'e_old_right'
        Width = 140
      end
      object e_right2: TcxTextEdit
        Left = 137
        Top = 83
        Enabled = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 8
        Text = 'e_right2'
        Width = 140
      end
      object e_right_cd2: THisButtonEdit
        Tag = 1
        Left = 89
        Top = 83
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_right2
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 9
        Text = 'EDB_RIGHT_CD'
        Width = 48
      end
      object e_right3: TcxTextEdit
        Left = 137
        Top = 106
        Enabled = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 10
        Text = 'e_right3'
        Width = 140
      end
      object e_right_cd3: THisButtonEdit
        Tag = 1
        Left = 89
        Top = 106
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_right3
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 11
        Text = 'EDB_RIGHT_CD'
        Width = 48
      end
      object e_right_cd4: THisButtonEdit
        Tag = 1
        Left = 89
        Top = 129
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_right4
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 12
        Text = 'EDB_RIGHT_CD'
        Width = 48
      end
      object e_right4: TcxTextEdit
        Left = 137
        Top = 128
        Enabled = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 13
        Text = 'e_right4'
        Width = 140
      end
      object e_ar_cd2: THisButtonEdit
        Tag = 1
        Left = 279
        Top = 83
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ar2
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
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 14
        Text = 'EDB_AR_CODE'
        Width = 75
      end
      object e_ar2: TcxTextEdit
        Left = 356
        Top = 83
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 15
        Text = 'e_ar'
        Width = 195
      end
      object e_ar_cd3: THisButtonEdit
        Tag = 1
        Left = 279
        Top = 106
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ar3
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
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 16
        Text = 'EDB_AR_CODE'
        Width = 75
      end
      object e_ar3: TcxTextEdit
        Left = 356
        Top = 106
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 17
        Text = 'e_ar'
        Width = 195
      end
      object e_ar_cd4: THisButtonEdit
        Tag = 1
        Left = 279
        Top = 128
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ar4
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
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 18
        Text = 'EDB_AR_CODE'
        Width = 75
      end
      object e_ar4: TcxTextEdit
        Left = 356
        Top = 128
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 19
        Text = 'e_ar'
        Width = 195
      end
      object e_ar_old_cd: THisButtonEdit
        Tag = 1
        Left = 279
        Top = 151
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = cxTextEdit5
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
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 20
        Text = 'EDB_AR_CODE'
        Width = 75
      end
      object cxTextEdit5: TcxTextEdit
        Left = 356
        Top = 151
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 21
        Text = 'e_ar'
        Width = 195
      end
      object e_ar_option_right_cd: THisButtonEdit
        Tag = 1
        Left = 279
        Top = 175
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = cxTextEdit6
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
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 22
        Text = 'EDB_AR_CODE'
        Width = 75
      end
      object cxTextEdit6: TcxTextEdit
        Left = 356
        Top = 174
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 23
        Text = 'e_ar'
        Width = 195
      end
      object b_cancel: TcxButton
        Left = 267
        Top = 214
        Width = 75
        Height = 25
        Cancel = True
        Caption = #3611#3636#3604
        ModalResult = 2
        TabOrder = 24
      end
      object hbe_current_ar_cd: THisButtonEdit
        Tag = 1
        Left = 279
        Top = 23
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
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 25
        Text = 'EDB_AR_CODE'
        Width = 75
      end
      object hbe_current_rigth_cd: THisButtonEdit
        Tag = 1
        Left = 89
        Top = 23
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = cxTextEdit2
        HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'fn_pay_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'fn_pay_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'fn_pay_des'
        HISProperties.DefaultSearch = 1
        Enabled = False
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 26
        Text = 'EDB_RIGHT_CD'
        Width = 48
      end
      object cxTextEdit1: TcxTextEdit
        Left = 356
        Top = 23
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 27
        Text = 'e_ar1'
        Width = 195
      end
      object cxTextEdit2: TcxTextEdit
        Left = 137
        Top = 23
        Enabled = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 28
        Text = 'e_right1'
        Width = 140
      end
      object b_ar0: TcxButton
        Left = 555
        Top = 23
        Width = 42
        Height = 21
        Caption = 'AR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 29
        OnClick = b_ar0Click
        LookAndFeel.Kind = lfOffice11
      end
      object b_ar1: TcxButton
        Left = 555
        Top = 60
        Width = 42
        Height = 21
        Caption = 'AR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 30
        OnClick = b_ar1Click
        LookAndFeel.Kind = lfOffice11
      end
      object b_ar2: TcxButton
        Left = 555
        Top = 84
        Width = 42
        Height = 21
        Caption = 'AR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 31
        OnClick = b_ar2Click
        LookAndFeel.Kind = lfOffice11
      end
      object b_ar3: TcxButton
        Left = 555
        Top = 107
        Width = 42
        Height = 21
        Caption = 'AR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 32
        OnClick = b_ar3Click
        LookAndFeel.Kind = lfOffice11
      end
      object b_ar4: TcxButton
        Left = 555
        Top = 129
        Width = 42
        Height = 21
        Caption = 'AR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 33
        OnClick = b_ar4Click
        LookAndFeel.Kind = lfOffice11
      end
      object b_ar5: TcxButton
        Left = 555
        Top = 152
        Width = 42
        Height = 21
        Caption = 'AR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 34
        OnClick = b_ar5Click
        LookAndFeel.Kind = lfOffice11
      end
      object b_ar6: TcxButton
        Left = 555
        Top = 175
        Width = 42
        Height = 21
        Caption = 'AR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 35
        OnClick = b_ar6Click
        LookAndFeel.Kind = lfOffice11
      end
    end
  end
  object cds_show: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 232
    Top = 96
  end
  object ds_show: TDataSource
    DataSet = cds_show
    Left = 249
    Top = 110
  end
end
