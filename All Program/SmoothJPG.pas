unit SmoothJPG;

interface

uses
  Windows, SysUtils, Classes,Graphics, JPEG;

type
  tagRGBTRIPLE = record
    rgbtBlue: Byte;
    rgbtGreen: Byte;
    rgbtRed: Byte;
  end;
  TRGBTriple = tagRGBTRIPLE;
  TRGBArray = array[Word] of TRGBTriple;
  pRGBArray = ^TRGBArray;

procedure SmoothResize(Src, Dst: TBitmap);
function LoadJPEGPictureFile(Bitmap: TBitmap; FilePath, FileName: string): Boolean;
function SaveJPEGPictureFile(Bitmap: TBitmap; FilePath, FileName: string; Quality: Integer): Boolean;
procedure ResizeImage(FileName: string; MaxWidth: Integer);
function JPEGDimensions(Filename : string; var X, Y : Word) : boolean;
//function SmoothBitmap(OldBMP: TBitmap; division: word): TBitmap; overload;
function SmoothBitmap(OldBMP: TBitmap; Width: integer): TBitmap; overload;
//function SmoothJpeg(OldBMP: TBitmap; division: word): TJPEGImage; overload;
function SmoothJpeg(OldBMP: TBitmap; Width: integer): TJPEGImage; overload;
function Bitmap2Jpeg(BMP: TBitmap): TJPEGImage;
function SmoothResizeJpegFile2Jpeg(JpegFile: string; DefaultCutWidth: integer=500): TJPEGImage;
function SmoothResizeJpegMemoryStream2Jpeg(MS: TMemoryStream; DefaultCutWidth: integer=500): TJPEGImage;
function SmoothResizeBitmapFile2Jpeg(BitmapFile: string; DefaultCutWidth: integer=500): TJPEGImage;
function SmoothResizeBitmap2Jpeg(Bitmap: TBitmap; DefaultCutWidth: integer): TJPEGImage;

implementation

{function SmoothBitmapMemory(ms: TMemoryStream): TBitmap;
var
  TempBitmap: TBitmap;
begin
  TempBitmap := TBitmap.Create;
  ms.Position := 0;
  TempBitmap.LoadFromStream(ms);

end;}

{function SmoothBitmap(OldBMP: TBitmap; division: word): TBitmap;
begin
  result := TBitmap.Create;
  result.Width := OldBMP.Width div division;
  result.Height := OldBMP.Height div division;
  SmoothResize(OldBMP, result);
end;}

function SmoothResizeJpegFile2Jpeg(JpegFile: string; DefaultCutWidth: integer): TJPEGImage;
var
  Jpeg: TJPEGImage;
  Bitmap: TBitmap;
begin
  Jpeg := TJPEGImage.Create;
  Bitmap := TBitmap.Create;
  try
    Jpeg.LoadFromFile(JpegFile);
    Bitmap.Assign(Jpeg);
    Result := SmoothResizeBitmap2Jpeg(Bitmap, DefaultCutWidth);
  finally
    FreeAndNil(Jpeg);
    FreeAndNil(Bitmap);
  end;
end;

function SmoothResizeJpegMemoryStream2Jpeg(MS: TMemoryStream; DefaultCutWidth: integer): TJPEGImage;
var
  Jpeg: TJPEGImage;
  Bitmap: TBitmap;
begin
  Jpeg := TJPEGImage.Create;
  Bitmap := TBitmap.Create;
  try
    Jpeg.LoadFromStream(MS);
    Bitmap.Assign(Jpeg);
    Result := SmoothResizeBitmap2Jpeg(Bitmap, DefaultCutWidth);
  finally
    FreeAndNil(Jpeg);
    FreeAndNil(Bitmap);
  end;
end;

function SmoothResizeBitmap2Jpeg(Bitmap: TBitmap; DefaultCutWidth: integer): TJPEGImage;
begin
  if Bitmap.Width>DefaultCutWidth then
  begin
    Result := SmoothJpeg(Bitmap, DefaultCutWidth);
  end
  else
  begin
    Result := TJPEGImage.Create;
    Result.CompressionQuality := 80;
    Result.Performance := jpBestQuality;
    Result.Assign(Bitmap);
    Result.Compress;
  end;
