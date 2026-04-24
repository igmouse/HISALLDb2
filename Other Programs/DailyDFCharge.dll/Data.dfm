object DMDFFIN: TDMDFFIN
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 442
  Top = 170
  Height = 307
  Width = 463
  object global: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 56
    Top = 16
  end
  object pb_message: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from pbm_gui'
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 160
    Top = 16
  end
  object sysdate: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from pbm_gui'
    Params = <>
    ProviderName = 'dsp_getdatetime'
    Left = 58
    Top = 122
  end
  object delta: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 160
    Top = 72
  end
  object delta1: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 160
    Top = 120
  end
  object delta2: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 160
    Top = 168
  end
  object pbm_cmp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 264
    Top = 16
  end
  object dpbm_cmp: TDataSource
    DataSet = pbm_cmp
    Left = 368
    Top = 16
  end
  object genno: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    Left = 56
    Top = 72
  end
  object delta3: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 160
    Top = 216
  end
  object pbm_depart: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 264
    Top = 72
  end
  object dpbm_depart: TDataSource
    DataSet = pbm_depart
    Left = 368
    Top = 72
  end
  object dfm_agree: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 264
    Top = 120
  end
  object ddfm_agree: TDataSource
    DataSet = dfm_agree
    Left = 368
    Top = 120
  end
  object siLangDispatcher1: TsiLangDispatcher
    ActiveLanguage = 1
    NumOfLanguages = 2
    LangNames.Strings = (
      'Thai'
      'English')
    Language = 'Thai'
    FileName = 
      'E:\BON_PROJECT\BON.PROGRAM\HISMissionCare.2006.05.11\Lang\Langua' +
      'ges.sil'
    Left = 56
    Top = 168
  end
end
