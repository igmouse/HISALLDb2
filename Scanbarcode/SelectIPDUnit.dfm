object frmSelectIPD: TfrmSelectIPD
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Set Profile'
  ClientHeight = 387
  ClientWidth = 345
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object HN: TcxLabel
    Left = 51
    Top = 67
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'HN :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 58
    AnchorX = 109
  end
  object cxLabel1: TcxLabel
    Left = 51
    Top = 92
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'Type :'
    Style.Shadow = False
    Transparent = True
    Height = 17
    Width = 58
    AnchorX = 109
  end
  object cxLabel2: TcxLabel
    Left = 27
    Top = 117
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'Visit Number :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 82
    AnchorX = 109
  end
  object cxLabel3: TcxLabel
    Left = 27
    Top = 142
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'Visit Date :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 82
    AnchorX = 109
  end
  object deVisitDate: TcxDateEdit
    Left = 109
    Top = 141
    TabOrder = 4
    Width = 121
  end
  object cxLabel4: TcxLabel
    Left = 19
    Top = 167
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'Assign Number :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 90
    AnchorX = 109
  end
  object cxLabel5: TcxLabel
    Left = 27
    Top = 192
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'Assign Date :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 82
    AnchorX = 109
  end
  object deAssignDate: TcxDateEdit
    Left = 109
    Top = 191
    TabOrder = 6
    Width = 121
  end
  object cxButton1: TcxButton
    Left = 65
    Top = 339
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 9
    OnClick = cxButton1Click
  end
  object cxButton2: TcxButton
    Left = 198
    Top = 339
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 10
  end
  object eHn: TcxTextEdit
    Left = 109
    Top = 66
    TabOrder = 1
    Width = 121
  end
  object seVisitNumber: TcxSpinEdit
    Left = 109
    Top = 116
    TabOrder = 3
    Value = 1
    Width = 57
  end
  object seAssignNumber: TcxSpinEdit
    Left = 109
    Top = 166
    TabOrder = 5
    Value = 1
    Width = 57
  end
  object cbAll: TcxCheckBox
    Left = 65
    Top = 309
    Caption = #3607#3633#3657#3591#3627#3617#3604
    TabOrder = 7
    Transparent = True
    Width = 75
  end
  object eTypeId: THisButtonEdit
    Tag = 1
    Left = 108
    Top = 91
    HISProperties.DataSource = frmIPDCardScanPicture.ds_CheckTypeId
    HISProperties.Lookup = e_typedes
    HISProperties.FieldsName = 'typeid;description'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
    HISProperties.FieldsEngCaption = '"Code";"Desciption"'
    HISProperties.ReturnValue = 'TypeId'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'TypeId'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'description'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.ClickKey = 40
    Properties.MaxLength = 0
    Style.LookAndFeel.Kind = lfOffice11
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = ''
    Style.ButtonStyle = btsOffice11
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = ''
    StyleDisabled.TextColor = clBlack
    StyleFocused.Color = 15263999
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleFocused.LookAndFeel.SkinName = ''
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.SkinName = ''
    TabOrder = 2
    Width = 50
  end
  object e_typedes: TcxTextEdit
    Left = 159
    Top = 91
    Enabled = False
    Style.LookAndFeel.Kind = lfOffice11
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = ''
    StyleDisabled.Color = 16444124
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = ''
    StyleDisabled.TextColor = clBlack
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleFocused.LookAndFeel.SkinName = ''
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.SkinName = ''
    TabOrder = 17
    Width = 161
  end
  object cbCheckNone: TcxCheckBox
    Left = 194
    Top = 309
    Caption = 'Check'
    TabOrder = 8
    Transparent = True
    Visible = False
    Width = 75
  end
  object cxLabel6: TcxLabel
    Left = 27
    Top = 18
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'Company :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 82
    AnchorX = 109
  end
  object e_hospital_cd: THisButtonEdit
    Left = 109
    Top = 17
    HISProperties.DataSource = dm_master.ds_cmp
    HISProperties.Lookup = e_hospital
    HISProperties.FieldsName = 'pb_cmp_cd;pb_cmp_des'
    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3650#3619#3591#3614#3618#3634#3610#3634#3621'"'
    HISProperties.FieldsEngCaption = '"Code";"Hospital"'
    HISProperties.ReturnValue = 'pb_cmp_cd'
    HISProperties.FieldsHeaderWidth = '80;300'
    HISProperties.DropDownWidth = 395
    HISProperties.DropDownHeight = 195
    HISProperties.PrimaryKey = 'pb_cmp_cd'
    HISProperties.NextEnter = True
    HISProperties.LookupField = 'pb_cmp_des'
    HISProperties.DefaultSearch = 1
    Properties.Buttons = <
      item
        Default = True
      end>
    Properties.CharCase = ecUpperCase
    Properties.ClickKey = 40
    StyleFocused.Color = 15263999
    TabOrder = 0
    Width = 55
  end
  object e_hospital: TcxTextEdit
    Left = 165
    Top = 17
    Enabled = False
    Style.TextColor = clWindowText
    StyleDisabled.Color = 16444124
    StyleDisabled.TextColor = clBlack
    TabOrder = 19
    Width = 155
  end
  object mm_memo: TcxMemo
    Left = 108
    Top = 215
    Lines.Strings = (
      'mm_memo')
    TabOrder = 20
    Height = 88
    Width = 212
  end
  object cxLabel7: TcxLabel
    Left = 27
    Top = 216
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'Memo :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 82
    AnchorX = 109
  end
  object AN: TcxLabel
    Left = 51
    Top = 43
    RepositoryItem = cxEditRepository1Label1
    AutoSize = False
    Caption = 'AN :'
    Properties.Alignment.Horz = taLeftJustify
    Transparent = True
    Height = 17
    Width = 58
    AnchorX = 109
  end
  object eAN: TcxTextEdit
    Left = 109
    Top = 42
    TabOrder = 23
    Width = 121
  end
  object cxEditRepository1: TcxEditRepository
    Left = 245
    Top = 107
    object cxEditRepository1Label1: TcxEditRepositoryLabel
      Properties.Alignment.Horz = taRightJustify
    end
    object cxEditRepository1LookupComboBoxItemTypeId: TcxEditRepositoryLookupComboBoxItem
      Properties.KeyFieldNames = 'typeid'
      Properties.ListColumns = <
        item
          Caption = 'Description'
          Width = 300
          FieldName = 'description'
        end>
      Properties.ListSource = frmIPDCardScanPicture.ds_typeid
    end
  end
  object cds_pictures: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'roworder'
        DataType = ftLargeint
      end
      item
        Name = 'TypeId'
        DataType = ftInteger
      end
      item
        Name = 'VisitNumber'
        DataType = ftInteger
      end
      item
        Name = 'VisitDate'
        DataType = ftDate
      end
      item
        Name = 'AssignNumber'
        DataType = ftInteger
      end
      item
        Name = 'AssignDate'
        DataType = ftDate
      end
      item
        Name = 'CompanyCode'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'LocalHN'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'HospitalNumber'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'AdmisionNumber'
        DataType = ftString
        Size = 20
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 271
    Top = 26
  end
end