end;

function SmoothResizeBitmapFile2Jpeg(BitmapFile: string; DefaultCutWidth: integer): TJPEGImage;
var
  Bitmap: TBitmap;
begin
  Bitmap := TBitmap.Create;
  try
    Bitmap.LoadFromFile(BitmapFile);
    Result := SmoothResizeBitmap2Jpeg(Bitmap, DefaultCutWidth);
  finally
    FreeandNil(Bitmap);
  end;
end;

function SmoothBitmap(OldBMP: TBitmap; Width: integer): TBitmap;
var
  divx: double;
begin
  result := TBitmap.Create;
  divx := OldBMP.Width/Width;
  result.Width := Width;
  result.Height := round(OldBMP.Height/divx);
  SmoothResize(OldBMP, result);
end;

{function SmoothJpeg(OldBMP: TBitmap; division: word): TJPEGImage;
var
  Sc: double;
begin
  Result := TJPEGImage.Create;
  Result.Assign(SmoothBitmap(OldBMP, division));
end;}

function Bitmap2Jpeg(BMP: TBitmap): TJPEGImage;
begin
  result := TJPEGImage.Create;
  result.Assign(BMP);
end;

function SmoothJpeg(OldBMP: TBitmap; Width: integer): TJPEGImage;
var
  temp: TBitmap;
begin
  Result := TJPEGImage.Create;
  temp := SmoothBitmap(OldBMP, Width);
  Result.Assign(temp);
  if temp<>nil then
    FreeAndNil(temp);
end;

procedure SmoothResize(Src, Dst: TBitmap);
var
  x, y: Integer;
  xP, yP: Integer;
  xP2, yP2: Integer;
  SrcLine1, SrcLine2: pRGBArray;
  t3: Integer;
  z, z2, iz2: Integer;
  DstLine: pRGBArray;
  DstGap: Integer;
  w1, w2, w3, w4: Integer;
begin
  Src.PixelFormat := pf24Bit;
  Dst.PixelFormat := pf24Bit;

  if (Src.Width = Dst.Width) and (Src.Height = Dst.Height) then
    Dst.Assign(Src)
  else
  begin
    DstLine := Dst.ScanLine[0];
    DstGap  := Integer(Dst.ScanLine[1]) - Integer(DstLine);

    xP2 := MulDiv(pred(Src.Width), $10000, Dst.Width);
    yP2 := MulDiv(pred(Src.Height), $10000, Dst.Height);
    yP  := 0;

    for y := 0 to pred(Dst.Height) do
    begin
      xP := 0;

      SrcLine1 := Src.ScanLine[yP shr 16];

      if (yP shr 16 < pred(Src.Height)) then
        SrcLine2 := Src.ScanLine[succ(yP shr 16)]
      else
        SrcLine2 := Src.ScanLine[yP shr 16];

      z2  := succ(yP and $FFFF);
      iz2 := succ((not yp) and $FFFF);
      for x := 0 to pred(Dst.Width) do
      begin
        t3 := xP shr 16;
        z  := xP and $FFFF;
        w2 := MulDiv(z, iz2, $10000);
        w1 := iz2 - w2;
        w4 := MulDiv(z, z2, $10000);
        w3 := z2 - w4;
        DstLine[x].rgbtRed := (SrcLine1[t3].rgbtRed * w1 +
          SrcLine1[t3 + 1].rgbtRed * w2 +
          SrcLine2[t3].rgbtRed * w3 + SrcLine2[t3 + 1].rgbtRed * w4) shr 16;
        DstLine[x].rgbtGreen :=
          (SrcLine1[t3].rgbtGreen * w1 + SrcLine1[t3 + 1].rgbtGreen * w2 +

          SrcLine2[t3].rgbtGreen * w3 + SrcLine2[t3 + 1].rgbtGreen * w4) shr 16;
        DstLine[x].rgbtBlue := (SrcLine1[t3].rgbtBlue * w1 +
          SrcLine1[t3 + 1].rgbtBlue * w2 +
          SrcLine2[t3].rgbtBlue * w3 +
          SrcLine2[t3 + 1].rgbtBlue * w4) shr 16;
        Inc(xP, xP2);
      end;
      Inc(yP, yP2);
      DstLine := pRGBArray(Integer(DstLine) + DstGap);
    end;
  end;
