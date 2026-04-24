object MainFrm: TMainFrm
  Left = 221
  Top = 3
  Width = 1000
  Height = 687
  Caption = 'DATA PUMP'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 992
    Height = 61
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 5
      Top = 12
      Width = 40
      Height = 13
      Caption = 'Source :'
    end
    object Label2: TLabel
      Left = 11
      Top = 34
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'DIST. :'
    end
    object Label5: TLabel
      Left = 562
      Top = 11
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'select :'
    end
    object e_source: TcxTextEdit
      Left = 48
      Top = 9
      TabOrder = 0
      Text = 
        'Provider=MSDASQL.1;Password=admin;Persist Security Info=True;Use' +
        'r ID=db2admin;Data Source=HIS25'
      Width = 390
    end
    object e_dist: TcxTextEdit
      Left = 48
      Top = 30
      TabOrder = 1
      Text = 
        'Provider=MSDASQL.1;Password=admin;Persist Security Info=True;Use' +
        'r ID=db2admin;Data Source=HIS'
      Width = 391
    end
    object mm_select: TcxMemo
      Left = 598
      Top = 9
      Lines.Strings = (
        'SELECT A.HNO AS OP_HN, A.FIRSTNAME AS OP_NAME, '
        'A.LASTNAME AS OP_SNAME,'
        '(CASE WHEN A.SEX='#39'M'#39' THEN '#39#3594#3634#3618#39' ELSE '#39#3627#3597#3636#3591#39' END) AS '
        'OP_SEX,'
        'A.TITLENAME AS PB_PFX_DES, A.CURRENTROAD AS '
        'PB_STREET_DES, A.BIRTHDATE AS OP_BIRTH, A.XNO AS '
        'OP_TEL1,'
        '(CASE WHEN (B.DSDESC1='#39#39') OR (B.DSDESC1 IS NULL) THEN '
        #39#3652#3617#3656#3617#3637#3586#3657#3629#3617#3641#3621#39' ELSE B.DSDESC1 END) AS OP_MRY_STS,'
        '(CASE WHEN (C.DSDESC2='#39#39') OR (C.DSDESC2 IS NULL) THEN '
        #39#3617#3617#3586#39' ELSE C.DSDESC2 END) AS PB_RACE_CD,'
        '(CASE WHEN (D.DSDESC2='#39#39') OR (D.DSDESC2 IS NULL) THEN '
        #39#3617#3617#3586#39' ELSE D.DSDESC2 END) AS PB_NATL_CD,'
        '(CASE WHEN (F.DSDESC2='#39#39') OR (F.DSDESC2 IS NULL) THEN '
        #39#3617#3617#3586#39' ELSE F.DSDESC2 END) AS PB_RELI_CD,'
        '(CASE WHEN (E.DSDESC2='#39#39') OR (E.DSDESC2 IS NULL) THEN '
        #39#3617#3617#3586#39' ELSE E.DSDESC2 END) AS PB_OCCP_CD,'
        '(case when A.TAXIDCARD='#39'_____________'#39' then '#39#39' else '
        'A.TAXIDCARD end) AS OP_ID_NO,'
        '(A.ADDRESS1+CASE WHEN (A.ADDRESS2='#39#39') OR '
        '(A.ADDRESS2 IS NULL) THEN '#39#39' ELSE '#39' '#3627#3617#3641#3656' '#39'+A.ADDRESS2 END '
        '+'#39' '#39'+CASE WHEN (A.CURRENTSOI='#39#39') OR (A.CURRENTSOI IS '
        'NULL) THEN '#39#39' ELSE A.CURRENTSOI END) AS OP_ADDR,'
        'A.CURRENTROAD AS PB_STREET_DES, A.TEL AS OP_TEL, '
        'A.BLOODGROUP AS OP_BLD_GRP, A.FATHER AS '
        'OP_FATHER_NAME, A.MOTHER AS OP_MOTHER_NAME,'
        'A.URGENTNAME AS OP_REF_NAME, (A.URGENTADDRESS+'#39' '
        #39'+A.URGENTMOO+'#39' '#39'+A.URGENTROAD+'#39' '
        #39'+A.URGENTTUMBON+'#39' '#39'+A.URGENTAMPHUR+'#39' '#39'+G.DSDESC1) '
        'AS OP_REF_ADDR2,'
        'A.URGENTTEL AS OP_REF_TEL,'
        '(CASE WHEN (H.PB_PROV_CD='#39#39') OR (H.PB_PROV_CD IS '
        'NULL) THEN '#39'.'#39' ELSE H.PB_PROV_CD END) AS PB_PROV_CD,'
        '(CASE WHEN (I.PB_AMPR_CD='#39#39') OR (I.PB_AMPR_CD IS NULL) '
        'THEN '#39'.'#39' ELSE I.PB_AMPR_CD END) AS PB_AMPR_CD,'
        '(CASE WHEN (J.PB_DIST_CD='#39#39') OR (J.PB_DIST_CD IS NULL) '
        'THEN '#39'.'#39' ELSE J.PB_DIST_CD END) AS PB_DIST_CD'
        ''
        'FROM M_PATIENT A'
        'LEFT JOIN M_DATA B ON(B.DSCODE=A.STATUS AND '
        'B.DSTYPE='#39'STATU'#39')'
        'LEFT JOIN M_DATA C ON(C.DSCODE=A.RACE AND '
        'C.DSTYPE='#39'NATION'#39')'
        'LEFT JOIN M_DATA D ON(D.DSCODE=A.NATION AND '
        'D.DSTYPE='#39'NATION'#39')'
        'LEFT JOIN M_DATA F ON(F.DSCODE=A.RELIGION AND '
        'F.DSTYPE='#39'RELIG'#39')'
        'LEFT JOIN M_DATA E ON(E.DSCODE=A.OCCUPATION AND '
        'E.DSTYPE='#39'OCC'#39')'
        'LEFT JOIN M_DATA G ON(G.DSCODE=A.URGENTADDRESS3 '
        'AND G.DSTYPE='#39'CHANG'#39')'
        'LEFT JOIN DB2ADMIN_PBM_PROV H ON'
        '(H.PB_PROV_DES=A.CURRENTCHANG AND '
        'H.PB_CTRY_CD='#39#3607'01'#39')'
        'LEFT JOIN DB2ADMIN_PBM_AMPR I ON'
        '(I.PB_AMPR_DES=A.CURRENTAMPHUR AND '
        'I.PB_PROV_CD=H.PB_PROV_CD AND I.PB_CTRY_CD='#39#3607'01'#39')'
        'LEFT JOIN DB2ADMIN_PBM_DIST J ON'
        '(J.PB_DIST_DES=A.CURRENTTUMBON AND '
        'J.PB_PROV_CD=H.PB_PROV_CD AND '
        'J.PB_AMPR_CD=I.PB_AMPR_CD AND J.PB_CTRY_CD='#39#3607'01'#39')')
      Properties.ScrollBars = ssVertical
      TabOrder = 2
      Height = 44
      Width = 341
    end
    object b_sql: TcxButton
      Left = 942
      Top = 10
      Width = 46
      Height = 41
      Caption = 'SQL'
      TabOrder = 3
      OnClick = b_sqlClick
    end
    object b_source: TcxButton
      Left = 440
      Top = 10
      Width = 20
      Height = 19
      Caption = '...'
      TabOrder = 4
      OnClick = b_sourceClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_destination: TcxButton
      Left = 440
      Top = 33
      Width = 20
      Height = 19
      Caption = '...'
      TabOrder = 5
      OnClick = b_destinationClick
      LookAndFeel.Kind = lfOffice11
    end
    object e_table: TcxTextEdit
      Left = 463
      Top = 32
      TabOrder = 6
      Text = 'opm_pt'
      Width = 124
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 61
    Width = 462
    Height = 597
    Align = alLeft
    Caption = 'Panel2'
    TabOrder = 1
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 460
      Height = 251
      Align = alTop
      Caption = 'Panel3'
      TabOrder = 0
      object Splitter1: TSplitter
        Left = 219
        Top = 1
        Height = 249
      end
      object lb_source: TcxListBox
        Left = 1
        Top = 1
        Width = 218
        Height = 249
        Align = alLeft
        ItemHeight = 13
        TabOrder = 0
      end
      object lb_dist: TcxListBox
        Left = 222
        Top = 1
        Width = 237
        Height = 249
        Align = alClient
        ItemHeight = 13
        TabOrder = 1
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 252
      Width = 460
      Height = 344
      Align = alClient
      Caption = 'Panel4'
      TabOrder = 1
      object Splitter2: TSplitter
        Left = 219
        Top = 1
        Height = 342
      end
      object Panel5: TPanel
        Left = 1
        Top = 1
        Width = 218
        Height = 342
        Align = alLeft
        Caption = 'Panel5'
        TabOrder = 0
        object l_source: TLabel
          Left = 1
          Top = 1
          Width = 216
          Height = 13
          Align = alTop
          Caption = 'XXXXXXX'
        end
        object lb_source_field: TcxListBox
          Left = 1
          Top = 14
          Width = 216
          Height = 327
          Align = alClient
          ItemHeight = 13
          TabOrder = 0
        end
      end
      object Panel6: TPanel
        Left = 222
        Top = 1
        Width = 237
        Height = 342
        Align = alClient
        Caption = 'Panel6'
        TabOrder = 1
        object l_dist: TLabel
          Left = 1
          Top = 1
          Width = 235
          Height = 13
          Align = alTop
          Caption = 'XXXXXXX'
        end
        object lb_dist_field: TcxListBox
          Left = 1
          Top = 14
          Width = 235
          Height = 327
          Align = alClient
          ItemHeight = 13
          TabOrder = 0
        end
      end
    end
  end
  object Panel7: TPanel
    Left = 462
    Top = 61
    Width = 83
    Height = 597
    Align = alLeft
    TabOrder = 2
    object b_up: TcxButton
      Left = 4
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Load'
      TabOrder = 0
      OnClick = b_upClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_select: TcxButton
      Left = 4
      Top = 54
      Width = 75
      Height = 26
      Caption = 'Select'
      TabOrder = 1
      OnClick = b_selectClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_moveto: TcxButton
      Left = 4
      Top = 119
      Width = 75
      Height = 47
      Caption = 'Move To'
      TabOrder = 2
      OnClick = b_movetoClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_delete: TcxButton
      Left = 4
      Top = 170
      Width = 75
      Height = 25
      Caption = 'Delete'
      TabOrder = 3
      OnClick = b_deleteClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_copy: TcxButton
      Left = 3
      Top = 269
      Width = 75
      Height = 25
      Caption = 'Copy'
      TabOrder = 4
      OnClick = b_copyClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_clr: TcxButton
      Left = 3
      Top = 298
      Width = 75
      Height = 25
      Caption = 'Clear'
      TabOrder = 5
      OnClick = b_clrClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_dsmove: TcxButton
      Left = 4
      Top = 197
      Width = 75
      Height = 25
      Caption = 'SD Move'
      TabOrder = 6
      OnClick = b_dsmoveClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_sqlselect: TcxButton
      Left = 2
      Top = 378
      Width = 75
      Height = 25
      Caption = 'SQL Copy'
      TabOrder = 7
      OnClick = b_sqlselectClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_loaddata: TcxButton
      Left = 2
      Top = 519
      Width = 76
      Height = 25
      Caption = 'Load Data ->'
      TabOrder = 8
      OnClick = b_loaddataClick
      LookAndFeel.Kind = lfOffice11
    end
    object b_savedata: TcxButton
      Left = 2
      Top = 546
      Width = 76
      Height = 25
      Caption = 'Save Data ->'
      TabOrder = 9
      OnClick = b_savedataClick
      LookAndFeel.Kind = lfOffice11
    end
    object cxButton1: TcxButton
      Left = 3
      Top = 330
      Width = 75
      Height = 25
      Caption = 'See'
      TabOrder = 10
      OnClick = cxButton1Click
      LookAndFeel.Kind = lfOffice11
    end
    object cxButton2: TcxButton
      Left = 2
      Top = 405
      Width = 75
      Height = 25
      Caption = 'Direct Copy'
      TabOrder = 11
      OnClick = cxButton2Click
      LookAndFeel.Kind = lfOffice11
    end
    object cxButton3: TcxButton
      Left = 3
      Top = 435
      Width = 75
      Height = 25
      Caption = 'TSQL Copy'
      TabOrder = 12
      OnClick = cxButton3Click
      LookAndFeel.Kind = lfOffice11
    end
    object cxButton4: TcxButton
      Left = 4
      Top = 463
      Width = 75
      Height = 25
      Caption = 'TSQL Copy S'
      TabOrder = 13
      OnClick = cxButton4Click
      LookAndFeel.Kind = lfOffice11
    end
  end
  object Panel8: TPanel
    Left = 545
    Top = 61
    Width = 447
    Height = 597
    Align = alClient
    TabOrder = 3
    object Splitter3: TSplitter
      Left = 230
      Top = 1
      Height = 549
    end
    object lb_selection1: TcxListBox
      Left = 1
      Top = 1
      Width = 229
      Height = 549
      Align = alLeft
      ItemHeight = 13
      TabOrder = 0
    end
    object lb_selection2: TcxListBox
      Left = 233
      Top = 1
      Width = 213
      Height = 549
      Align = alClient
      ItemHeight = 13
      TabOrder = 1
    end
    object Panel9: TPanel
      Left = 1
      Top = 550
      Width = 445
      Height = 46
      Align = alBottom
      TabOrder = 2
      DesignSize = (
        445
        46)
      object Label7: TLabel
        Left = 6
        Top = 4
        Width = 28
        Height = 13
        Caption = 'Error :'
      end
      object cxProgressBar1: TcxProgressBar
        Left = 5
        Top = 22
        Anchors = [akLeft, akTop, akRight]
        Properties.PeakValue = 50.000000000000000000
        TabOrder = 0
        Width = 436
      end
    end
  end
  object ado_source: TADOQuery
    Connection = conn_source
    Parameters = <>
    Left = 389
    Top = 93
  end
  object ado_dist: TADOQuery
    Connection = conn_dist
    Parameters = <>
    Left = 387
    Top = 152
  end
  object conn_source: TADOConnection
    ConnectionString = 
      'Provider=MSDASQL.1;Password=admin;Persist Security Info=True;Use' +
      'r ID=db2admin;Data Source=HIS25'
    KeepConnection = False
    LoginPrompt = False
    Provider = 'MSDASQL.1'
    Left = 92
    Top = 82
  end
  object conn_dist: TADOConnection
    ConnectionString = 
      'Provider=MSDASQL.1;Password=admin;Persist Security Info=True;Use' +
      'r ID=db2admin;Data Source=HIS'
    KeepConnection = False
    LoginPrompt = False
    Provider = 'MSDASQL.1'
    Left = 92
    Top = 132
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Database File|*.dat'
    Left = 387
    Top = 209
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Database File|*.dat'
    Left = 276
    Top = 198
  end
  object ds_source: TDataSource
    DataSet = ado_source
    Left = 324
    Top = 95
  end
  object IdThreadComponent1: TIdThreadComponent
    OnAfterRun = IdThreadComponent1AfterRun
    OnBeforeRun = IdThreadComponent1BeforeRun
    OnRun = IdThreadComponent1Run
    OnStopped = IdThreadComponent1Stopped
    Left = 623
    Top = 145
  end
end
