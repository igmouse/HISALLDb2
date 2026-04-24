object dm_marketing: Tdm_marketing
  OldCreateOrder = False
  Left = 625
  Top = 389
  Height = 346
  Width = 320
  object ds_ampr: TDataSource
    DataSet = cds_ampr
    Left = 31
    Top = 81
  end
  object cds_ampr: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 14
    Top = 69
  end
  object cds_prov: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 78
    Top = 6
  end
  object ds_prov: TDataSource
    DataSet = cds_prov
    Left = 95
    Top = 19
  end
  object cds_dist: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 143
    Top = 7
  end
  object ds_dist: TDataSource
    DataSet = cds_dist
    Left = 153
    Top = 20
  end
  object ds_ctry: TDataSource
    DataSet = cds_ctry
    Left = 20
    Top = 18
  end
  object cds_ctry: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 10
    Top = 8
  end
  object ds_ar: TDataSource
    DataSet = cds_ar
    Left = 96
    Top = 86
  end
  object cds_ar: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 80
    Top = 70
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 159
    Top = 150
  end
  object cds_mastertype: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 26
    Top = 147
  end
  object ds_mastertype: TDataSource
    DataSet = cds_mastertype
    Left = 81
    Top = 152
  end
  object Qcount: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 26
    Top = 203
  end
end