end;

function LoadJPEGPictureFile(Bitmap: TBitmap; FilePath, FileName: string): Boolean;
var
  JPEGImage: TJPEGImage;
begin
  if (FileName = '') then
    Result := False
  else
  begin
    try
      JPEGImage := TJPEGImage.Create;
      try  // to load the file but
        JPEGImage.LoadFromFile(FilePath + FileName);
        Bitmap.Assign(JPEGImage);
      finally
        JPEGImage.Free;
      end; {try}
    except
      Result := False;
    end;
  end;
end;


{---------------------------------------------------------------------------
-----------------------}


function SaveJPEGPictureFile(Bitmap: TBitmap; FilePath, FileName: string;
  Quality: Integer): Boolean;
begin
  Result := True;
  try
    if ForceDirectories(FilePath) then
    begin
      with TJPegImage.Create do
      begin
        try
          Assign(Bitmap);
          CompressionQuality := Quality;
          SaveToFile(FilePath + FileName);
        finally
          Free;
        end; {try}
      end; {with}
    end; {if}
  except
    raise;
    Result := False;
  end; {try}
end; {SaveJPEGPictureFile}


{---------------------------------------------------------------------------
-----------------------}


procedure ResizeImage(FileName: string; MaxWidth: Integer);
var
  OldBitmap: TBitmap;
  NewBitmap: TBitmap;
  aWidth: Integer;
begin
  OldBitmap := TBitmap.Create;
  try
    if LoadJPEGPictureFile(OldBitmap, ExtractFilePath(FileName),
      ExtractFileName(FileName)) then
    begin
      aWidth := OldBitmap.Width;
      if (OldBitmap.Width > MaxWidth) then
      begin
        aWidth    := MaxWidth;
        NewBitmap := TBitmap.Create;
        try
          NewBitmap.Width  := MaxWidth;
          NewBitmap.Height := MulDiv(MaxWidth, OldBitmap.Height, OldBitmap.Width);
          SmoothResize(OldBitmap, NewBitmap);
          RenameFile(FileName, ChangeFileExt(FileName, '.$$$'));
          if SaveJPEGPictureFile(NewBitmap, ExtractFilePath(FileName),
            ExtractFileName(FileName), 75) then
            DeleteFile(ChangeFileExt(FileName, '.$$$'))
          else
            RenameFile(ChangeFileExt(FileName, '.$$$'), FileName);
        finally
          NewBitmap.Free;
        end; {try}
      end; {if}
    end; {if}
  finally
    OldBitmap.Free;
  end; {try}
end;

function JPEGDimensions(Filename : string; var X, Y : Word) : boolean;
var
  SegmentPos : Integer;
  SOIcount : Integer;
  b : byte;
begin
  Result  := False;
  with TFileStream.Create(Filename, fmOpenRead or fmShareDenyNone) do
  begin
    try
      Position := 0;
      Read(X, 2);
      if (X <> $D8FF) then
        exit;
      SOIcount  := 0;
      Position  := 0;
      while (Position + 7 < Size) do
      begin
        Read(b, 1);
        if (b = $FF) then begin
          Read(b, 1);
          if (b = $D8) then
            inc(SOIcount);
          if (b = $DA) then
            break;
        end; {if}
      end; {while}
      if (b <> $DA) then
        exit;
      SegmentPos  := -1;
      Position    := 0;
      while (Position + 7 < Size) do
      begin
        Read(b, 1);
        if (b = $FF) then
        begin
          Read(b, 1);
          if (b in [$C0, $C1, $C2]) then
          begin
            SegmentPos  := Position;
            dec(SOIcount);
            if (SOIcount = 0) then
              break;
          end; {if}
        end; {if}
      end; {while}
      if (SegmentPos = -1) then
        exit;
      if (Position + 7 > Size) then
        exit;
      Position := SegmentPos + 3;
      Read(Y, 2);
      Read(X, 2);
      X := Swap(X);
      Y := Swap(Y);
      Result  := true;
    finally
      Free;
    end; {try}
  end; {with}
end; {JPEGDimensions}

end.