object frmSelectPicturePrint: TfrmSelectPicturePrint
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = #3650#3611#3619#3649#3585#3619#3617#3585#3634#3619#3605#3633#3604#3616#3634#3614
  ClientHeight = 471
  ClientWidth = 722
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
  object Picture: TImage
    Left = 0
    Top = 0
    Width = 722
    Height = 469
    AutoSize = True
  end
  object Crop: TShape
    Left = 152
    Top = 33
    Width = 172
    Height = 224
    Brush.Style = bsClear
    Pen.Color = clRed
    Pen.Width = 2
    OnMouseDown = CropMouseDown
    OnMouseMove = CropMouseMove
    OnMouseUp = CropMouseUp
  end
  object CropLength: TShape
    Left = 318
    Top = 251
    Width = 10
    Height = 10
    Cursor = crSizeNWSE
    Pen.Color = clBlue
    Pen.Width = 2
    OnMouseDown = CropMouseDown
    OnMouseMove = CropLengthMouseMove
    OnMouseUp = CropMouseUp
  end
  object bSave: TButton
    Left = 285
    Top = 266
    Width = 40
    Height = 20
    Caption = #3605#3585#3621#3591
    TabOrder = 0
    OnClick = bSaveClick
  end
end
