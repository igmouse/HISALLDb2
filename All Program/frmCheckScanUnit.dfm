object frmCheckScan: TfrmCheckScan
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Check Scan'
  ClientHeight = 153
  ClientWidth = 429
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label5: TLabel
    Left = 47
    Top = 64
    Width = 68
    Height = 14
    Caption = #3619#3627#3633#3626#3614#3609#3633#3585#3591#3634#3609' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 58
    Top = 30
    Width = 57
    Height = 14
    Alignment = taRightJustify
    Caption = #3605#3633#3657#3591#3649#3605#3656#3623#3633#3609#3607#3637#3656' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 231
    Top = 31
    Width = 43
    Height = 14
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object e_emp_cd: THisButtonEdit
    Left = 119
    Top = 62
    HISProperties.DataSource = dm_master.ds_user
    HISProperties.Lookup = e_emp_des
    HISProperties.FieldsName = 'pb_user;em_name'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626#3648#3586#3657#3634#3619#3632#3610#3610'";"'#3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621'"'
    HISProperties.FieldsEngCaption = '"Login";"Name-Surname"'
    HISProperties.ReturnValue = 'pb_user'
    HISProperties.FieldsHeaderWidth = '150;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'pb_user'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'em_name'
    HISProperties.DefaultSearch = 1
    ParentFont = False
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -12
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 2
    Width = 69
  end
  object e_emp_des: TcxTextEdit
    Left = 194
    Top = 61
    ParentFont = False
    Properties.ReadOnly = True
    Style.Color = 16444124
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -12
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 5
    Width = 185
  end
  object de_start_date: TcxDateEdit
    Left = 119
    Top = 27
    ParentFont = False
    Properties.SaveTime = False
    Properties.ShowTime = False
    Properties.OnChange = de_start_datePropertiesChange
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -12
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 0
    Width = 101
  end
  object de_end_date: TcxDateEdit
    Left = 278
    Top = 27
    ParentFont = False
    Properties.SaveTime = False
    Properties.ShowTime = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -12
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 1
    Width = 101
  end
  object b_cancel: TcxButton
    Left = 241
    Top = 105
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 4
  end
  object b_ok: TcxButton
    Left = 113
    Top = 105
    Width = 75
    Height = 25
    Caption = 'OK'
    TabOrder = 3
    OnClick = b_okClick
  end
end
