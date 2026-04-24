object fraRiskFilter: TfraRiskFilter
  Left = 0
  Top = 0
  Width = 548
  Height = 508
  Align = alClient
  TabOrder = 0
  ExplicitWidth = 451
  ExplicitHeight = 304
  object sbMain: THISScrollBox
    Left = 0
    Top = 0
    Width = 548
    Height = 508
    HorzScrollBar.Increment = 48
    VertScrollBar.Position = 120
    VertScrollBar.Smooth = True
    Align = alClient
    DockSite = True
    DoubleBuffered = True
    Ctl3D = True
    ParentCtl3D = False
    ParentDoubleBuffered = False
    TabOrder = 0
    TabStop = True
    ExplicitWidth = 451
    ExplicitHeight = 304
    object AdvToolPanel2: TPanel
      Left = 3
      Top = 9
      Width = 527
      Height = 120
      Caption = #3614#3637#3656#3609#3657#3629#3591'('#3626#3634#3618#3605#3619#3591') '#3586#3629#3591#3607#3656#3634#3609#3617#3637#3611#3619#3632#3623#3633#3605#3636#3585#3634#3619#3648#3592#3655#3610#3611#3656#3623#3618#3604#3657#3623#3618#3650#3619#3588
      TabOrder = 0
      object Label5: TLabel
        Left = 322
        Top = 85
        Width = 17
        Height = 13
        Caption = #3619#3632#3610#3640
      end
      object AdvSmoothLabel1: TLabel
        Left = 384
        Top = 1160
        Width = 3
        Height = 13
      end
      object ckDiabetes2: TcxCheckBox
        Left = 27
        Top = 35
        Caption = #3648#3610#3634#3627#3623#3634#3609
        TabOrder = 0
        Width = 105
      end
      object ckHypertension2: TcxCheckBox
        Left = 138
        Top = 35
        Caption = #3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605#3626#3641#3591
        TabOrder = 1
        Width = 105
      end
      object ckGout2: TcxCheckBox
        Left = 274
        Top = 35
        Caption = #3650#3619#3588#3648#3585#3634#3607#3660
        TabOrder = 2
        Width = 105
      end
      object ckChronicRenal2: TcxCheckBox
        Left = 27
        Top = 58
        Caption = #3652#3605#3623#3634#3618#3648#3619#3639#3657#3629#3619#3633#3591
        TabOrder = 3
        Width = 105
      end
      object ckMyocardialInfarction2: TcxCheckBox
        Left = 138
        Top = 58
        Caption = #3585#3621#3657#3634#3617#3648#3609#3639#3657#3629#3627#3633#3623#3651#3592#3605#3634#3618
        TabOrder = 4
        Width = 105
      end
      object ckCerebral2: TcxCheckBox
        Left = 274
        Top = 58
        Caption = #3648#3626#3657#3609#3648#3621#3639#3629#3604#3626#3617#3629#3591
        TabOrder = 5
        Width = 105
      end
      object ckEmphysema2: TcxCheckBox
        Left = 27
        Top = 81
        Caption = #3606#3640#3591#3621#3617#3650#3611#3656#3591#3614#3629#3591
        TabOrder = 6
        Width = 105
      end
      object ckUnknown2: TcxCheckBox
        Left = 138
        Top = 81
        Caption = #3652#3617#3656#3607#3619#3634#3610
        TabOrder = 7
        Width = 105
      end
      object ckOther2: TcxCheckBox
        Left = 274
        Top = 81
        Caption = #3629#3639#3656#3609#3654' '
        TabOrder = 8
        Width = 42
      end
      object AdvGlassButton2: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 9
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object eOther2: TcxTextEdit
        Left = 345
        Top = 81
        TabOrder = 10
        Width = 162
      end
    end
    object AdvToolPanel3: TPanel
      Left = 3
      Top = 135
      Width = 527
      Height = 461
      Caption = #3614#3637#3656#3609#3657#3629#3591'('#3626#3634#3618#3605#3619#3591') '#3586#3629#3591#3607#3656#3634#3609#3617#3637#3611#3619#3632#3623#3633#3605#3636#3585#3634#3619#3648#3592#3655#3610#3611#3656#3623#3618#3604#3657#3623#3618#3650#3619#3588
      TabOrder = 1
      object Label7: TLabel
        Left = 128
        Top = 37
        Width = 57
        Height = 13
        Caption = #3650#3619#3588#3648#3610#3634#3627#3623#3634#3609
      end
      object Label8: TLabel
        Left = 92
        Top = 56
        Width = 93
        Height = 13
        Caption = #3650#3619#3588#3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605#3626#3641#3591
      end
      object Label9: TLabel
        Left = 154
        Top = 75
        Width = 31
        Height = 13
        Caption = #3650#3619#3588#3605#3633#3610
      end
      object Label10: TLabel
        Left = 135
        Top = 94
        Width = 50
        Height = 13
        Caption = #3650#3619#3588#3629#3633#3617#3614#3634#3605
      end
      object Label11: TLabel
        Left = 145
        Top = 113
        Width = 40
        Height = 13
        Caption = #3650#3619#3588#3627#3633#3623#3651#3592
      end
      object Label12: TLabel
        Left = 86
        Top = 132
        Width = 99
        Height = 13
        Caption = #3652#3586#3617#3633#3609#3651#3609#3648#3621#3639#3629#3604#3612#3636#3604#3611#3585#3605#3636
      end
      object Label13: TLabel
        Left = 43
        Top = 151
        Width = 142
        Height = 13
        Caption = #3649#3612#3621#3607#3637#3656#3648#3607#3657#3634'/'#3605#3633#3604#3586#3634'('#3592#3634#3585#3648#3610#3634#3627#3623#3634#3609')'
      end
      object Label14: TLabel
        Left = 37
        Top = 170
        Width = 148
        Height = 13
        Caption = #3588#3621#3629#3604#3610#3640#3605#3619#3609#3657#3635#3627#3609#3633#3585#3648#3585#3636#3609' 4 '#3585#3636#3650#3621#3585#3619#3633#3617
      end
      object Label15: TLabel
        Left = 101
        Top = 189
        Width = 84
        Height = 13
        Caption = #3604#3639#3656#3617#3609#3657#3635#3610#3656#3629#3618#3649#3621#3632#3617#3634#3585
      end
      object Label16: TLabel
        Left = 55
        Top = 208
        Width = 130
        Height = 13
        Caption = #3611#3633#3626#3626#3634#3623#3632#3585#3621#3634#3591#3588#3639#3609' 3 '#3588#3619#3633#3657#3591#3586#3638#3657#3609#3652#3611
      end
      object Label17: TLabel
        Left = 118
        Top = 227
        Width = 67
        Height = 13
        Caption = #3585#3636#3609#3592#3640#3649#3605#3656#3612#3629#3617#3621#3591
      end
      object Label18: TLabel
        Left = 89
        Top = 246
        Width = 96
        Height = 13
        Caption = #3609#3657#3635#3627#3609#3633#3585#3621#3604'/'#3629#3656#3629#3609#3648#3614#3621#3637#3618
      end
      object Label19: TLabel
        Left = 33
        Top = 265
        Width = 152
        Height = 13
        Caption = #3648#3611#3655#3609#3649#3612#3621#3619#3636#3617#3613#3637#3611#3634#3585#3610#3656#3629#3618#3649#3621#3632#3627#3634#3618#3618#3634#3585
      end
      object Label20: TLabel
        Left = 40
        Top = 284
        Width = 145
        Height = 13
        Caption = #3588#3633#3609#3605#3634#3617#3612#3636#3623#3627#3609#3633#3591#3649#3621#3632#3629#3623#3633#3618#3623#3632#3626#3639#3610#3614#3633#3609#3608#3640#3660
      end
      object Label21: TLabel
        Left = 52
        Top = 303
        Width = 133
        Height = 13
        Caption = #3605#3634#3614#3619#3656#3634#3617#3633#3623' '#3605#3657#3629#3591#3648#3611#3621#3637#3656#3618#3609#3649#3623#3656#3609#3610#3656#3629#3618
      end
      object Label22: TLabel
        Left = 6
        Top = 322
        Width = 179
        Height = 13
        Caption = #3594#3634#3611#3621#3634#3618#3617#3639#3629#3611#3621#3634#3618#3648#3607#3657#3634#3650#3604#3618#3652#3617#3656#3607#3619#3634#3610#3626#3634#3648#3627#3605#3640
      end
      object Label1: TLabel
        Left = 127
        Top = 355
        Width = 264
        Height = 13
        Caption = #3585#3619#3603#3637#3607#3656#3634#3609#3617#3637#3611#3619#3632#3623#3633#3605#3636#3648#3592#3655#3610#3611#3656#3623#3618' '#3605#3634#3617#3586#3657#3634#3591#3605#3657#3609' '#3607#3656#3634#3609#3611#3599#3636#3610#3633#3605#3636#3605#3609#3629#3618#3656#3634#3591#3652#3619
      end
      object rdHypertension_Never: THISRadio
        Left = 288
        Top = 52
        Width = 90
        Height = 21
        GroupIndex = 2
        Caption = #3652#3617#3656#3648#3588#3618#3605#3619#3623#3592
        TabOrder = 5
        TabStop = True
      end
      object rdHypertension_No: THISRadio
        Tag = 1
        Left = 241
        Top = 52
        Width = 45
        Height = 21
        GroupIndex = 2
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 4
        TabStop = True
      end
      object rdHypertension_Have: THISRadio
        Left = 200
        Top = 52
        Width = 37
        Height = 21
        GroupIndex = 2
        Caption = #3617#3637
        TabOrder = 3
        TabStop = True
      end
      object rdLiver_Have: THISRadio
        Left = 200
        Top = 72
        Width = 37
        Height = 21
        GroupIndex = 3
        Caption = #3617#3637
        TabOrder = 6
        TabStop = True
      end
      object rdLiver_No: THISRadio
        Tag = 1
        Left = 241
        Top = 73
        Width = 45
        Height = 21
        GroupIndex = 3
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 7
        TabStop = True
      end
      object rdLiver_Never: THISRadio
        Left = 288
        Top = 73
        Width = 90
        Height = 21
        GroupIndex = 3
        Caption = #3652#3617#3656#3648#3588#3618#3605#3619#3623#3592
        TabOrder = 8
        TabStop = True
      end
      object rdDiabetes_Have: THISRadio
        Left = 200
        Top = 31
        Width = 37
        Height = 21
        GroupIndex = 1
        Caption = #3617#3637
        TabOrder = 0
        TabStop = True
      end
      object rdDiabetes_NO: THISRadio
        Tag = 1
        Left = 241
        Top = 31
        Width = 45
        Height = 21
        GroupIndex = 1
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 1
        TabStop = True
      end
      object rdDiabetes_Never: THISRadio
        Left = 288
        Top = 31
        Width = 90
        Height = 21
        GroupIndex = 1
        Caption = #3652#3617#3656#3648#3588#3618#3605#3619#3623#3592
        TabOrder = 2
        TabStop = True
      end
      object rdPalsy_Have: THISRadio
        Left = 200
        Top = 91
        Width = 37
        Height = 21
        GroupIndex = 4
        Caption = #3617#3637
        TabOrder = 9
        TabStop = True
      end
      object rdPalsy_No: THISRadio
        Tag = 1
        Left = 241
        Top = 92
        Width = 45
        Height = 21
        GroupIndex = 4
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 10
        TabStop = True
      end
      object rdPalsy_Never: THISRadio
        Left = 288
        Top = 92
        Width = 90
        Height = 21
        GroupIndex = 4
        Caption = #3652#3617#3656#3648#3588#3618#3605#3619#3623#3592
        TabOrder = 11
        TabStop = True
      end
      object rdHeart_Have: THISRadio
        Left = 200
        Top = 110
        Width = 37
        Height = 21
        GroupIndex = 5
        Caption = #3617#3637
        TabOrder = 12
        TabStop = True
      end
      object rdHeart_No: THISRadio
        Tag = 1
        Left = 241
        Top = 111
        Width = 45
        Height = 21
        GroupIndex = 5
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 13
        TabStop = True
      end
      object rdHeart_Never: THISRadio
        Left = 288
        Top = 111
        Width = 90
        Height = 21
        GroupIndex = 5
        Caption = #3652#3617#3656#3648#3588#3618#3605#3619#3623#3592
        TabOrder = 14
        TabStop = True
      end
      object rdLipidDisorders_Have: THISRadio
        Left = 200
        Top = 129
        Width = 37
        Height = 21
        GroupIndex = 6
        Caption = #3617#3637
        TabOrder = 15
        TabStop = True
      end
      object rdLipidDisorders_No: THISRadio
        Tag = 1
        Left = 241
        Top = 130
        Width = 45
        Height = 21
        GroupIndex = 6
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 16
        TabStop = True
      end
      object rdLipidDisorders_Never: THISRadio
        Left = 288
        Top = 130
        Width = 90
        Height = 21
        GroupIndex = 6
        Caption = #3652#3617#3656#3648#3588#3618#3605#3619#3623#3592
        TabOrder = 17
        TabStop = True
      end
      object rdFoot_ulcer_amputation_of_diabetes_Have: THISRadio
        Left = 200
        Top = 148
        Width = 37
        Height = 21
        GroupIndex = 7
        Caption = #3617#3637
        TabOrder = 18
        TabStop = True
      end
      object rdFoot_ulcer_amputation_of_diabetes_No: THISRadio
        Tag = 1
        Left = 241
        Top = 149
        Width = 45
        Height = 21
        GroupIndex = 7
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 19
        TabStop = True
      end
      object rdChildbirth_weight_less_than4kg_Have: THISRadio
        Left = 200
        Top = 167
        Width = 37
        Height = 21
        GroupIndex = 8
        Caption = #3617#3637
        TabOrder = 20
        TabStop = True
      end
      object rdChildbirth_weight_less_than4kg_No: THISRadio
        Tag = 1
        Left = 241
        Top = 168
        Width = 45
        Height = 21
        GroupIndex = 8
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 21
        TabStop = True
      end
      object rdDrink_water_often_Have: THISRadio
        Left = 200
        Top = 186
        Width = 37
        Height = 21
        GroupIndex = 9
        Caption = #3617#3637
        TabOrder = 22
        TabStop = True
      end
      object rdDrink_water_often_No: THISRadio
        Tag = 1
        Left = 241
        Top = 187
        Width = 45
        Height = 21
        GroupIndex = 9
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 23
        TabStop = True
      end
      object rd3_times_to_urinate_Have: THISRadio
        Left = 200
        Top = 205
        Width = 37
        Height = 21
        GroupIndex = 10
        Caption = #3617#3637
        TabOrder = 24
        TabStop = True
      end
      object rd3_times_to_urinate_No: THISRadio
        Tag = 1
        Left = 241
        Top = 206
        Width = 45
        Height = 21
        GroupIndex = 10
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 25
        TabStop = True
      end
      object rdEat_a_lot_thinner_Have: THISRadio
        Left = 200
        Top = 224
        Width = 37
        Height = 21
        GroupIndex = 11
        Caption = #3617#3637
        TabOrder = 26
        TabStop = True
      end
      object rdEat_a_lot_thinner_No: THISRadio
        Tag = 1
        Left = 241
        Top = 225
        Width = 45
        Height = 21
        GroupIndex = 11
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 27
        TabStop = True
      end
      object rdWeight_loss_Have: THISRadio
        Left = 200
        Top = 243
        Width = 37
        Height = 21
        GroupIndex = 12
        Caption = #3617#3637
        TabOrder = 28
        TabStop = True
      end
      object rdWeight_loss_No: THISRadio
        Tag = 1
        Left = 241
        Top = 244
        Width = 45
        Height = 21
        GroupIndex = 12
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 29
        TabStop = True
      end
      object rdUlcers_lips_Have: THISRadio
        Left = 200
        Top = 262
        Width = 37
        Height = 21
        GroupIndex = 13
        Caption = #3617#3637
        TabOrder = 30
        TabStop = True
      end
      object rdUlcers_lips_No: THISRadio
        Tag = 1
        Left = 241
        Top = 263
        Width = 45
        Height = 21
        GroupIndex = 13
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 31
        TabStop = True
      end
      object rdItchy_skin_Have: THISRadio
        Left = 200
        Top = 281
        Width = 37
        Height = 21
        GroupIndex = 14
        Caption = #3617#3637
        TabOrder = 32
        TabStop = True
      end
      object rdItchy_skin_No: THISRadio
        Tag = 1
        Left = 241
        Top = 282
        Width = 45
        Height = 21
        GroupIndex = 14
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 33
        TabStop = True
      end
      object rdBleary_eyed_Have: THISRadio
        Left = 200
        Top = 300
        Width = 37
        Height = 21
        GroupIndex = 15
        Caption = #3617#3637
        TabOrder = 34
        TabStop = True
      end
      object rdBleary_eyed_No: THISRadio
        Tag = 1
        Left = 241
        Top = 301
        Width = 45
        Height = 21
        GroupIndex = 15
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 35
        TabStop = True
      end
      object rdHand_foot_cable_Have: THISRadio
        Left = 200
        Top = 319
        Width = 37
        Height = 21
        GroupIndex = 16
        Caption = #3617#3637
        TabOrder = 36
        TabStop = True
      end
      object rdHand_foot_cable_No: THISRadio
        Tag = 1
        Left = 241
        Top = 320
        Width = 45
        Height = 21
        GroupIndex = 16
        Caption = #3652#3617#3656#3617#3637
        TabOrder = 37
        TabStop = True
      end
      object AdvGlassButton3: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 41
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object rb_Treated_but_not_regularly: THISRadio
        Left = 174
        Top = 374
        Width = 250
        Height = 22
        GroupIndex = 17
        Caption = #3619#3633#3610#3585#3634#3619#3619#3633#3585#3625#3634' '#3649#3605#3656#3652#3617#3656#3626#3617#3656#3635#3648#3626#3617#3629
        TabOrder = 38
        TabStop = True
      end
      object rb_Is_treated_treated_as_medical_advice: THISRadio
        Left = 174
        Top = 397
        Width = 250
        Height = 22
        GroupIndex = 17
        Caption = #3619#3633#3610#3585#3634#3619#3619#3633#3585#3625#3634#3629#3618#3641#3656'/'#3611#3599#3636#3610#3633#3605#3636#3605#3634#3617#3607#3637#3656#3649#3614#3607#3618#3660#3649#3609#3632#3609#3635
        TabOrder = 39
        TabStop = True
      end
      object rdBeen_maintained: THISRadio
        Left = 174
        Top = 420
        Width = 250
        Height = 22
        GroupIndex = 17
        Caption = #3648#3588#3618#3619#3633#3585#3625#3634' '#3586#3603#3632#3609#3637#3657#3652#3617#3656#3619#3633#3585#3625#3634'/'#3627#3634#3618#3634#3607#3634#3609#3648#3629#3591
        TabOrder = 40
      end
    end
    object AdvToolPanel4: TPanel
      Left = 3
      Top = 602
      Width = 527
      Height = 136
      Caption = #3607#3656#3634#3609#3626#3641#3610#3610#3640#3627#3619#3637#3656#3627#3619#3639#3629#3652#3617#3656
      TabOrder = 2
      object Label29: TLabel
        Left = 81
        Top = 69
        Width = 30
        Height = 13
        Caption = #3592#3635#3609#3623#3609
      end
      object Label33: TLabel
        Left = 166
        Top = 69
        Width = 35
        Height = 13
        Caption = #3617#3623#3609'/'#3623#3633#3609
      end
      object Label34: TLabel
        Left = 208
        Top = 69
        Width = 30
        Height = 13
        Caption = #3592#3635#3609#3623#3609
      end
      object Label35: TLabel
        Left = 297
        Top = 69
        Width = 38
        Height = 13
        Caption = 'Pack/'#3623#3633#3609
      end
      object Label36: TLabel
        Left = 342
        Top = 69
        Width = 59
        Height = 13
        Caption = #3594#3609#3636#3604#3586#3629#3591#3610#3640#3627#3619#3637#3656
      end
      object Label37: TLabel
        Left = 156
        Top = 97
        Width = 98
        Height = 13
        Caption = #3594#3609#3636#3604#3586#3629#3591#3610#3640#3627#3619#3637#3656#3607#3637#3656#3648#3588#3618#3626#3641#3610
      end
      object Label38: TLabel
        Left = 365
        Top = 97
        Width = 42
        Height = 13
        Caption = #3619#3632#3618#3632#3648#3623#3621#3634
      end
      object Label39: TLabel
        Left = 463
        Top = 97
        Width = 7
        Height = 13
        Caption = #3611#3637
      end
      object rdNo_smoke: THISRadio
        Left = 42
        Top = 40
        Width = 113
        Height = 17
        GroupIndex = 1
        Caption = #3652#3617#3656#3626#3641#3610
        TabOrder = 0
        TabStop = True
      end
      object rdSmoke: THISRadio
        Left = 42
        Top = 65
        Width = 33
        Height = 17
        GroupIndex = 1
        Caption = #3626#3641#3610
        TabOrder = 1
        TabStop = True
      end
      object rdSmoke_but_stop: THISRadio
        Left = 42
        Top = 93
        Width = 113
        Height = 17
        GroupIndex = 1
        Caption = #3648#3588#3618#3626#3641#3610#3649#3605#3656#3648#3621#3636#3585#3649#3621#3657#3623
        TabOrder = 5
        TabStop = True
      end
      object edThe_number_of_nodes: TcxCurrencyEdit
        Left = 117
        Top = 64
        TabOrder = 2
        Width = 45
      end
      object edThe_number_of_Pack: TcxCurrencyEdit
        Left = 241
        Top = 64
        EditValue = 1.200000000000000000
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 3
        Width = 54
      end
      object edType: TcxTextEdit
        Left = 406
        Top = 64
        TabOrder = 4
        Text = '0.00'
        Width = 108
      end
      object rdTypes_of_cigarettes: TcxTextEdit
        Left = 259
        Top = 94
        TabOrder = 6
        Text = '0.00'
        Width = 101
      end
      object edPeriod: TcxCurrencyEdit
        Left = 411
        Top = 94
        TabOrder = 7
        Width = 49
      end
      object AdvGlassButton5: TcxButton
        Left = 461
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 8
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object AdvToolPanel6: TPanel
      Left = 3
      Top = 877
      Width = 527
      Height = 168
      Caption = #3607#3656#3634#3609#3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618'/'#3648#3621#3656#3609#3585#3637#3628#3634
      TabOrder = 3
      object rd30minutes_of_exercise_everyday: THISRadio
        Left = 113
        Top = 37
        Width = 178
        Height = 17
        GroupIndex = 1
        Caption = #3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618#3607#3640#3585#3623#3633#3609' '#3588#3619#3633#3657#3591#3621#3632' 30 '#3609#3634#3607#3637
        TabOrder = 0
        TabStop = True
      end
      object rdExercise_3times_per_week_for_30minutes_regularly: THISRadio
        Left = 113
        Top = 83
        Width = 315
        Height = 17
        GroupIndex = 1
        Caption = #3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618#3626#3633#3611#3604#3634#3627#3660#3621#3632' 3 '#3588#3619#3633#3657#3591' '#3588#3619#3633#3657#3591#3621#3632' 30 '#3609#3634#3607#3637' '#3626#3617#3656#3635#3648#3626#3617#3629
        TabOrder = 2
        TabStop = True
      end
      object rdExercise_lessthan_3times_per_week: THISRadio
        Left = 113
        Top = 106
        Width = 207
        Height = 17
        GroupIndex = 1
        Caption = #3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618#3609#3657#3629#3618#3585#3623#3656#3634#3626#3633#3611#3604#3634#3627#3660#3621#3632' 3 '#3588#3619#3633#3657#3591
        TabOrder = 3
        TabStop = True
      end
      object rdNot_exercise: THISRadio
        Left = 113
        Top = 129
        Width = 119
        Height = 17
        GroupIndex = 1
        Caption = #3652#3617#3656#3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618#3648#3621#3618
        TabOrder = 4
        TabStop = True
      end
      object rdExercise_morethan_3times_perweek_for_30minutes_regularly: THISRadio
        Left = 113
        Top = 60
        Width = 315
        Height = 17
        GroupIndex = 1
        Caption = #3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618#3626#3633#3611#3604#3634#3627#3660#3621#3632#3617#3634#3585#3585#3623#3656#3634' 3 '#3588#3619#3633#3657#3591' '#3588#3619#3633#3657#3591#3621#3632' 30 '#3609#3634#3607#3637' '#3626#3617#3656#3635#3648#3626#3617#3629
        TabOrder = 1
        TabStop = True
      end
      object AdvGlassButton6: TcxButton
        Left = 461
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 5
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object AdvToolPanel7: TPanel
      Left = 3
      Top = 1051
      Width = 527
      Height = 147
      Caption = #3607#3656#3634#3609#3594#3629#3610#3629#3634#3627#3634#3619#3619#3626#3651#3604
      TabOrder = 4
      object ckCrispy: TcxCheckBox
        Left = 115
        Top = 86
        Caption = #3617#3633#3609
        TabOrder = 2
        Width = 97
      end
      object cklSalty: TcxCheckBox
        Left = 115
        Top = 63
        Caption = #3648#3588#3655#3617
        TabOrder = 1
        Width = 97
      end
      object ckNot_at_all: TcxCheckBox
        Left = 115
        Top = 109
        Caption = #3652#3617#3656#3594#3629#3610#3607#3640#3585#3586#3657#3629
        TabOrder = 3
        Width = 97
      end
      object ckSweet: TcxCheckBox
        Left = 115
        Top = 38
        Caption = #3627#3623#3634#3609
        TabOrder = 0
        Width = 97
      end
      object AdvGlassButton7: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 4
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object AdvToolPanel8: TPanel
      Left = 3
      Top = 1204
      Width = 527
      Height = 409
      Caption = #3585#3634#3619#3605#3619#3623#3592#3619#3656#3634#3591#3585#3634#3618
      TabOrder = 5
      object Label45: TLabel
        Left = 179
        Top = 48
        Width = 39
        Height = 13
        Caption = '*'#3609#3657#3635#3627#3609#3633#3585
      end
      object Label46: TLabel
        Left = 293
        Top = 48
        Width = 18
        Height = 13
        Caption = #3585'.'#3585
      end
      object Label47: TLabel
        Left = 181
        Top = 75
        Width = 37
        Height = 13
        Caption = '*'#3626#3656#3623#3609#3626#3641#3591
      end
      object Label48: TLabel
        Left = 293
        Top = 75
        Width = 23
        Height = 13
        Caption = #3595'.'#3617'.'
      end
      object Label49: TLabel
        Left = 293
        Top = 103
        Width = 39
        Height = 13
        Caption = #3585'.'#3585'/'#3617'.2'
      end
      object Label50: TLabel
        Left = 158
        Top = 129
        Width = 53
        Height = 13
        Caption = #3648#3626#3657#3609#3619#3629#3610#3648#3629#3623
      end
      object Label51: TLabel
        Left = 293
        Top = 129
        Width = 23
        Height = 13
        Caption = #3595'.'#3617'.'
      end
      object Label52: TLabel
        Left = 108
        Top = 157
        Width = 110
        Height = 13
        Caption = '* '#3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605' '#3588#3619#3633#3657#3591#3607#3637#3656' 1'
      end
      object Label54: TLabel
        Left = 293
        Top = 157
        Width = 4
        Height = 13
        Caption = '/'
      end
      object Label55: TLabel
        Left = 369
        Top = 185
        Width = 29
        Height = 13
        Caption = 'mmHg'
      end
      object Label56: TLabel
        Left = 108
        Top = 185
        Width = 110
        Height = 13
        Caption = '* '#3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605' '#3588#3619#3633#3657#3591#3607#3637#3656' 2'
      end
      object Label57: TLabel
        Left = 293
        Top = 185
        Width = 4
        Height = 13
        Caption = '/'
      end
      object Label58: TLabel
        Left = 369
        Top = 157
        Width = 29
        Height = 13
        Caption = 'mmHg'
      end
      object Label31: TLabel
        Left = 118
        Top = 103
        Width = 93
        Height = 13
        Caption = '* '#3604#3633#3594#3609#3637#3617#3623#3621#3585#3634#3618'(BMI)'
      end
      object Label60: TLabel
        Left = 204
        Top = 269
        Width = 62
        Height = 13
        Caption = #3627#3621#3633#3591#3629#3604#3629#3634#3627#3634#3619
      end
      object Label62: TLabel
        Left = 364
        Top = 267
        Width = 54
        Height = 13
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
      end
      object Label65: TLabel
        Left = 331
        Top = 267
        Width = 29
        Height = 13
        Caption = #3594#3633#3656#3623#3650#3617#3591
      end
      object Label67: TLabel
        Left = 481
        Top = 267
        Width = 25
        Height = 13
        Caption = 'mg%'
      end
      object Label61: TLabel
        Left = 343
        Top = 298
        Width = 29
        Height = 13
        Caption = #3594#3633#3656#3623#3650#3617#3591
      end
      object Label63: TLabel
        Left = 481
        Top = 331
        Width = 25
        Height = 13
        Caption = 'mg%'
      end
      object Label64: TLabel
        Left = 203
        Top = 300
        Width = 74
        Height = 13
        Caption = #3650#3604#3618#3652#3617#3656#3629#3604#3629#3634#3627#3634#3619
      end
      object Label66: TLabel
        Left = 376
        Top = 298
        Width = 54
        Height = 13
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
      end
      object Label71: TLabel
        Left = 496
        Top = 298
        Width = 25
        Height = 13
        Caption = 'mg%'
      end
      object Label68: TLabel
        Left = 202
        Top = 331
        Width = 62
        Height = 13
        Caption = #3627#3621#3633#3591#3629#3604#3629#3634#3627#3634#3619
      end
      object Label69: TLabel
        Left = 330
        Top = 329
        Width = 29
        Height = 13
        Caption = #3594#3633#3656#3623#3650#3617#3591
      end
      object Label94: TLabel
        Left = 364
        Top = 329
        Width = 54
        Height = 13
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
      end
      object Label76: TLabel
        Left = 377
        Top = 363
        Width = 54
        Height = 13
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
      end
      object Label77: TLabel
        Left = 496
        Top = 363
        Width = 25
        Height = 13
        Caption = 'mg%'
      end
      object Label72: TLabel
        Left = 204
        Top = 365
        Width = 74
        Height = 13
        Caption = #3650#3604#3618#3652#3617#3656#3629#3604#3629#3634#3627#3634#3619
      end
      object Label73: TLabel
        Left = 345
        Top = 363
        Width = 29
        Height = 13
        Caption = #3594#3633#3656#3623#3650#3617#3591
      end
      object Label2: TLabel
        Left = 7
        Top = 237
        Width = 132
        Height = 13
        Caption = #3585#3634#3619#3605#3619#3623#3592#3619#3632#3604#3633#3610#3609#3657#3635#3605#3634#3621#3651#3609#3648#3621#3639#3629#3604
      end
      object edBlood_pressure1_1: TcxCurrencyEdit
        Left = 224
        Top = 155
        TabOrder = 4
        Width = 60
      end
      object edBlood_pressure1_2: TcxCurrencyEdit
        Left = 305
        Top = 154
        TabOrder = 5
        Width = 60
      end
      object edBlood_pressure2_1: TcxCurrencyEdit
        Left = 224
        Top = 182
        TabOrder = 6
        Width = 60
      end
      object edBlood_pressure2_2: TcxCurrencyEdit
        Left = 305
        Top = 182
        TabOrder = 7
        Width = 60
      end
      object edBMI: TcxCurrencyEdit
        Left = 224
        Top = 99
        TabOrder = 2
        Width = 60
      end
      object edHigh: TcxCurrencyEdit
        Left = 224
        Top = 72
        TabOrder = 1
        Width = 60
      end
      object edWaist: TcxCurrencyEdit
        Left = 224
        Top = 126
        TabOrder = 3
        Width = 60
      end
      object edWeight: TcxCurrencyEdit
        Left = 224
        Top = 45
        TabOrder = 0
        Width = 60
      end
      object AdvGlassButton8: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 20
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object ckBlood_sugar_Of_vein_after: TcxCheckBox
        Left = 7
        Top = 265
        Caption = #3605#3619#3623#3592#3609#3657#3635#3605#3634#3621#3651#3609#3648#3621#3639#3629#3604' '#3592#3634#3585#3627#3621#3629#3604#3648#3621#3639#3629#3604#3604#3635
        TabOrder = 8
        Width = 194
      end
      object edBlood_sugar_Of_vein_after: TcxCurrencyEdit
        Left = 271
        Top = 264
        TabOrder = 9
        Width = 58
      end
      object edResult_Blood_sugar_Of_vein: TcxCurrencyEdit
        Left = 423
        Top = 263
        TabOrder = 10
        Width = 56
      end
      object ckBlood_sugar_Of_vein_Without_dieting: TcxCheckBox
        Left = 7
        Top = 296
        Caption = #3605#3619#3623#3592#3609#3657#3635#3605#3634#3621#3651#3609#3648#3621#3639#3629#3604' '#3592#3634#3585#3627#3621#3629#3604#3648#3621#3639#3629#3604#3604#3635
        TabOrder = 11
        Width = 194
      end
      object edBlood_sugar_Of_vein_Without_dieting: TcxCurrencyEdit
        Left = 282
        Top = 294
        TabOrder = 12
        Width = 58
      end
      object edResult_Blood_sugar_Of_vein_Without_dieting: TcxCurrencyEdit
        Left = 435
        Top = 294
        TabOrder = 13
        Width = 56
      end
      object ckBlood_sugar_Of_capillaries_after: TcxCheckBox
        Left = 7
        Top = 327
        Caption = #3605#3619#3623#3592#3609#3657#3635#3605#3634#3621#3651#3609#3648#3621#3639#3629#3604' '#3592#3634#3585#3648#3626#3657#3609#3648#3621#3639#3629#3604#3613#3629#3618
        TabOrder = 14
        Width = 194
      end
      object edBlood_sugar_Of_capillaries_after: TcxCurrencyEdit
        Left = 269
        Top = 325
        TabOrder = 15
        Width = 58
      end
      object edResutl_Blood_sugar_Of_capillaries_after: TcxCurrencyEdit
        Left = 423
        Top = 325
        TabOrder = 16
        Width = 56
      end
      object ckBlood_sugar_Of_capillaries_Without_dieting: TcxCheckBox
        Left = 7
        Top = 361
        Caption = #3605#3619#3623#3592#3609#3657#3635#3605#3634#3621#3651#3609#3648#3621#3639#3629#3604' '#3592#3634#3585#3648#3626#3657#3609#3648#3621#3639#3629#3604#3613#3629#3618
        TabOrder = 17
        Width = 194
      end
      object edBlood_sugar_Of_capillaries_Without_dieting: TcxCurrencyEdit
        Left = 284
        Top = 360
        TabOrder = 18
        Width = 58
      end
      object edResutl_Blood_sugar_Of_capillaries_Without_dieting: TcxCurrencyEdit
        Left = 435
        Top = 360
        TabOrder = 19
        Width = 56
      end
    end
    object AdvToolPanel10: TPanel
      Left = 3
      Top = 1752
      Width = 527
      Height = 196
      Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592' '#3652#3586#3617#3633#3609#3651#3609#3648#3621#3639#3629#3604' '#3585#3619#3603#3637#3614#3610#3588#3623#3634#3617#3648#3626#3637#3656#3618#3591
      TabOrder = 6
      object Label75: TLabel
        Left = 80
        Top = 66
        Width = 96
        Height = 13
        Caption = #3588#3656#3634' Total Cholesterol'
      end
      object Label78: TLabel
        Left = 243
        Top = 160
        Width = 26
        Height = 13
        Caption = 'mg/dl'
      end
      object Label79: TLabel
        Left = 282
        Top = 97
        Width = 18
        Height = 13
        Caption = #3612#3621':'
      end
      object Label80: TLabel
        Left = 142
        Top = 96
        Width = 34
        Height = 13
        Caption = #3588#3656#3634' HDL'
      end
      object Label81: TLabel
        Left = 243
        Top = 128
        Width = 26
        Height = 13
        Caption = 'mg/dl'
      end
      object Label82: TLabel
        Left = 282
        Top = 66
        Width = 18
        Height = 13
        Caption = #3612#3621':'
      end
      object Label83: TLabel
        Left = 144
        Top = 128
        Width = 32
        Height = 13
        Caption = #3588#3656#3634' LDL'
      end
      object Label84: TLabel
        Left = 243
        Top = 96
        Width = 26
        Height = 13
        Caption = 'mg/dl'
      end
      object Label85: TLabel
        Left = 282
        Top = 161
        Width = 18
        Height = 13
        Caption = #3612#3621':'
      end
      object Label86: TLabel
        Left = 106
        Top = 160
        Width = 70
        Height = 13
        Caption = #3588#3656#3634' Triglyceride'
      end
      object Label87: TLabel
        Left = 243
        Top = 66
        Width = 26
        Height = 13
        Caption = 'mg/dl'
      end
      object Label88: TLabel
        Left = 282
        Top = 129
        Width = 18
        Height = 13
        Caption = #3612#3621':'
      end
      object rdInspection: THISRadio
        Left = 37
        Top = 36
        Width = 51
        Height = 24
        GroupIndex = 1
        Caption = #3605#3619#3623#3592
        TabOrder = 0
        TabStop = True
      end
      object rdNot_Inspection: THISRadio
        Left = 107
        Top = 36
        Width = 66
        Height = 24
        GroupIndex = 1
        Caption = #3652#3617#3656#3605#3619#3623#3592
        TabOrder = 1
        TabStop = True
      end
      object edHDL: TcxCurrencyEdit
        Left = 180
        Top = 93
        TabOrder = 5
        Width = 58
      end
      object edLDL: TcxCurrencyEdit
        Left = 180
        Top = 125
        TabOrder = 8
        Width = 58
      end
      object edTriglyceride: TcxCurrencyEdit
        Left = 180
        Top = 157
        TabOrder = 11
        Width = 58
      end
      object rdIrregular_LDL: THISRadio
        Left = 357
        Top = 124
        Width = 64
        Height = 22
        GroupIndex = 4
        Caption = #3612#3636#3604#3611#3585#3605#3636
        TabOrder = 10
        TabStop = True
      end
      object rdIrregular_Total_cholesterol: THISRadio
        Left = 357
        Top = 61
        Width = 64
        Height = 22
        GroupIndex = 2
        Caption = #3612#3636#3604#3611#3585#3605#3636
        TabOrder = 4
        TabStop = True
      end
      object rdIrregular_Total_HDL: THISRadio
        Left = 357
        Top = 92
        Width = 64
        Height = 22
        GroupIndex = 3
        Caption = #3612#3636#3604#3611#3585#3605#3636
        TabOrder = 7
        TabStop = True
      end
      object rdIrregular_Triglyceride: THISRadio
        Left = 357
        Top = 156
        Width = 64
        Height = 22
        GroupIndex = 5
        Caption = #3612#3636#3604#3611#3585#3605#3636
        TabOrder = 13
        TabStop = True
      end
      object rdRegular_HDL: THISRadio
        Left = 305
        Top = 92
        Width = 51
        Height = 22
        GroupIndex = 3
        Caption = #3611#3585#3605#3636
        TabOrder = 6
        TabStop = True
      end
      object rdRegular_LDL: THISRadio
        Left = 305
        Top = 124
        Width = 51
        Height = 22
        GroupIndex = 4
        Caption = #3611#3585#3605#3636
        TabOrder = 9
        TabStop = True
      end
      object rdRegular_Total_cholesterol: THISRadio
        Left = 305
        Top = 61
        Width = 51
        Height = 22
        GroupIndex = 2
        Caption = #3611#3585#3605#3636
        TabOrder = 3
        TabStop = True
      end
      object rdRegular_Triglyceride: THISRadio
        Left = 305
        Top = 156
        Width = 51
        Height = 22
        GroupIndex = 5
        Caption = #3611#3585#3605#3636
        TabOrder = 12
        TabStop = True
      end
      object edTotal: TcxCurrencyEdit
        Left = 179
        Top = 63
        TabOrder = 2
        Width = 58
      end
      object AdvGlassButton11: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 14
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object AdvToolPanel11: TPanel
      Left = 3
      Top = 1954
      Width = 527
      Height = 138
      Caption = #3585#3634#3619#3604#3635#3648#3609#3636#3609#3591#3634#3609' *'
      TabOrder = 7
      object ckForward_to_maintain: TcxCheckBox
        Left = 54
        Top = 90
        Caption = #3626#3656#3591#3605#3656#3629#3648#3614#3639#3656#3629#3619#3633#3585#3625#3634
        TabOrder = 2
        Width = 105
      end
      object ckRisk_of_Metabolic_Disease_Group_register: TcxCheckBox
        Left = 54
        Top = 67
        Caption = 
          #3621#3591#3607#3632#3648#3610#3637#3618#3609#3585#3621#3640#3656#3617#3648#3626#3637#3656#3618#3591#3605#3656#3629#3585#3621#3640#3656#3617#3650#3619#3588' Metabolic '#3649#3621#3632#3649#3609#3632#3609#3635#3648#3586#3657#3634#3650#3588#3619#3591#3585#3634#3619#3611#3619#3633 +
          #3610#3648#3611#3621#3637#3656#3618#3609#3614#3620#3605#3636#3585#3619#3619#3617
        TabOrder = 1
        Width = 424
      end
      object ckThe_instructions_for_selfcare: TcxCheckBox
        Left = 54
        Top = 44
        Caption = #3651#3627#3657#3588#3635#3649#3609#3632#3609#3635#3585#3634#3619#3604#3641#3649#3621#3605#3609#3648#3629#3591' '#3649#3621#3632#3605#3619#3623#3592#3588#3633#3604#3585#3619#3629#3591#3595#3657#3635#3607#3640#3585' 1 '#3611#3637
        TabOrder = 0
        Width = 273
      end
      object AdvGlassButton12: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 3
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object AdvToolPanel12: TPanel
      Left = 3
      Top = 2098
      Width = 527
      Height = 142
      TabOrder = 8
      object Label90: TLabel
        Left = 186
        Top = 44
        Width = 139
        Height = 13
        Caption = #3605#3657#3629#3591#3585#3634#3619#3586#3629#3648#3610#3636#3585#3594#3604#3648#3594#3618#3627#3619#3639#3629#3652#3617#3656' ?'
      end
      object Label3: TLabel
        Left = 146
        Top = 104
        Width = 44
        Height = 13
        Caption = #3588#3656#3634#3651#3594#3657#3592#3656#3634#3618' '
      end
      object Label4: TLabel
        Left = 314
        Top = 104
        Width = 20
        Height = 13
        Caption = #3610#3634#3607
      end
      object rdNot_request: THISRadio
        Left = 257
        Top = 63
        Width = 71
        Height = 23
        GroupIndex = 1
        Caption = #3652#3617#3656#3586#3629#3648#3610#3636#3585
        TabOrder = 1
        TabStop = True
      end
      object rdRequest: THISRadio
        Left = 187
        Top = 63
        Width = 51
        Height = 23
        GroupIndex = 1
        Caption = #3586#3629#3648#3610#3636#3585
        TabOrder = 0
        TabStop = True
      end
      object AdvGlassButton13: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 2
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edCharges: TcxCurrencyEdit
        Left = 196
        Top = 101
        TabOrder = 3
        Width = 114
      end
    end
    object AdvToolPanel5: TPanel
      Left = 3
      Top = 744
      Width = 527
      Height = 127
      Caption = #3607#3656#3634#3609#3604#3639#3656#3617#3648#3588#3619#3639#3656#3629#3591#3604#3639#3656#3617#3607#3637#3656#3617#3637#3649#3629#3621#3585#3629#3630#3629#3621#3660#3627#3619#3639#3629#3652#3617#3656
      TabOrder = 9
      object Label42: TLabel
        Left = 184
        Top = 67
        Width = 54
        Height = 13
        Caption = #3588#3619#3633#3657#3591'/'#3626#3633#3611#3604#3634#3627#3660
      end
      object AdvGlassButton4: TcxButton
        Left = 461
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 3
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object rdNo_Drink: THISRadio
        Left = 92
        Top = 35
        Width = 113
        Height = 17
        GroupIndex = 1
        Caption = #3652#3617#3656#3604#3639#3656#3617
        TabOrder = 0
        TabStop = True
      end
      object rdStop_drinking: THISRadio
        Left = 92
        Top = 90
        Width = 113
        Height = 17
        GroupIndex = 1
        Caption = #3648#3588#3618#3604#3639#3656#3617#3649#3605#3656#3648#3621#3636#3585#3649#3621#3657#3623
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        TabStop = True
      end
      object rdDrink: THISRadio
        Left = 92
        Top = 63
        Width = 41
        Height = 17
        GroupIndex = 1
        Caption = #3604#3639#3656#3617
        TabOrder = 1
        TabStop = True
      end
      object edDrink_period: TcxCurrencyEdit
        Left = 133
        Top = 64
        TabOrder = 4
        Width = 45
      end
    end
    object AdvToolPanel1: TPanel
      Left = 3
      Top = -118
      Width = 527
      Height = 121
      Caption = #3610#3636#3604#3634#3617#3634#3619#3604#3634#3586#3629#3591#3607#3656#3634#3609#3617#3637#3585#3634#3619#3648#3592#3655#3610#3611#3656#3623#3618#3604#3657#3623#3618#3650#3619#3588
      TabOrder = 10
      object Label93: TLabel
        Left = 321
        Top = 85
        Width = 17
        Height = 13
        Caption = #3619#3632#3610#3640
      end
      object ckDiabetes1: TcxCheckBox
        Left = 26
        Top = 35
        Caption = #3648#3610#3634#3627#3623#3634#3609
        TabOrder = 0
        Width = 105
      end
      object ckChronicRenal1: TcxCheckBox
        Left = 26
        Top = 58
        Caption = #3652#3605#3623#3634#3618#3648#3619#3639#3657#3629#3619#3633#3591
        TabOrder = 3
        Width = 105
      end
      object ckEmphysema1: TcxCheckBox
        Left = 26
        Top = 81
        Caption = #3606#3640#3591#3621#3617#3650#3611#3656#3591#3614#3629#3591
        TabOrder = 6
        Width = 105
      end
      object ckHypertension1: TcxCheckBox
        Left = 137
        Top = 35
        Caption = #3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605#3626#3641#3591
        TabOrder = 1
        Width = 105
      end
      object ckMyocardialInfarction1: TcxCheckBox
        Left = 137
        Top = 58
        Caption = #3585#3621#3657#3634#3617#3648#3609#3639#3657#3629#3627#3633#3623#3651#3592#3605#3634#3618
        TabOrder = 4
        Width = 105
      end
      object ckUnknown1: TcxCheckBox
        Left = 137
        Top = 81
        Caption = #3652#3617#3656#3607#3619#3634#3610
        TabOrder = 7
        Width = 105
      end
      object ckGout1: TcxCheckBox
        Left = 273
        Top = 35
        Caption = #3650#3619#3588#3648#3585#3634#3607#3660
        TabOrder = 2
        Width = 105
      end
      object ckCerebral1: TcxCheckBox
        Left = 273
        Top = 58
        Caption = #3648#3626#3657#3609#3648#3621#3639#3629#3604#3626#3617#3629#3591
        TabOrder = 5
        Width = 105
      end
      object ckOther1: TcxCheckBox
        Left = 273
        Top = 81
        Caption = #3629#3639#3656#3609#3654' '
        TabOrder = 8
        Width = 42
      end
      object eOther1: TcxTextEdit
        Left = 344
        Top = 82
        TabOrder = 9
        Width = 162
      end
      object AdvGlassButton1: TcxButton
        Left = 460
        Top = 0
        Width = 21
        Height = 20
        Caption = '...'
        TabOrder = 10
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object Adv40: TPanel
      Left = 3
      Top = 1617
      Width = 527
      Height = 129
      Caption = #3626#3619#3640#3611#3612#3621#3585#3634#3619#3605#3619#3623#3592#3588#3633#3604#3585#3619#3629#3591#3618#3639#3609#3618#3633#3609
      TabOrder = 11
      object cbObesity: TcxCheckBox
        Left = 316
        Top = 85
        Caption = 'Obesity'
        TabOrder = 0
        Width = 55
      end
      object cbStoke: TcxCheckBox
        Left = 250
        Top = 85
        Caption = 'Stroke'
        TabOrder = 1
        Width = 51
      end
      object cbHT: TcxCheckBox
        Left = 200
        Top = 85
        Caption = 'HT '
        TabOrder = 2
        Width = 35
      end
      object cbDM: TcxCheckBox
        Left = 148
        Top = 85
        Caption = 'DM'
        TabOrder = 3
        Width = 35
      end
      object rdThere_are_risks: THISRadio
        Left = 152
        Top = 52
        Width = 155
        Height = 20
        GroupIndex = 1
        Alignment = taLeftJustify
        Caption = #3614#3610#3588#3623#3634#3617#3648#3626#3637#3656#3618#3591#3648#3610#3639#3657#3629#3591#3605#3657#3609#3605#3656#3629#3650#3619#3588
        TabOrder = 4
        TabStop = True
      end
      object rdThere_are_no_risks: THISRadio
        Left = 151
        Top = 26
        Width = 113
        Height = 20
        GroupIndex = 1
        Alignment = taLeftJustify
        Caption = #3652#3617#3656#3614#3610#3588#3623#3634#3617#3648#3626#3637#3656#3618#3591
        TabOrder = 5
        TabStop = True
      end
    end
  end
end
