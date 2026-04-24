object FrmUserLogin: TFrmUserLogin
  Left = 402
  Top = 166
  BorderStyle = bsNone
  Caption = 'FrmUserLogin'
  ClientHeight = 564
  ClientWidth = 836
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 836
    Height = 564
    Align = alClient
    TabOrder = 0
    DesignSize = (
      836
      564)
    object img_main: TImage
      Left = 1
      Top = 1
      Width = 834
      Height = 562
      Align = alClient
      Stretch = True
      ExplicitLeft = 0
    end
    object l_hospital: TLabel
      Left = 277
      Top = 282
      Width = 141
      Height = 39
      Alignment = taRightJustify
      Anchors = [akRight, akBottom]
      Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621'/'#3588#3621#3637#3609#3636#3585
      Font.Charset = THAI_CHARSET
      Font.Color = clWhite
      Font.Height = -28
      Font.Name = 'AngsanaUPC'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      ExplicitLeft = 233
      ExplicitTop = 270
    end
    object l_user: TLabel
      Left = 277
      Top = 327
      Width = 141
      Height = 39
      Alignment = taRightJustify
      Anchors = [akRight, akBottom]
      Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621'/'#3588#3621#3637#3609#3636#3585
      Font.Charset = THAI_CHARSET
      Font.Color = clWhite
      Font.Height = -28
      Font.Name = 'AngsanaUPC'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      ExplicitLeft = 233
      ExplicitTop = 315
    end
    object l_password: TLabel
      Left = 286
      Top = 372
      Width = 141
      Height = 39
      Alignment = taRightJustify
      Anchors = [akRight, akBottom]
      Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621'/'#3588#3621#3637#3609#3636#3585
      Font.Charset = THAI_CHARSET
      Font.Color = clWhite
      Font.Height = -28
      Font.Name = 'AngsanaUPC'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      ExplicitLeft = 242
      ExplicitTop = 360
    end
    object l_caption: TLabel
      Left = 17
      Top = 17
      Width = 127
      Height = 68
      Caption = 'l_caption'
      Font.Charset = THAI_CHARSET
      Font.Color = clWhite
      Font.Height = -49
      Font.Name = 'AngsanaUPC'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object Label1: TLabel
      Left = 179
      Top = 320
      Width = 57
      Height = 65
      Anchors = [akRight, akBottom]
      Caption = #3627#3619#3639#3629
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -48
      Font.Name = 'Angsana New'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Shape1: TShape
      Left = 86
      Top = 321
      Width = 60
      Height = 60
      Anchors = [akRight, akBottom]
      Visible = False
    end
    object e_user: TcxTextEdit
      Left = 433
      Top = 328
      Anchors = [akRight, akBottom]
      ParentFont = False
      Style.Color = clWindow
      Style.Font.Charset = THAI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -21
      Style.Font.Name = 'AngsanaUPC'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleFocused.Color = 8421631
      StyleHot.Color = clYellow
      TabOrder = 1
      OnKeyDown = cb_companyKeyDown
      Width = 282
    end
    object e_password: TcxTextEdit
      Left = 434
      Top = 369
      Anchors = [akRight, akBottom]
      ParentFont = False
      Properties.EchoMode = eemPassword
      Properties.MaxLength = 20
      Properties.OEMConvert = True
      Properties.PasswordChar = '*'
      Style.Color = clWindow
      Style.Font.Charset = THAI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -21
      Style.Font.Name = 'AngsanaUPC'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleFocused.Color = 8421631
      StyleHot.Color = clYellow
      TabOrder = 2
      OnKeyDown = e_passwordKeyDown
      Width = 282
    end
    object cb_company: TcxComboBox
      Left = 433
      Top = 284
      Anchors = [akRight, akBottom]
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Style.Color = 4128574
      Style.Font.Charset = THAI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -21
      Style.Font.Name = 'AngsanaUPC'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleHot.Color = clYellow
      TabOrder = 0
      OnKeyDown = cb_companyKeyDown
      Width = 282
    end
    object b_ok: TcxButton
      Left = 433
      Top = 416
      Width = 140
      Height = 36
      Anchors = [akRight, akBottom]
      Caption = #3605#3585#3621#3591
      LookAndFeel.Kind = lfOffice11
      OptionsImage.Glyph.Data = {
        C2040000424DC204000000000000420000002800000018000000180000000100
        10000300000080040000202E0000202E00000000000000000000007C0000E003
        00001F000000FF7FFF7FFF7FFF7FFF7FDD7B5873156F146B156F5873BE77FF7F
        FF7F186371462E3A2F3E95567D77FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F3673
        8C628766C56EE56AA26A40666672D2662D2AC005200240062006C00564119452
        FF7FFF7FFF7FFF7FFF7FFF7FB1668A627777F87FF57FF57FF57FF57F825A4009
        C616241FA312020F451F492BE7266001EE35FF7FFF7FFF7FFF7FD36A6262CD7F
        CC7F877F847FE47FE47F8C7708160C2B882B47227456861E0113082B6C3F4B37
        60019452FF7FFF7FBD774462607B817F607FA07F206B6131E24DE025EC2A4D3F
        E51DF966FF7FF75E82122623EA3271470B3364119D77FF7FD366806E807F807F
        627FE27F416B231064180516504750463C73FF7F565BFF7FB24AA41A4A332E3F
        914BE20DB44EDF7B4762C072607F827F827FE17FC25EE52C0221A92A2F3F1453
        FF7F765B8416BA6BDF7F7146A6224C3B914B451A4D3679732062207B807F827F
        C27FA177A31CE630632D892A4F43092F0E3F0E3FE826EF3EFF7FDF7F724A6926
        4F43851E2B32B0664062407BA17F827FA27FC27B0121040CC318871E6F430C37
        E92E2D3B324B0E3F565FFF7FFF7FD5560D3B44168F3EAF6620660077817F827F
        827FE27F416701252029441A4E370D372E43314B3453545B114B7967FF7FBA6B
        0B33E109375F59734062A06E407BC27F827F827FC27FE27FE17F60364A127047
        30473453575F5863565B124B7B6BDE7BA51E261EDE7BFF7F6B62806EC072407B
        C27FA27F827FA27FC37FC17702168D1E945B77635B6F5C737A6B775F5457EE3A
        C30D7967FF7FFF7F7C738566C072C0722077617BA27F817F827FE27F40630216
        AC1E544B98637A6B776353538622E105F452FF7FFF7FFF7FFF7F8F62E059E076
        A06EC06EE072007720770077407F2077C025030E6616651A641A221249267A6B
        FF7FFF7FFF7FFF7FFF7FAB662062646266626166206620662062205E44624866
        807660628E4E3553355B7A6BFF7FFF7FFF7FFF7FFF7FFF7FFF7F8B66606A8566
        7B6F5773126FF26EF26EF36E9D77F566806E806E387BFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FAD6660664262BC77FF7FFF7FFF7FFF7FFF7FFF7FAD6A
        C06E62665973FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FAF66806A4066
        7A73FF7FFF7FFF7FFF7FFF7F9C7764624077475EBE7BFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FF56AC06EA06A8F62FF7FFF7FFF7FFF7FFF7FD266E16E
        016F8E62FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F9E77A666817B
        E059186FFF7FFF7FFF7F3A6F6762C47F2062386FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FFF7FD266E56A4477025AAE66F46AAF66455ECA7B4573
        4A5EFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FBE7B6D5E
        066F6277A06A61666066627B44734A5E9C77FF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FFF7FFF7FDE7B6E6284620073A06E6062405E495E7B77
        FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7F7A73156FF26AF36A596FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7F}
      TabOrder = 3
      Font.Charset = THAI_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'AngsanaUPC'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = b_okClick
    end
    object b_cancel: TcxButton
      Left = 575
      Top = 416
      Width = 139
      Height = 36
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = #3618#3585#3648#3621#3636#3585
      LookAndFeel.Kind = lfOffice11
      ModalResult = 2
      OptionsImage.Glyph.Data = {
        C2040000424DC204000000000000420000002800000018000000180000000100
        10000300000080040000202E0000202E00000000000000000000007C0000E003
        00001F000000FF7FFF7FFF7FFF7FFF7F7977D16ACE6AED6ACE6AD2665973FF7F
        DF77945E8C494A454A45104A5A63FF7FFF7FFF7FFF7FFF7FFF7FFF7FDF7BD066
        6A5EEB6A49776A772873A16AA0664B5AC748005000600068216800540034314A
        FF77FF7FFF7FFF7FFF7FDF7B6C62CC6AD87BF67FF47FF37FF37FF77F68660044
        426C637C007C007C427CA57CC67800448C3DFF7BFF7FFF7FFF7FAF668166ED7F
        A77F627F617F6177C27B6777644C0B6DEF7D2969636C007C6270296910768C71
        00409452FF7FFF7F7C738162A07F607F607FC17F0067C21CA535A048E968CF7D
        B56AFF6F5A63635C946AFF6F395F527AE770633CBD73FF7FB066A06E807F817F
        627FE27F426B840CA51C014C527EEE7D2A75BD7FFF7F5A63FF7BFF7F3172AD7D
        317E0048D65EDE7B255EE076807F827F827FE27F63522625E22C435C537E107E
        077DEF6DFF7BFF7FFF7FF76A2975EF7D527E2150315A58734062207B817F827F
        C27FA177821447294339435CF07DEF7D4A7DAD69DE77FF7FFF7B525A6A75107E
        107E4254525AAF662062407BA17F827FA27FE27B4129040083180254CE7DAD7D
        6B717B73FF7FDE7BFF7FBD6BEF61AD7DEE7D00509462D06A20620073817F827F
        827FC27F8173812DA23580540B75AD7D736AFF77DE7BB56A5A73FF7B1863EF79
        4A79004C7B777B734162806E2077C17F827F627FA27FE27FE27F606A0450F079
        B476D6723873397BF776D672F676527E0058CE59FF7FFF7FAE66806AE0722077
        A27FA27F827F827FA27FE27F60590550F07D187FDE7FFF7FDE7F187F317E0058
        C650DE7BFF7FFF7F9E776866C06EC0720077617B817FA27F827FC17FC07F805D
        23544D691076527610764A6D0054E7547B73FF7FFF7FFF7FFF7F8F62C055C06E
        A06EA06EE072E0760077E07200778077E05D804C005400580054C6543166FF7F
        FF7FFF7FFF7FFF7FFF7F8B664066445E8866826A20622062205E40626766295A
        E16AE16EF46A5B777B77FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F8B66606A8566
        7C737B73156F146F146F3773BE7BF56A606EA16A576FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FAD6660666262BC77FF7FFF7FFF7FFF7FFF7FFF7FAD66
        C06E82667A73FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FD066A06A4062
        5973FF7FFF7FFF7FFF7FFF7F9D7764622077465EBE7BFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FF56AC06EA06A6E62FF7FFF7FFF7FFF7FFF7FB262E26E
        016F6D5EFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F9E77A666817F
        E159176FFF7FFF7FFF7F396F8762C67F4062386FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FFF7FD266E46A4577E2598E66F46AAF66455EEB7F4473
        495EFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FBE7B6D5E
        066F6277A06A61668066627B4573495E7B77FF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7FFF7FFF7FFF7FFF7FDE7B6E6283620073A06E6062205E495E7B77
        FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7F7A73F56ED26AF36A596FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7FFF7FFF7F}
      TabOrder = 4
      Font.Charset = THAI_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'AngsanaUPC'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cxLabel1: TcxLabel
      Left = 67
      Top = 380
      Anchors = [akRight, akBottom]
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Angsana New'
      Style.Font.Style = []
      Style.TextColor = clRed
      Style.IsFontAssigned = True
      Transparent = True
    end
  end
  object pbm_cmp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 131
    Top = 93
  end
  object dpbm_cmp: TDataSource
    DataSet = pbm_cmp
    Left = 185
    Top = 106
  end
  object cds_pro: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = dm_master.socket_conn
    Left = 249
    Top = 68
  end
  object mt_machine: TMiTeC_Machine
    Left = 252
    Top = 141
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = Timer1Timer
    Left = 184
    Top = 240
  end
  object cds: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 131
    Top = 173
  end
  object Network: TMiTeC_Network
    Left = 320
    Top = 187
  end
end
