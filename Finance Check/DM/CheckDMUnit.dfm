object dm_check: Tdm_check
  OldCreateOrder = False
  Left = 345
  Top = 123
  Height = 305
  Width = 474
  object cds_lab_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 22
    Top = 22
  end
  object ds_lab_h: TDataSource
    DataSet = cds_lab_h
    Left = 36
    Top = 40
  end
  object cds_lab_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 87
    Top = 24
  end
  object ds_lab_d: TDataSource
    DataSet = cds_lab_d
    Left = 97
    Top = 43
  end
  object cds_xray_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 160
    Top = 26
  end
  object ds_xray_h: TDataSource
    DataSet = cds_xray_h
    Left = 167
    Top = 44
  end
  object cds_xray_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 215
    Top = 26
  end
  object ds_xray_d: TDataSource
    DataSet = cds_xray_d
    Left = 227
    Top = 46
  end
  object cds_ph_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 22
    Top = 98
  end
  object ds_ph_h: TDataSource
    DataSet = cds_ph_h
    Left = 29
    Top = 116
  end
  object cds_ph_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 77
    Top = 98
  end
  object ds_ph_d: TDataSource
    DataSet = cds_ph_d
    Left = 89
    Top = 118
  end
  object cds_dental_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 160
    Top = 104
  end
  object ds_dental_h: TDataSource
    DataSet = cds_dental_h
    Left = 167
    Top = 122
  end
  object cds_dental_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 215
    Top = 104
  end
  object ds_dental_d: TDataSource
    DataSet = cds_dental_d
    Left = 227
    Top = 124
  end
  object cds_sv_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 22
    Top = 173
  end
  object ds_sv_h: TDataSource
    DataSet = cds_sv_h
    Left = 29
    Top = 191
  end
  object cds_sv_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 77
    Top = 173
  end
  object ds_sv_d: TDataSource
    DataSet = cds_sv_d
    Left = 89
    Top = 193
  end
  object cds_or_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 162
    Top = 176
  end
  object ds_or_h: TDataSource
    DataSet = cds_or_h
    Left = 169
    Top = 194
  end
  object cds_or_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 217
    Top = 176
  end
  object ds_or_d: TDataSource
    DataSet = cds_or_d
    Left = 229
    Top = 196
  end
  object cds_py_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 286
    Top = 25
  end
  object ds_py_h: TDataSource
    DataSet = cds_py_h
    Left = 293
    Top = 43
  end
  object cds_py_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 341
    Top = 25
  end
  object ds_py_d: TDataSource
    DataSet = cds_py_d
    Left = 353
    Top = 45
  end
  object cds_ky_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 293
    Top = 102
  end
  object ds_ky_h: TDataSource
    DataSet = cds_ky_h
    Left = 300
    Top = 120
  end
  object cds_ky_d: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 348
    Top = 102
  end
  object ds_ky_d: TDataSource
    DataSet = cds_ky_d
    Left = 360
    Top = 122
  end
  object cds_ph_orh: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 294
    Top = 178
  end
  object ds_ph_orh: TDataSource
    DataSet = cds_ph_orh
    Left = 301
    Top = 196
  end
  object cds_ph_ord: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 349
    Top = 178
  end
  object ds_ph_ord: TDataSource
    DataSet = cds_ph_ord
    Left = 361
    Top = 198
  end
end
