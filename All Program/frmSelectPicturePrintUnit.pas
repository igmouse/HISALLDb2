unit frmSelectPicturePrintUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls;

type
  TfrmSelectPicturePrint = class(TForm)
    Picture: TImage;
    Crop: TShape;
    CropLength: TShape;
    bSave: TButton;
    procedure CropMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CropMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CropMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure CropLengthMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure bSaveClick(Sender: TObject);
  private
    { Private declarations }
    FImageString: string;
    FCropDrag: boolean;
    OffSetX, OffSetY: integer;
    constructor Create(AOwner: TComponent; Bitmap: TBitmap; ImageString: string);
    procedure SetImageString(const Value: string);
    procedure SetCropDrag(const Value: boolean);
    procedure CropBitmap(InBitmap, OutBitMap : TBitmap; X, Y, W, H :Integer);
  public
    { Public declarations }
    property ImageString: string read FImageString write SetImageString;
    property CropDrag: boolean read FCropDrag write SetCropDrag;
  end;

var
  frmSelectPicturePrint: TfrmSelectPicturePrint;

function SelectPicture(AOwner: TComponent; Bitmap: TBitmap; ImageString: string): integer;

implementation

{$R *.dfm}

{ TfrmSelectPicturePrint }

function SelectPicture(AOwner: TComponent; Bitmap: TBitmap; ImageString: string): integer;
begin
  frmSelectPicturePrint := TfrmSelectPicturePrint.Create(AOwner, Bitmap, ImageString);
  try
    result := 0;
    if (frmSelectPicturePrint.ShowModal=id_ok) then
    begin
      result := 1;
    end;
  finally
    FreeAndNil(frmSelectPicturePrint);
  end;
end;

procedure TfrmSelectPicturePrint.CropBitmap(InBitmap, OutBitMap : TBitmap; X, Y, W, H :Integer);
begin
  OutBitMap.PixelFormat := InBitmap.PixelFormat;
  OutBitMap.Width  := W;
  OutBitMap.Height := H;
  BitBlt(OutBitMap.Canvas.Handle, 0, 0, W, H, InBitmap.Canvas.Handle, X, Y, SRCCOPY);
end;

procedure TfrmSelectPicturePrint.bSaveClick(Sender: TObject);
var
  R1: TRect;
  bit: TBitmap;
  //Bit: TImage;
begin
  bit := TBitmap.Create;
  try
    R1 := Crop.BoundsRect;
    R1 := Rect(R1.Left+Picture.Left, R1.top+Picture.Top,
        R1.Right+Picture.Left, R1.Bottom+Picture.Top);
    CropBitmap(Picture.Picture.Bitmap,
      bit,
      R1.Left,
      R1.Top,
      R1.Right-R1.Left,
      R1.Bottom-R1.Top);
    bit.SaveToFile(ImageString);
  finally
    bit.Free;
    ModalResult := id_ok;
  end;
end;

constructor TfrmSelectPicturePrint.Create(AOwner: TComponent; Bitmap: TBitmap; ImageString: string);
begin
  inherited Create(AOwner);
  Picture.Picture.Bitmap.Assign(Bitmap);
  Picture.Width := Bitmap.Width;
  Picture.Height := Bitmap.Height;
  self.ImageString := ImageString;
  //self.

  //Picture.Width;
  Width := Picture.Picture.Width+20;
  //Screen.WorkAreaWidth := Picture.Picture.Width;
  //Screen.WorkAreaHeight := Picture.Picture.Height;
  Height := Picture.Picture.Height+40;
end;

procedure TfrmSelectPicturePrint.CropLengthMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  if CropDrag then
  begin
    TShape(Sender).Left := TShape(Sender).Left+X-OffSetX;
    TShape(Sender).Top := TShape(Sender).Top+Y-OffSetY;
    Crop.Width := TShape(Sender).Left-Crop.Left+(TShape(Sender).Width div 2);
    Crop.Height := round((TShape(Sender).Left-Crop.Left+(TShape(Sender).Width div 2))*(4/3));
    //Crop.Height := TShape(Sender).Top-Crop.Top+(TShape(Sender).Height div 2);
    bSave.Left := Crop.Left+X-OffSetX+Crop.Width-bSave.Width;
    bSave.Top := Crop.Top+X-OffSetX+Crop.Height-bSave.Height+30;
  end;
end;

procedure TfrmSelectPicturePrint.CropMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button in [mbLeft] then
  begin
    OffSetX := X;
    OffSetY := Y;
    CropDrag := true;
  end;
end;

procedure TfrmSelectPicturePrint.CropMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  if CropDrag then
  begin
    TShape(Sender).Left := TShape(Sender).Left+X-OffSetX;
    TShape(Sender).Top := TShape(Sender).Top+Y-OffSetY;
    CropLength.Left := TShape(Sender).Left+TShape(Sender).Width-(CropLength.Width div 2);
    CropLength.Top := TShape(Sender).Top+TShape(Sender).Height-(CropLength.Height div 2);
    {if Picture.Height>(TShape(Sender).Top+Y-OffSetY) then
    begin
      TShape(Sender).Left := TShape(Sender).Left+X-OffSetX;
      TShape(Sender).Top := TShape(Sender).Top+Y-OffSetY;
      CropLength.Left := TShape(Sender).Left+TShape(Sender).Width-(CropLength.Width div 2);
      CropLength.Top := TShape(Sender).Top+TShape(Sender).Height-(CropLength.Height div 2);
    end;}
    //if bSave.Top+bSave.Height<=Picture.Height then
    //begin
    bSave.Left := TShape(Sender).Left+X-OffSetX+TShape(Sender).Width-bSave.Width;
    bSave.Top := TShape(Sender).Top+X-OffSetX+TShape(Sender).Height-bSave.Height+30;
    //end;
  end;
end;

procedure TfrmSelectPicturePrint.CropMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if CropDrag then
  begin
    CropDrag := false;
  end;
end;

procedure TfrmSelectPicturePrint.SetCropDrag(const Value: boolean);
begin
  FCropDrag := Value;
end;

procedure TfrmSelectPicturePrint.SetImageString(const Value: string);
begin
  FImageString := Value;
end;

end.
