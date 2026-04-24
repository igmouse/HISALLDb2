unit ImageService;

interface
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, EnJpgGr, ExtCtrls, Types, InvokeRegistry, Rio,
  SOAPHTTPClient, Buttons, SOAPHTTPTrans, Jpeg, Zlib, ImageRegService, CommonKHS, cxImage;

type
  TRegService=(rsFace, rsFrontID, rsBackID);
  TPictureStatus = (psNotChange, psChange, psNotValue);

function SaveService(RegService: TRegService; HN: string; ms: TMemoryStream; MaxSize: integer=16384): boolean;
function GetService(RegService: TRegService; HN: string; Length: int64=16384): TMemoryStream;
function GetJPGService(RegService: TRegService; HN: string; Length: int64=16384): TJPEGImage;
procedure GetFaceImage(ShowImage: TcxImage; HN: string);

implementation

procedure GetFaceImage(ShowImage: TcxImage; HN: string);
var
  Jpg: TJPEGImage;
begin
  if ImageRegURL.Enable then
  begin
    Jpg := ImageService.GetJPGService(rsFace, HN);
    try
      if Jpg.Empty then
      begin
        ShowImage.Picture.Graphic := nil;
      end
      else
      begin
        ShowImage.Picture.Assign(Jpg);
      end;
    finally
      SysUtils.FreeAndNil(jpg);
    end;
  end;
end;

function SaveService(RegService: TRegService; HN: string; ms: TMemoryStream; MaxSize: integer): boolean;
var
  i, CurrentPosition, pos: integer;
  ByteDynArray: TByteDynArray;
  FileName: string;
begin
  try
    result := true;
    ms.Position := 0;
    for i := 1 to (ms.Size div MaxSize) do
    begin
      SetLength(ByteDynArray, MaxSize);
      CurrentPosition := ms.Position;
      ms.read(Pointer(ByteDynArray)^, MaxSize);
      case RegService of
        rsFace: GetIImageRegService.SaveFaceFilePart(ByteDynArray, CurrentPosition, MaxSize, ms.Size, HN);
        rsFrontID: GetIImageRegService.SaveBackIDFilePart(ByteDynArray, CurrentPosition, MaxSize, ms.Size, HN);
        rsBackID: GetIImageRegService.SaveFrontIDFilePart(ByteDynArray, CurrentPosition, MaxSize, ms.Size, HN);
      end;
    end;
    pos := ms.Size mod MaxSize;
    SetLength(ByteDynArray, pos);
    CurrentPosition := ms.Position;
    ms.read(Pointer(ByteDynArray)^, pos);
    case RegService of
        rsFace: GetIImageRegService.SaveFaceFilePart(ByteDynArray, CurrentPosition, pos, ms.Size, HN);
        rsFrontID: GetIImageRegService.SaveBackIDFilePart(ByteDynArray, CurrentPosition, pos, ms.Size, HN);
        rsBackID: GetIImageRegService.SaveFrontIDFilePart(ByteDynArray, CurrentPosition, pos, ms.Size, HN);
      end;
    ms.Position := 0;
  except
    result := false;
  end;
end;

function GetJPGService(RegService: TRegService; HN: string; Length: int64): TJPEGImage;
var
  ms: TMemoryStream;
begin
  result := TJPEGImage.Create;
  ms := GetService(RegService, HN, Length);
  try
    if ms=nil then
      exit;
    if ms.Size>5 then
    begin
      ms.Position := 0;
      result.LoadFromStream(ms);
    end;
  finally
    if ms<>nil then
      SysUtils.FreeAndNil(ms);
  end;
end;

function GetService(RegService: TRegService; HN: string; Length: int64): TMemoryStream;
var
  ImageSize: integer;
  ByteDynArray, A: TByteDynArray;
  b: Byte;
  i, pos : integer;
  ax: Int64;
  //count: Int64;
  Http: THTTPRIO;
begin
  try
    //Http := THTTPRIO.Create(nil);
    case RegService of
      rsFace: ImageSize := GetIImageRegService.GetFaceImageSize(HN);
      rsFrontID: ImageSize := GetIImageRegService.GetFrontIDImageSize(HN);
      rsBackID: ImageSize := GetIImageRegService.GetBackIDImageSize(HN);
    end;
    Result := nil;
    if ImageSize=0 then
      exit;
    SetLength(A, ImageSize);
    ax := 0;
    if ImageSize div Length > 0 then
    begin
      for I := 0 to (ImageSize div Length)-1 do
      begin
        SetLength(ByteDynArray, Length);
        case RegService of
          rsFace: ByteDynArray := GetIImageRegService.GetFacePartImage(HN, i*Length, Length);
          rsFrontID: ByteDynArray := GetIImageRegService.GetFrontIDPartImage(HN, i*Length, Length);
          rsBackID: ByteDynArray := GetIImageRegService.GetBackIDPartImage(HN, i*Length, Length);
        end;
        for b in ByteDynArray do
        begin
          A[ax] := b;
          inc(ax);
        end;
      end;
    end;
    if ax<ImageSize then
    begin
      if ax=0 then
        i := 0;
      //else
        //inc(i);
      pos := ImageSize mod Length;
      SetLength(ByteDynArray, pos);
      case RegService of
        rsFace: ByteDynArray := GetIImageRegService.GetFacePartImage(HN, i*Length, pos);
        rsFrontID: ByteDynArray := GetIImageRegService.GetFrontIDPartImage(HN, i*Length, pos);
        rsBackID: ByteDynArray := GetIImageRegService.GetBackIDPartImage(HN, i*Length, pos);
      end;
      for b in ByteDynArray do
      begin
        A[ax] := b;
        inc(ax);
      end;
    end;
    result := TMemoryStream.Create;
    result.SetSize(ImageSize);
    result.Write(Pointer(A)^, ImageSize);
    result.Position := 0;
  finally
    //FreeAndNil(Http);
  end;
end;

end.
