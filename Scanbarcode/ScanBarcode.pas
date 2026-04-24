unit ScanBarcode;

interface

uses
  SysUtils,
  ZBar,
  magick_wand,
  Classes,
  ImageMagick,
  Generics.Collections;

{type
  TBarCode = class(TObject)
  private
    FBarCodeType: string;
    FBarCode: string;
    procedure SetBarCode(const Value: string);
    procedure SetBarCodeType(const Value: string);
  published
    property BarCodeType: string read FBarCodeType write SetBarCodeType;
    property BarCode: string read FBarCode write SetBarCode;
  public
    constructor Create(ABarCodeType, ABarCode : string); overload;
  end;}
//type
  //TScanImage = class(TComponent)
  //end;

//function scan_image (filename : PAnsiChar) : TStringList;

//function dump_error(wand : PMagickWand): integer;
{var
  notfound : integer = 0;
  exit_code : integer = 0;
  num_images :integer = 0;
  num_symbols : integer = 0;
  xmllvl : integer = 0;
  xmlbuf : PAnsichar = nil;
  xmlbuflen : Cardinal = 0;
  processor : zbar_processor_t = nil;}
var
  processor : zbar_processor_t;

function scan_image(filename : PAnsiChar) : TStringList;
function dump_error(wand : PMagickWand): integer;
function scan_image_from_stream (FileStream : TMemoryStream): TStringList;

implementation

Function dump_error(wand : PMagickWand):integer;
const
  sevdesc: array[0..2] of AnsiString = ('WARNING', 'ERROR', 'FATAL');
var
  desc: PAnsiChar;
  severity: ExceptionType;
  exit_code: integer;
begin
    desc := MagickGetException(wand, @severity);
    if(severity >= FatalErrorException) then
        exit_code := 2
    else if(severity >= ErrorException) then
        exit_code := 1
    else
        exit_code := 0;
    //writeln(format('%s: %s', [sevdesc[exit_code], desc]));
    MagickRelinquishMemory(desc);
    result:=exit_code;
end;

Function scan_image (filename : PAnsiChar): TStringList;
type
  cuint32 = LongWord;
type
  size_t = cuint32;

var
  found : integer;
  images : PMagickWand;
  //seq, n : cardinal;
  seq, n : integer;
  zimage: zbar_image_t;
  width           : integer;
  height          : integer;
  bloblen         : size_t;
  blob            : PByte;
  sym: zbar_symbol_t;
  typ: zbar_symbol_type_t;
  len : integer;
  {notfound : integer;
  exit_code : integer;
  num_images :integer;
  num_symbols : integer;
  xmllvl : integer;
  xmlbuf : PAnsichar;
  xmlbuflen : Cardinal;
  processor : zbar_processor_t;}
begin
    found := 0;
