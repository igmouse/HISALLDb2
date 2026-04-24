object FrmAbout: TFrmAbout
  Left = 492
  Top = 205
  BorderStyle = bsDialog
  Caption = 'About'
  ClientHeight = 389
  ClientWidth = 651
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object s: TcxPageControl
    Left = 0
    Top = 0
    Width = 651
    Height = 389
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = cxTabSheet3
    Properties.CustomButtons.Buttons = <>
    LookAndFeel.NativeStyle = False
    ClientRectBottom = 387
    ClientRectLeft = 2
    ClientRectRight = 649
    ClientRectTop = 26
    object cxTabSheet1: TcxTabSheet
      Caption = ' About '
      ImageIndex = 0
      object mm_about: TcxMemo
        Left = 0
        Top = 0
        Align = alTop
        ParentFont = False
        Properties.ReadOnly = True
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 335
        Width = 647
      end
      object b_ok: TcxButton
        Left = 405
        Top = 336
        Width = 79
        Height = 25
        Caption = 'OK'
        ModalResult = 1
        TabOrder = 1
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = ' Configs '
      ImageIndex = 1
      object mm_configs: TcxMemo
        Left = 0
        Top = 0
        Align = alTop
        ParentFont = False
        Properties.ReadOnly = True
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 335
        Width = 647
      end
      object cxButton1: TcxButton
        Left = 405
        Top = 336
        Width = 79
        Height = 25
        Caption = 'OK'
        ModalResult = 1
        TabOrder = 1
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = 'Versions'
      ImageIndex = 2
      DesignSize = (
        647
        361)
      object mm_version: TcxMemo
        Left = 0
        Top = 0
        Align = alTop
        Lines.Strings = (
          'Kluaynanthai Hospital'
          'Version 1.1.5 Built (112)'
          '                '#3611#3619#3633#3610' Log file                '
          'Version 1.1.5 Built (110)'
          '                '#3626#3648#3585#3609#3621#3634#3618#3609#3636#3623#3617#3639#3629
          '                '#3611#3619#3633#3610#3651#3610#3609#3635', '#3651#3610#3618#3636#3609#3618#3629#3617#3648#3623#3594#3619#3632#3648#3610#3637#3618#3609
          'Version 1.1.5 Built (107)'
          #9#3648#3588#3619#3639#3656#3629#3591#3629#3656#3634#3609#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609
          #9'Finger Scan '#3651#3594#3657#3626#3635#3627#3619#3633#3610' Authorization'
          'Version 1.1.5 Built (91)'
          
            #9#3648#3614#3636#3656#3617#3619#3634#3618#3585#3634#3619'  ICD10 '#3607#3637#3656#3648#3611#3655#3609#3650#3619#3588#3648#3619#3639#3656#3629#3619#3633#3591' 26 '#3650#3619#3588' '#3651#3627#3657#3652#3611#3650#3594#3623#3588#3619#3633#3657#3591#3621#3656#3634#3626#3640 +
            #3604
          'Version 1.1.5 Built (65)'
          #9#3648#3614#3636#3656#3617
          #9#9'Auto '#3616#3634#3625#3634#3629#3633#3591#3585#3620#3625
          #9#9#3605#3657#3629#3591#3621#3591' setupTRoman1.4.exe'
          'Version 1.1.5 Built (64)'
          #9#3649#3585#3657#3650#3611#3619#3649#3585#3619#3617#9#9
          #9#9#3605#3633#3657#3591#3627#3633#3623#3586#3657#3629#3619#3634#3618#3591#3634#3609' '#3585#3634#3619#3648#3591#3636#3609', '#3648#3623#3594#3619#3632#3648#3610#3637#3618#3609
          'Version 1.1.5 Built (63)'
          #9#3649#3585#3657#3650#3611#3619#3649#3585#3619#3617#9#9
          #9#9#3619#3634#3618#3591#3634#3609#3612#3641#3657#3611#3656#3623#3618#3651#3609#3607#3637#3656#3592#3635#3627#3609#3656#3634#3618#3649#3621#3657#3623#3618#3633#3591#3652#3617#3656#3652#3604#3657#3621#3591#3619#3627#3633#3626#3650#3619#3588' ICD-10'
          #9#9#3619#3634#3618#3591#3634#3609#3612#3641#3657#3611#3656#3623#3618#3609#3629#3585#3618#3633#3591#3652#3617#3656#3652#3604#3657#3621#3591#3619#3627#3633#3626#3650#3619#3588' ICD-10'
          
            #9#9#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618#3607#3637#3656#3618#3633#3591#3588#3657#3634#3591#3594#3635#3619#3632#3649#3621#3657#3623#3605#3634#3617#3648#3619#3637#3618#3591#3605#3634#3617#3619#3627#3633#3626' AR('#3648#3611#3621#3637#3656#3618#3609' Reports' +
            ' '#3651#3627#3617#3656' check_notpayfinance_opd.rtm)'
          'Version 1.1.5 Built (61)'
          #9#3649#3585#3657#3650#3611#3619#3649#3585#3619#3617
          #9#9#3611#3640#3656#3617#3588#3609#3652#3586#3657#3648#3626#3637#3618#3594#3637#3623#3636#3605#3651#3594#3657#3652#3617#3656#3652#3604#3657
          #9#3649#3585#3657#3650#3611#3619#3649#3585#3619#3617#3649#3621#3632#3619#3634#3618#3591#3634#3609
          #9#9#3618#3629#3604#3626#3619#3640#3611#3649#3610#3656#3591#3605#3634#3617#3585#3634#3619#3594#3635#3619#3632#3648#3591#3636#3609#3619#3634#3618#3623#3633#3609' ('#3585#3621#3657#3623#3618' 2 Req.)'
          'Version 1.1.5 Built (45)'
          #9#3649#3585#3657#3652#3586#3619#3634#3618#3591#3634#3609#3585#3634#3619#3648#3591#3636#3609
          #9#9#3612#3641#3657#3611#3656#3623#3618#3618#3633#3591#3652#3617#3656#3617#3637#3585#3634#3619#3605#3636#3604#3605#3656#3629#3594#3635#3619#3632#3648#3591#3636#3609
          #9#3649#3585#3657#3652#3586#3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657
          #9#9#3649#3585#3657#3648#3591#3639#3657#3629#3609#3652#3586#3610#3619#3636#3625#3633#3607#3618#3585#3648#3621#3636#3585#3651#3627#3657#3617#3629#3591#3652#3617#3656#3648#3627#3655#3609)
        ParentFont = False
        Properties.ScrollBars = ssBoth
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 334
        Width = 647
      end
      object cxButton2: TcxButton
        Left = 565
        Top = 333
        Width = 79
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'OK'
        ModalResult = 1
        TabOrder = 1
      end
    end
  end
end
