object dmPicture: TdmPicture
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 307
  Width = 383
  object clFtp: TclFtp
    OnClose = clFtpClose
    OnDirectoryListing = clFtpDirectoryListing
    Left = 261
    Top = 33
  end
end
