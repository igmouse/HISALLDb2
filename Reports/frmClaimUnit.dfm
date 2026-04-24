object frmCliam: TfrmCliam
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Cliam'
  ClientHeight = 273
  ClientWidth = 373
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 373
    Height = 273
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 272
    ClientRectLeft = 1
    ClientRectRight = 372
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 373
      ExplicitHeight = 273
      object Label16: TLabel
        Left = 71
        Top = 142
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = #3605#3635#3610#3621' :'
        Transparent = True
      end
      object Label17: TLabel
        Left = 67
        Top = 122
        Width = 37
        Height = 13
        Alignment = taRightJustify
        Caption = #3629#3635#3648#3616#3629' :'
        Transparent = True
      end
      object Label18: TLabel
        Left = 67
        Top = 99
        Width = 37
        Height = 13
        Alignment = taRightJustify
        Caption = #3592#3633#3591#3627#3623#3633#3604' :'
        Transparent = True
      end
      object Label19: TLabel
        Left = 62
        Top = 76
        Width = 43
        Height = 13
        Alignment = taRightJustify
        Caption = #3611#3619#3632#3648#3607#3624' :'
        Transparent = True
      end
      object Label131: TLabel
        Left = 50
        Top = 167
        Width = 54
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660#3605#3636#3604#3605#3633#3623' :'
        Transparent = True
      end
      object Label53: TLabel
        Left = 35
        Top = 191
        Width = 69
        Height = 13
        Alignment = taRightJustify
        BiDiMode = bdLeftToRight
        Caption = #3610#3619#3636#3625#3633#3607#3648#3585#3655#3610#3648#3591#3636#3609' :'
        ParentBiDiMode = False
        Transparent = True
      end
      object Label31: TLabel
        Left = 45
        Top = 54
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
      end
      object e_ctry_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 73
        HISProperties.DataSource = dm_master.ds_ctry
        HISProperties.Lookup = e_ctry
        HISProperties.FieldsName = 'pb_ctry_cd;pb_ctry_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'pb_ctry_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'pb_ctry_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'pb_ctry_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 3
        OnExit = e_ctry_cdExit
        Width = 50
      end
      object e_ampr_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 119
        HISProperties.DataSource = dm_master.ds_ampr
        HISProperties.Lookup = e_ampr
        HISProperties.FieldsName = 'pb_ampr_cd;pb_ampr_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'pb_ampr_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'pb_ampr_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'pb_ampr_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 5
        OnExit = e_ampr_cdExit
        Width = 50
      end
      object e_dist_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 141
        HISProperties.DataSource = dm_master.ds_dist
        HISProperties.Lookup = e_dist
        HISProperties.FieldsName = 'pb_dist_cd;pb_dist_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'pb_dist_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'pb_dist_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'pb_dist_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 6
        Width = 50
      end
      object e_prov_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 96
        HISProperties.DataSource = dm_master.ds_prov
        HISProperties.Lookup = e_prov
        HISProperties.FieldsName = 'pb_prov_cd;pb_prov_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'pb_prov_cd'
        HISProperties.FieldsHeaderWidth = '80;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKey = 'pb_prov_cd'
        HISProperties.NextEnter = True
        HISProperties.LookupField = 'pb_prov_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 4
        OnExit = e_prov_cdExit
        Width = 50
      end
      object e_ctry: TcxTextEdit
        Left = 157
        Top = 73
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 9
        Width = 182
      end
      object e_prov: TcxTextEdit
        Left = 157
        Top = 96
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 10
        Width = 182
      end
      object e_ampr: TcxTextEdit
        Left = 157
        Top = 118
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 11
        Width = 182
      end
      object e_dist: TcxTextEdit
        Left = 157
        Top = 141
        Enabled = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 12
        Width = 182
      end
      object e_right_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 164
        HISProperties.DataSource = dm_master.ds_pay
        HISProperties.Lookup = e_right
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
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 7
        Width = 50
      end
      object e_right: TcxTextEdit
        Left = 157
        Top = 164
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 13
        Width = 182
      end
      object e_ar_cd: THisButtonEdit
        Tag = 1
        Left = 106
        Top = 188
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ar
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
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 15263999
        TabOrder = 8
        Width = 75
      end
      object e_ar: TcxTextEdit
        Left = 182
        Top = 188
        Enabled = False
        ParentShowHint = False
        ShowHint = True
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 14
        Width = 157
      end
      object de_start: TcxDateEdit
        Left = 85
        Top = 20
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = de_startPropertiesChange
        TabOrder = 0
        Width = 103
      end
      object cxLabel1: TcxLabel
        Left = 29
        Top = 21
        Caption = #3605#3633#3657#3591#3649#3605#3656#3623#3633#3609#3607#3637#3656' :'
        Transparent = True
      end
      object de_end: TcxDateEdit
        Left = 235
        Top = 20
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 1
        Width = 103
      end
      object cxLabel2: TcxLabel
        Left = 192
        Top = 21
        Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
        Transparent = True
      end
      object b_ok: TcxButton
        Left = 96
        Top = 228
        Width = 75
        Height = 25
        Caption = #3605#3585#3621#3591
        ModalResult = 1
        TabOrder = 17
      end
      object b_calcel: TcxButton
        Left = 219
        Top = 228
        Width = 75
        Height = 25
        Cancel = True
        Caption = #3618#3585#3648#3621#3636#3585
        ModalResult = 2
        TabOrder = 18
      end
      object e_hospital_cd: THisButtonEdit
        Left = 106
        Top = 51
        HISProperties.DataSource = dm_master.ds_cmp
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
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.CharCase = ecUpperCase
        Properties.ClickKey = 40
        StyleFocused.Color = 15263999
        TabOrder = 2
        Width = 50
      end
      object e_hospital: TcxTextEdit
        Left = 157
        Top = 51
        Enabled = False
        Style.TextColor = clWindowText
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 19
        Width = 182
      end
    end
  end
end
