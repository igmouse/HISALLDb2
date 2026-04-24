object frmConfig: TfrmConfig
  Left = 364
  Top = 248
  Width = 424
  Height = 183
  Caption = 'Config'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 36
    Top = 22
    Width = 36
    Height = 13
    Alignment = taRightJustify
    Caption = #3648#3623#3621#3634' 1 :'
  end
  object Label2: TLabel
    Left = 35
    Top = 51
    Width = 37
    Height = 13
    Alignment = taRightJustify
    Caption = #3648#3623#3621#3634' 2 :'
  end
  object Label3: TLabel
    Left = 35
    Top = 79
    Width = 37
    Height = 13
    Alignment = taRightJustify
    Caption = #3648#3623#3621#3634' 3 :'
  end
  object me_t1: TcxMaskEdit
    Left = 76
    Top = 19
    Properties.EditMask = '!90:00;1;_'
    Properties.MaxLength = 0
    TabOrder = 0
    Text = '  :  '
    Width = 43
  end
  object me_t2: TcxMaskEdit
    Left = 76
    Top = 48
    Properties.EditMask = '!90:00;1;_'
    Properties.MaxLength = 0
    TabOrder = 1
    Text = '  :  '
    Width = 43
  end
  object me_t3: TcxMaskEdit
    Left = 76
    Top = 76
    Properties.EditMask = '!90:00;1;_'
    Properties.MaxLength = 0
    TabOrder = 2
    Text = '  :  '
    Width = 43
  end
  object e_wav1: TcxTextEdit
    Left = 125
    Top = 19
    Properties.ReadOnly = True
    Style.Color = 16768959
    TabOrder = 3
    Width = 236
  end
  object b_wav1: TcxButton
    Left = 362
    Top = 18
    Width = 25
    Height = 23
    Caption = '...'
    TabOrder = 4
    OnClick = b_wav1Click
    LookAndFeel.NativeStyle = False
  end
  object e_wav2: TcxTextEdit
    Left = 125
    Top = 48
    Properties.ReadOnly = True
    Style.Color = 16768959
    TabOrder = 5
    Width = 236
  end
  object b_wav2: TcxButton
    Left = 362
    Top = 47
    Width = 25
    Height = 23
    Caption = '...'
    TabOrder = 6
    OnClick = b_wav2Click
    LookAndFeel.NativeStyle = False
  end
  object e_wav3: TcxTextEdit
    Left = 125
    Top = 76
    Properties.ReadOnly = True
    Style.Color = 16768959
    TabOrder = 7
    Width = 236
  end
  object b_wav3: TcxButton
    Left = 362
    Top = 75
    Width = 25
    Height = 23
    Caption = '...'
    TabOrder = 8
    OnClick = b_wav3Click
    LookAndFeel.NativeStyle = False
  end
  object b_ok: TcxButton
    Left = 135
    Top = 116
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 9
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 245
    Top = 116
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 10
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = True
    Left = 46
    Top = 98
  end
  object opd_main: TOpenDialog
    Filter = 'Wave Format|*.wav'
    Left = 225
    Top = 66
  end
end
