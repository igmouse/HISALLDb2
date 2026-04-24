object frmLoadCreator: TfrmLoadCreator
  Left = 247
  Top = 131
  Width = 515
  Height = 200
  Caption = 'Creator'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 18
    Top = 56
    Width = 15
    Height = 13
    Caption = '-----'
  end
  object Label2: TLabel
    Left = 393
    Top = 57
    Width = 15
    Height = 13
    Caption = '-----'
  end
  object Label3: TLabel
    Left = 207
    Top = 57
    Width = 15
    Height = 13
    Caption = '-----'
  end
  object b_view: TButton
    Left = 42
    Top = 51
    Width = 75
    Height = 25
    Caption = 'View'
    TabOrder = 0
    OnClick = b_viewClick
  end
  object b_save: TButton
    Left = 416
    Top = 82
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 1
    OnClick = b_saveClick
  end
  object Button1: TButton
    Left = 417
    Top = 52
    Width = 75
    Height = 25
    Caption = 'Procedure'
    TabOrder = 2
    OnClick = Button1Click
  end
  object e_source: TEdit
    Left = 18
    Top = 18
    Width = 393
    Height = 21
    TabOrder = 3
    Text = 
      'Provider=MSDASQL.1;Password=admin;Persist Security Info=True;Use' +
      'r ID=db2admin;Data Source=HIS'
  end
  object Button2: TButton
    Left = 417
    Top = 15
    Width = 75
    Height = 25
    Caption = 'Connect'
    TabOrder = 4
    OnClick = Button2Click
  end
  object b_function: TButton
    Left = 231
    Top = 52
    Width = 75
    Height = 25
    Caption = 'Function'
    TabOrder = 5
    OnClick = b_functionClick
  end
  object conn_source: TADOConnection
    ConnectionString = 
      'Provider=MSDASQL.1;Password=admin;Persist Security Info=True;Use' +
      'r ID=db2admin;Data Source=HIS'
    KeepConnection = False
    LoginPrompt = False
    Provider = 'MSDASQL.1'
    Left = 34
    Top = 107
  end
  object ADOQuery1: TADOQuery
    Connection = conn_source
    Parameters = <>
    Left = 139
    Top = 102
  end
  object SaveDialog1: TSaveDialog
    Filter = 'SQL|*.sql'
    Left = 290
    Top = 90
  end
end