//    notfound := 0;
//  exit_code := 0;
//  num_images := 0;
//  num_symbols := 0;
//  xmllvl := 0;
//  xmlbuf := nil;
///  xmlbuflen := 0;
//  processor := nil;

    //if(exit_code = 3) then
    //    result:=-1;
    //exit_code := 0;
    //images := nil;
    //sym := nil;
    //processor := nil;
    //if ()
    //processor := zbar_processor_create(0);
    //Assert(Assigned(processor), 'zbar-processor');
    //if zbar_processor_init(processor, nil, 1)=1 then
    //begin
    //  zbar_processor_error_spew(processor, 0);
    //end;

    images := NewMagickWand();
    //MagickReadImage(images, filename);
    if  ((MagickReadImage(images, filename) = MagickFalse) and (dump_error(images)>0)) then
      result:=nil;
    {if(!MagickReadImage(images, filename) && dump_error(images))
        return(-1); }
    n := MagickGetNumberImages(images);
    //if(n=0) then
    //  result:=nil;

    result := TStringList.Create;

    for seq := 0 to n-1 do
    begin
    if((MagickSetImageIndex(images, seq) = MagickFalse) and (dump_error(images)>0)) then
      begin
        if result<>nil then
          FreeAndNil(result);
        result := nil;  
      end;

      zimage := nil;
      zimage := zbar_image_create;
      Assert(Assigned(zimage), 'zbar-image');
      zbar_image_set_format(zimage, 'Y800');
      width := MagickGetImageWidth(images);
      height := MagickGetImageHeight(images);
      zbar_image_set_size(zimage, width, height);
      //zbar_image_set_size(zimage, Width, Height);

      // extract grayscale image pixels
      // FIXME color!! ...preserve most color w/422P
      // (but only if it's a color image)
      bloblen := width * height;
      blob := GetMemory(bloblen);
      zbar_image_set_data(zimage, blob, bloblen, nil);

      if MagickGetImagePixels(images, 0, 0, width, height,'I', CharPixel, blob)= MagickFalse then
      begin
        if result<>nil then
          FreeAndNil(result);
        result := nil;
      end;

      {if(xmllvl = 1) then
      begin
        inc(xmllvl);
        writeln(Format('<source href="%s">', [filename]));
      end;}
      zbar_process_image(processor, zimage);
      // output result data
      sym := zbar_image_first_symbol(zimage);
      while Assigned(sym) do
      begin
        typ := zbar_symbol_get_type(sym);
        //len := zbar_symbol_get_data_length(sym);
        if typ = ZBAR_PARTIAL then
          continue;

        {if(xmllvl <= 0) then
        begin}
          //if xmllvl=0 then
          result.Add({zbar_get_symbol_name(typ)+':'+}String(AnsiString(zbar_symbol_get_data(sym))));
          {  write(Format('%s:', [zbar_get_symbol_name(typ)]));
            writeln(String(AnsiString(zbar_symbol_get_data(sym))));}
          {writeln(String(AnsiString(zbar_symbol_get_data(sym))))
        end;}
        { else
        begin
          if(xmllvl < 3) then
          begin
            inc(xmllvl);
            writeLN(Format('<index num="%u">', [seq]));
          end;
          zbar_symbol_xml(sym, xmlbuf, xmlbuflen);
          writeln(xmlbuf);
        end;}
        inc(found);
        //inc(num_symbols);
        sym := zbar_symbol_next(sym);
      end;


      {if(xmllvl > 2) then
      begin
        dec(xmllvl);
        writeLN('</index>');
      end;}

      //writetofile;
      zbar_image_destroy(zimage);
      //inc(num_images);
      if zbar_processor_is_visible(processor)=1 then
        zbar_processor_user_wait(processor, -1);
    end;

    {if(xmllvl > 1) then
    begin
      dec(xmllvl);
      writeLN('</source>');
    end;}

    //if found=0 then inc(notfound);
    //MagickSetFirstIterator(images);
    //MagickResetIterator(images);
    DestroyMagickWand(images);    
end;

Function scan_image_from_stream (FileStream : TMemoryStream) : TStringList;
type
  cuint32 = LongWord;
type
  size_t = cuint32;
var
  found : integer;
  images : PMagickWand;
  //seq, n : cardinal;
  seq, n : Integer;
  zimage: zbar_image_t;
  width           : integer;
  height          : integer;
  bloblen         : size_t;
  blob            : PByte;
  sym: zbar_symbol_t;
  typ: zbar_symbol_type_t;
  len : integer;
  //BarCode: TScanBarcode;
  //BarCodes: TList<TScanBarcode>;
  {notfound : integer;
  exit_code : integer;
  num_images :integer;
  num_symbols : integer;
  xmllvl : integer;
  xmlbuf : PAnsichar;
  xmlbuflen : Cardinal;
  processor : zbar_processor_t;}
