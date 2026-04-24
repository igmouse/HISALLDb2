object frmCheckScan: TfrmCheckScan
  Left = 0
  Top = 0
  Caption = 'frmCheckScan'
  ClientHeight = 211
  ClientWidth = 546
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label5: TLabel
    Left = 101
    Top = 42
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
  object e_emp_cd: THisButtonEdit
    Left = 173
    Top = 40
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
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    TabOrder = 0
    Width = 69
  end
  object e_emp_des: TcxTextEdit
    Left = 248
    Top = 40
    Properties.ReadOnly = True
    Style.Color = 16444124
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 1
    Width = 185
  end
end
