object Form34: TForm34
  Left = 0
  Top = 0
  Caption = 'Form34'
  ClientHeight = 462
  ClientWidth = 809
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    Left = 55
    Top = 37
    Width = 706
    Height = 417
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tekton Pro Ext'
    Font.Style = [fsBold]
    Lines.Strings = (
      'Many of those differences are in strings, like not '
      
        'having UTF8 strings (which I hope they'#39'll finally see the light ' +
        'and '
      
        're-add some day), or having zero-based strings instead of 1-base' +
        'd (which '
      
        'if you are writing code for both mobile and desktop, and you are' +
        ' not into '
      
        'self infringed pain, you'#39'll just want to make all strings 1-base' +
        'd by writing '
      '{$ZEROBASEDSTRINGS OFF} everywhere in your units).'
      
        'But on this post I wanted to focus in what is probably the bigge' +
        'st difference '
      
        'between Delphi mobile and Delphi desktop: Automatic Reference Co' +
        'unting '
      '(ARC). '
      'As you will probably know, '
      'ARC is a "light" kind of garbage collection which works '
      'by keeping the number of objects which have a reference '
      'to another object. When the reference count drops to 0 '
      '(nobody is using the object), it is automatically destroyed. '
      'Most of the time ARC works fine and allows you to '
      'replace of thousands of lines like:'
      ''
      'Chana Janpho')
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 0
    WantReturns = False
    WordWrap = False
  end
  object ClientDataSet1: TClientDataSet
    Active = True
    Aggregates = <>
    CommandText = 'select PB_DIAG_DES from DRM_DIAGNOSIS'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    Left = 232
    Top = 248
  end
  object SocketConnection1: TSocketConnection
    Connected = True
    ServerName = 'AppFinOPDHybitLoadBalanceBDEServIII7.Data'
    Host = '192.168.200.88'
    Port = 5555
    Left = 112
    Top = 248
  end
  object xIntellisense1: TxIntellisense
    Memo = Memo1
    SelectColor = clRed
    PopupWidth = 617
    PopupHeight = 200
    UnselectColor = clBlue
    DataSet = ClientDataSet1
    Left = 424
    Top = 128
  end
end