begin
  {  found := 0;
    notfound := 0;
  exit_code := 0;
  num_images := 0;
  num_symbols := 0;
  xmllvl := 0;
  xmlbuf := nil;
  xmlbuflen := 0;
  processor := nil;}
    //if(exit_code = 3) then
    //    result:=-1;
    //BarCodes := TList<TScanBarcode>.Create;
    //sult := TDictionary<string, string>.Create;
    images := NewMagickWand();
    FileStream.Position := 0;
    //MagickReadImageBlob(images, FileStream.Memory, FileStream.Size-1);
    if ((MagickReadImageBlob(images, FileStream.Memory, FileStream.Size)=MagickFalse) and (dump_error(images)>0)) then
    begin
      result := nil;
      exit;
    end;
      //result := BarCodes;
    {if(!MagickReadImage(images, filename) && dump_error(images))
        return(-1); }
    n := MagickGetNumberImages(images);
    {processor := zbar_processor_create(0);
    Assert(Assigned(processor), 'zbar-processor');
    if zbar_processor_init(processor, nil, 1)=1 then
    begin
      zbar_processor_error_spew(processor, 0);
    end;}

    result := TStringList.Create;

    for seq := 0 to n-1 do
    begin

      if((MagickSetImageIndex(images, seq) = MagickFalse) and (dump_error(images)>0)) then
      begin
        //if BarCodes<>nil then
        //begin
        //  FreeAndNil(BarCodes);
        //end;
        //result := BarCodes;
        exit;
      end;

      zimage := zbar_image_create;
      Assert(Assigned(zimage), 'zbar-image');
      zbar_image_set_format(zimage, 'Y800');

      width := MagickGetImageWidth(images);
      height := MagickGetImageHeight(images);
      zbar_image_set_size(zimage, width, height);
      //zbar_image_set_size(zimage, Width, Height);
      // extract grayscale image pixels
      // FIXME color!! ...preserve most color w/422P
      // (but only if it's a color image)
      bloblen := width * height;
      blob := GetMemory(bloblen);
      zbar_image_set_data(zimage, blob, bloblen, nil);

      if MagickGetImagePixels(images, 0, 0, width, height,'I', CharPixel, blob)= MagickFalse then
      begin
        if result<>nil then
          FreeAndNil(result);
        exit;
      end;

      {if(xmllvl = 1) then
      begin
        inc(xmllvl);
        writeln(Format('<source href="%s">', [filename]));
      end;}

      zbar_process_image(processor, zimage);

        // output result data
      sym := zbar_image_first_symbol(zimage);
      while Assigned(sym) do
      begin
        typ := zbar_symbol_get_type(sym);
        //len := zbar_symbol_get_data_length(sym);
        if typ = ZBAR_PARTIAL then
          continue;
        {if(xmllvl <= 0) then
        begin}
          //if xmllvl=0 then
          //BarCode := TScanBarcode.Create();
          //BarCode.BarCodeType := zbar_get_symbol_name(typ);
          //BarCode.BarCode := AnsiString(zbar_symbol_get_data(sym));
          //BarCodes.Add(BarCode);
          //result.Add(zbar_get_symbol_name(typ), String(AnsiString(zbar_symbol_get_data(sym))));
          result.Add({zbar_get_symbol_name(typ)+':'+}String(trim(AnsiString(zbar_symbol_get_data(sym)))));
          //result.Add({zbar_get_symbol_name(typ)+':'+}String(trim(AnsiString(zbar_symbol_get_data(sym)))));
          {  write(Format('%s:', [zbar_get_symbol_name(typ)]));
            writeln(String(AnsiString(zbar_symbol_get_data(sym))));}
          {writeln(String(AnsiString(zbar_symbol_get_data(sym))))
        end;}
        { else
        begin
          if(xmllvl < 3) then
          begin
            inc(xmllvl);
            writeLN(Format('<index num="%u">', [seq]));
          end;
          zbar_symbol_xml(sym, xmlbuf, xmlbuflen);
          writeln(xmlbuf);
        end;}
        inc(found);
        //inc(num_symbols);
        sym := zbar_symbol_next(sym);
      end;

      {if(xmllvl > 2) then
      begin
        dec(xmllvl);
        writeLN('</index>');
      end;}

      //writetofile;
      zbar_image_destroy(zimage);
      //inc(num_images);
      if zbar_processor_is_visible(processor)=1 then
        zbar_processor_user_wait(processor, -1);
    end;

    {if(xmllvl > 1) then
    begin
      dec(xmllvl);
      writeLN('</source>');
    end;}
    //result := BarCodes;
    //if found=0 then inc(notfound);
    DestroyMagickWand(images);
end;


{ TBarCode }

{constructor TBarCode.Create(ABarCodeType, ABarCode: string);
begin
  inherited Create;
  BarCodeType := ABarCodeType;
  BarCode := ABarCode;
end;

procedure TBarCode.SetBarCode(const Value: string);
begin
  if FBarCode<>Value then
  begin
    FBarCode := Value;
  end;
end;

procedure TBarCode.SetBarCodeType(const Value: string);
begin
  if FBarCodeType<>Value then
  begin
    FBarCodeType := Value;
  end;
end;}

end.
