object DoctorFeeFrm: TDoctorFeeFrm
  Left = 379
  Top = 157
  Caption = #3588#3656#3634#3605#3629#3610#3649#3607#3609#3649#3614#3607#3618#3660
  ClientHeight = 219
  ClientWidth = 381
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 39
    Top = 18
    Width = 46
    Height = 13
    Alignment = taRightJustify
    Caption = #3594#3639#3656#3629#3612#3641#3657#3611#3656#3623#3618' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label7: TLabel
    Left = 49
    Top = 67
    Width = 36
    Height = 13
    Alignment = taRightJustify
    Caption = #3649#3614#3607#3618#3660' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label8: TLabel
    Left = 18
    Top = 91
    Width = 67
    Height = 13
    Alignment = taRightJustify
    Caption = #3619#3627#3633#3626#3588#3656#3634#3649#3614#3607#3618#3660' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 20
    Top = 116
    Width = 65
    Height = 13
    Alignment = taRightJustify
    Caption = #3611#3619#3632#3648#3616#3607#3648#3623#3621#3634' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 20
    Top = 44
    Width = 65
    Height = 13
    Alignment = taRightJustify
    Caption = #3585#3634#3619#3594#3635#3619#3632#3648#3591#3636#3609' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label9: TLabel
    Left = 28
    Top = 140
    Width = 57
    Height = 13
    Alignment = taRightJustify
    Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 177
    Top = 139
    Width = 19
    Height = 13
    Caption = #3610#3634#3607
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object e_hn: TcxTextEdit
    Left = 88
    Top = 16
    Enabled = False
    ParentFont = False
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clRed
    TabOrder = 6
    Width = 171
  end
  object be_doctorfee_code_des: TcxTextEdit
    Left = 162
    Top = 88
    Enabled = False
    ParentFont = False
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 8
    Text = 'be_doctorfee_code_des'
    Width = 201
  end
  object e_doctorfee_des: TcxTextEdit
    Left = 162
    Top = 64
    Enabled = False
    ParentFont = False
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 9
    Text = 'e_doctorfee_des'
    Width = 201
  end
  object e_pay: TcxTextEdit
    Left = 88
    Top = 40
    Enabled = False
    ParentFont = False
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 7
    Width = 171
  end
  object be_doctor_cd: TcxButtonEdit
    Left = 88
    Top = 64
    Properties.Buttons = <
      item
        Default = True
        Kind = bkEllipsis
      end>
    Properties.OnChange = be_doctor_cdPropertiesChange
    TabOrder = 0
    Text = 'be_doctor_cd'
    OnKeyDown = be_doctor_cdKeyDown
    Width = 74
  end
  object be_doctorfee_code_cd: TcxButtonEdit
    Left = 88
    Top = 88
    Properties.Buttons = <
      item
        Default = True
        Kind = bkEllipsis
      end>
    TabOrder = 1
    Text = 'cxButtonEdit1'
    OnKeyDown = be_doctor_cdKeyDown
    Width = 74
  end
  object cxDBLookupComboBox1: TcxDBLookupComboBox
    Left = 88
    Top = 112
    Properties.ListColumns = <>
    TabOrder = 2
    OnKeyDown = be_doctor_cdKeyDown
    Width = 154
  end
  object b_ok: TcxButton
    Left = 88
    Top = 178
    Width = 75
    Height = 25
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
    TabOrder = 4
  end
  object b_cancel: TcxButton
    Left = 217
    Top = 178
    Width = 75
    Height = 25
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
    TabOrder = 5
  end
  object e_amount: TcxCurrencyEdit
    Left = 88
    Top = 136
    Properties.DisplayFormat = '0.00'
    TabOrder = 3
    OnKeyDown = be_doctor_cdKeyDown
    Width = 85
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 281
    Top = 19
  end
end
