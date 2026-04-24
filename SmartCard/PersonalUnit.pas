unit PersonalUnit;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics,
Controls, MD_PCSC, StdCtrls, MD_Tools, MD_PCSCDef, ExtCtrls, jpeg, SmoothJPG;

type
  TPersonal = class(TObject)
  private
    FAmpPart: string;
    FAmphurName: string;
    FIssueDate: TDateTime;
    FBirthDate: TDateTime;
    FFirstNameEng: string;
    FTmbPart: string;
    FLastNameEng: string;
    FPrefixEng: string;
    FFirstNameThai: string;
    FMooPart: string;
    FPrefixThai: string;
    FProvinceName: string;
    FCardType: string;
    FLastNameThai: string;
    FRoad: String;
    FAddrPart: string;
    FSex: string;
    FCID: string;
    FChwPart: string;
    FTambolName: string;
    FExpireDate: TDateTime;
    FImageMemory: TMemoryStream;
    FAddress: string;
    FSoi: string;
    procedure SetAddrPart(const Value: string);
    procedure SetAmphurName(const Value: string);
    procedure SetAmpPart(const Value: string);
    procedure SetBirthDate(const Value: TDateTime);
    procedure SetCardType(const Value: string);
    procedure SetChwPart(const Value: string);
    procedure SetCID(const Value: string);
    procedure SetFirstNameThai(const Value: string);
    procedure SetFirstNameEng(const Value: string);
    procedure SetIssueDate(const Value: TDateTime);
    procedure SetLastNameEng(const Value: string);
    procedure SetLastNameThai(const Value: string);
    procedure SetMooPart(const Value: string);
    procedure SetPrefixThai(const Value: string);
    procedure SetPrefixEng(const Value: string);
    procedure SetProvinceName(const Value: string);
    procedure SetRoad(const Value: String);
    procedure SetSex(const Value: string);
    procedure SetTambolName(const Value: string);
    procedure SetTmbPart(const Value: string);
    procedure SetExpireDate(const Value: TDateTime);
    procedure SetImageMemory(const Value: TMemoryStream);
    procedure SetAddress(const Value: string);
    procedure SetSoi(const Value: string);
  public
    constructor Create;
    destructor Destroy; override;
    property CID: string read FCID write SetCID;
    property PrefixThai: string read FPrefixThai write SetPrefixThai;
    property FirstNameThai: string read FFirstNameThai write SetFirstNameThai;
    property LastNameThai: string read FLastNameThai write SetLastNameThai;
    property PrefixEng: string read FPrefixEng write SetPrefixEng;
    property FirstNameEng: string read FFirstNameEng write SetFirstNameEng;
    property LastNameEng: string read FLastNameEng write SetLastNameEng;
    property BirthDate: TDateTime read FBirthDate write SetBirthDate;
    property IssueDate: TDateTime read FIssueDate write SetIssueDate;
    property ExpireDate: TDateTime read FExpireDate write SetExpireDate;
    property AddrPart: string read FAddrPart write SetAddrPart;
    property Address: string read FAddress write SetAddress;
    property MooPart: string read FMooPart write SetMooPart;
    property TambolName: string read FTambolName write SetTambolName;
    property AmphurName: string read FAmphurName write SetAmphurName;
    property ProvinceName: string read FProvinceName write SetProvinceName;
    property TmbPart: string read FTmbPart write SetTmbPart;
    property AmpPart: string read FAmpPart write SetAmpPart;
    property ChwPart: string read FChwPart write SetChwPart;
    property Road: String read FRoad write SetRoad;
    property Sex: string read FSex write SetSex;
    property CardType: string read FCardType write SetCardType;
    property Soi: string read FSoi write SetSoi;
    property ImageMemory: TMemoryStream read FImageMemory write SetImageMemory;
  end;

//var
  //PCSC: TPCSC;

procedure CardInserted(Sender: TObject; ReaderName: string; ATR: TBytes);
function GetPersonal(PCSC: TPCSC; is_picture: boolean): TPersonal;
function GetStreamImageFormSC: TMemoryStream;
function GetColonString(st: string; i: integer): string;

implementation

function GetStreamImageFormSC: TMemoryStream;
var
  DataIn, DataOut: TBytes;
  SW12: Word;
  PCSCResult: DWORD;
  PCSCReader: TPCSCReader;
  //ImageMemory: TMemoryStream;
  ImageResultString, RequestImageCommand1, RequestImageCommand2: string;
  i, xof, xwd: integer;
  R: RawByteString;
  sp2, sp3, sp6, spx: string;
  SL: TStringList;
  PCSC: TPCSC;
begin
  //PCSC := TPCSC.Create;
  //PCSC.Start;
  try
    SL := PCSC.ReaderList;
    if SL.Count = 0 then
      exit;
    PCSCReader := TPCSCReader(PCSC.GetPCSCReader(SL[0]));
    if PCSCReader = nil then
      exit;
    PCSCResult := PCSCReader.Connect(SCARD_SHARE_EXCLUSIVE);
    if PCSCResult <> SCARD_S_SUCCESS then
      exit;
    DataIn := HexStringToBuffer('00a4040008a000000054480001');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    try
      result := TMemoryStream.Create;
      //result := TJPEGImage.Create;
      result.Clear;
      result.Position := 0;
      ImageResultString := '';
      for i := 0 to 20 do
      begin
        xof := i * 254 + 379;
        if i = 20 then
          xwd := 38
        else
          xwd := 254;
        sp2 := IntToHex(((xof shr 8) and $FF), 2);
        sp3 := IntToHex((xof and $FF), 2);
        sp6 := IntToHex((xwd and $FF), 2);
        spx := IntToHex((xwd and $FF), 2);
        RequestImageCommand1 := lowercase('80b0' + sp2 + sp3 + '0200' + sp6);
        RequestImageCommand2 := lowercase('00c00000' + spx);
        DataIn := HexStringToBuffer(RequestImageCommand1);
        PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
        DataIn := HexStringToBuffer(RequestImageCommand2);
        PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
        SetLength(R, Length(DataOut));
        Move(DataOut[0], R[1], Length(DataOut));
        ImageResultString := ImageResultString + copy(R, 1, xwd);
      end;
      result.Position := 0;
      result.Write(ImageResultString[1], length(ImageResultString));
      result.Position := 0;
      //result := SmoothResizeJpegMemoryStream2Jpeg(ImageMemory);
    finally
      SL.free;
      //ImageMemory.Free;
      //PCSCReader.Disconnect;
      //PCSCReader.Free;
    end;
  finally
    //PCSC.Free;
  end;
end;

function GetPersonal(PCSC: TPCSC; is_picture: boolean): TPersonal;
var
  PCSCReader: TPCSCReader;
  SL: TStringList;
  PCSCResult: DWORD;
  DataIn, DataOut: TBytes;
  SW12: Word;
  i, xof, xwd: integer;
  sp2, sp3, sp6, spx: string;
  RequestImageCommand1, RequestImageCommand2: string;
  MS: TMemoryStream;
  R: RawByteString;
  ImageResultString: RawByteString;
  J: TJPEGImage;
  Personal : TPersonal;
  temp, s: string;
  SS: TStringList;
  //PCSC: TPCSC;
begin
  try
    //PCSC.Start;
    SL := PCSC.ReaderList;

    if SL.Count = 0 then
      exit;
    PCSCReader := TPCSCReader(PCSC.GetPCSCReader(SL[0]));
    if PCSCReader = nil then
      exit;
    //PCSCResult := PCSCReader.Connect(SCARD_SHARE_DIRECT);
    PCSCResult := PCSCReader.Connect(SCARD_SHARE_SHARED);
    if PCSCResult <> SCARD_S_SUCCESS then
      exit;
    DataIn := HexStringToBuffer('00a4040008a000000054480001');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    DataIn := HexStringToBuffer('80b0000402000d');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    DataIn := HexStringToBuffer('00c000000d');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    Personal := TPersonal.Create;
    if length(DataOut) > 0 then
    begin
      //Memo1.Lines.Add('ID: ' + TEncoding.Default.GetString(DataOut));
      Personal.CID := TEncoding.Default.GetString(DataOut);
      //Memo1.Lines.Add('ID: ' + Personal.CID);
    end;

    DataIn := HexStringToBuffer('80b000110200d1');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    DataIn := HexStringToBuffer('00c00000d1');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    if length(DataOut) > 0 then
    begin
      //Memo1.Lines.Add('DATA: ' + TEncoding.Default.GetString(DataOut));
      temp := TEncoding.Default.GetString(DataOut);
      temp := StringReplace(temp, ' ', '#', [rfreplaceall]);
      while pos('##', temp) > 0 do
        temp := StringReplace(temp, '##', '#', [rfreplaceall]);
      temp := StringReplace(temp, '#', ':', [rfreplaceall]);
      Personal.PrefixThai := GetColonString(temp, 1);
      Personal.FirstNameThai := GetColonString(temp, 2);
      Personal.LastNameThai := GetColonString(temp, 3);
      Personal.PrefixEng := GetColonString(temp, 4);
      Personal.FirstNameEng := GetColonString(temp, 5);
      Personal.LastNameEng := GetColonString(temp, 6);
      try
        Personal.birthdate := EncodeDate(strtoint(copy(GetColonString(temp, 7), 1, 4))-543,
                                strtoint(copy(GetColonString(temp, 7), 5, 2)),
                                strtoint(copy(GetColonString(temp, 7), 7, 2)));
      except

      end;
      Personal.sex := Copy(GetColonString(temp, 7), 9, 1);
    end;

    DataIn := HexStringToBuffer('80b01579020064');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    DataIn := HexStringToBuffer('00c0000064');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    if length(DataOut) > 0 then
    begin
      //Memo1.Lines.Add('DATA: ' + TEncoding.Default.GetString(DataOut));
      temp := TEncoding.Default.GetString(DataOut);
      temp := trim(temp);
      SS := TStringList.Create;
      try
        if pos('¡ÃØ§à·¾ÁËÒ¹¤Ã', temp) > 0 then
        begin
          s := StringReplace(temp, '#', ' ', [rfreplaceall]);
          if Pos('á¢Ç§', s)>0 then
          begin
            Personal.Address := trim(copy(s, 1, Pos('á¢Ç§', s)-1));
          end;
          SS.Delimiter := '#';
          SS.DelimitedText := temp;
          for I := 0 to SS.Count - 1 do
          begin
            if trim(SS[i])<>'' then
            begin
              if copy(trim(SS[i]), 1, 3)='«ÍÂ' then
              begin
                Personal.Soi := trim(StringReplace(trim(SS[i]), '«ÍÂ', '', [rfreplaceall]));
              end;
              if copy(trim(SS[i]), 1, 3)='¶¹¹' then
              begin
                Personal.Road := trim(StringReplace(trim(SS[i]), '¶¹¹', '', [rfreplaceall]));
              end;
              if copy(trim(SS[i]), 1, 4)='á¢Ç§' then
              begin
                Personal.TambolName := trim(StringReplace(trim(SS[i]), 'á¢Ç§', '', [rfreplaceall]));
              end;
              if copy(trim(SS[i]), 1, 3)='à¢µ' then
              begin
                Personal.AmphurName := trim(StringReplace(trim(SS[i]), 'à¢µ', '', [rfreplaceall]));
              end;
            end;
          end;
          Personal.ProvinceName := trim(StringReplace(trim(SS[SS.Count-1]), '¨Ñ§ËÇÑ´', '', [rfreplaceall]));
        end
        else
        begin
          s := StringReplace(temp, '#', ' ', [rfreplaceall]);

          if Pos('µÓºÅ', s)>0 then
          begin
            Personal.Address := trim(copy(s, 1, Pos('µÓºÅ', s)-1));
          end;

          SS.Delimiter := '#';
          SS.DelimitedText := temp;
          for I := 0 to SS.Count - 1 do
          begin
            if trim(SS[i])<>'' then
            begin
              if copy(trim(SS[i]), 1, 3)='«ÍÂ' then
              begin
                Personal.Soi := trim(StringReplace(trim(SS[i]), '«ÍÂ', '', [rfreplaceall]));
              end;
              if copy(trim(SS[i]), 1, 3)='¶¹¹' then
              begin
                Personal.Road := trim(StringReplace(trim(SS[i]), '¶¹¹', '', [rfreplaceall]));
              end;
              if copy(trim(SS[i]), 1, 4)='µÓºÅ' then
              begin
                Personal.TambolName := trim(StringReplace(trim(SS[i]), 'µÓºÅ', '', [rfreplaceall]));
              end;
              if copy(trim(SS[i]), 1, 5)='ÍÓàÀÍ' then
              begin
                s := trim(StringReplace(trim(SS[i]), 'ÍÓàÀÍàÁ×Í§', '', [rfreplaceall]));
                if s=trim(SS[i]) then
                begin
                  Personal.AmphurName := trim(StringReplace(trim(SS[i]), 'ÍÓàÀÍ', '', [rfreplaceall]));
                end
                else
                begin
                  Personal.AmphurName := 'àÁ×Í§';
                end;
              end;
            end;
          end;
          Personal.ProvinceName := trim(StringReplace(trim(SS[SS.Count-1]), '¨Ñ§ËÇÑ´', '', [rfreplaceall]));
        end;
      
      finally
        SS.Free;
      end;
      {s := Copy(temp, 1, pos('####', temp));
      Personal.Address := StringReplace(s, '#', ' ', [rfreplaceall]);

      //temp := StringReplace(temp, ' ', '#', [rfreplaceall]);
      while pos('##', temp) > 0 do
        temp := StringReplace(temp, '##', '#', [rfreplaceall]);

      temp := StringReplace(temp, '#', ':', [rfreplaceall]);
      Personal.AddrPart := GetColonString(temp, 1);

      if pos('ËÁÙè·Õè', GetColonString(temp,2))>0 then
      begin
         temp:=stringreplace(temp,'ËÁÙè·Õè','',[rfreplaceall]);
         Personal.MooPart := GetColonString(temp, 2);
      end;
      if pos('¶¹¹',GetColonString(temp,2))>0 then
      begin
        Personal.Road:=GetColonString(temp,2)
      end;

      if pos('µÓºÅ',temp)>0 then
      begin
        temp := copy(temp, pos('µÓºÅ', temp), length(temp));
        Personal.TambolName := getcolonstring(temp, 1);
        Personal.AmphurName := getcolonstring(temp, 2);
        Personal.ProvinceName := getcolonstring(temp, 3);
      end;}
    end;

    DataIn := HexStringToBuffer('80b00167020012');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    DataIn := HexStringToBuffer('00c0000012');
    PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
    if length(DataOut) > 0 then
    begin
      //Memo1.Lines.Add('DATA: ' + TEncoding.Default.GetString(DataOut));
      temp := TEncoding.Default.GetString(DataOut);
      s := copy(temp, 1, 8);
      try
        Personal.IssueDate := EncodeDate(strtoint(copy(s, 1, 4)) - 543,
          strtoint(copy(s, 5, 2)),
          strtoint(copy(s, 7, 2)));
      except
      end;
      s := copy(temp, 9, 8);
      try
        Personal.expiredate := encodedate(strtoint(copy(s, 1, 4)) - 543,
          strtoint(copy(s, 5, 2)),
          strtoint(copy(s, 7, 2)));
      except
      end;
      Personal.cardtype := copy(temp, 17, 2);
    end;

    //MS := TMemoryStream.Create;
    //MS.Position := 0;
    if is_picture then
    begin
      Personal.ImageMemory.Clear;
      Personal.ImageMemory.Position := 0;
      ImageResultString := '';
      for i := 0 to 20 do
      begin
        xof := i * 254 + 379;
        if i = 20 then
          xwd := 38
        else
          xwd := 254;

        sp2 := IntToHex(((xof shr 8) and $FF), 2);
        sp3 := IntToHex((xof and $FF), 2);
        sp6 := IntToHex((xwd and $FF), 2);
        spx := IntToHex((xwd and $FF), 2);
        //RequestImageCommand1 := '80b000040200de';
        RequestImageCommand1 := lowercase('80b0' + sp2 + sp3 + '0200' + sp6);
        RequestImageCommand2 := lowercase('00c00000' + spx);
        DataIn := HexStringToBuffer(RequestImageCommand1);
        PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
        DataIn := HexStringToBuffer(RequestImageCommand2);
        PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
        SetLength(R, Length(DataOut));
        Move(DataOut[0], R[1], Length(DataOut));
        ImageResultString := ImageResultString + copy(R, 1, xwd);
      end;
      //MS.Position := 0;
      Personal.ImageMemory.Position := 0;
      Personal.ImageMemory.Write(ImageResultString[1], length(ImageResultString));
      Personal.ImageMemory.Position := 0;
    end;
  finally
    //PCSC.Free;
    //PCSCReader.Free;
  end;
  result := Personal;
end;

function GetColonString(st: string; i: integer): string;
var
  s: array[1..10] of string;
  j, t, sc: integer;
  sm: string;
begin
  result := ' ';
  if length(st) = 0 then
    exit;
  if (i > 10) then
    exit;
  if length(st) <= i then
    exit;
  for j := 1 to 10 do
    s[j] := ' ';
  sc := 0;
  for t := 1 to length(st) do
    if st[t] = ':' then
      inc(sc);
  if sc < i - 1 then
    exit;

  t := 1;
  if pos(':', st) = 1 then
    delete(st, 1, 1);
  if pos(':', st) > 0 then
    repeat
      s[t] := copy(st, 1, pos(':', st) - 1);
      delete(st, 1, pos(':', st));
      inc(t);
    until pos(':', st) = 0;
  s[t] := st;
  result := trim(s[i]);
end;


{ TPersonal }

constructor TPersonal.Create;
begin
  ImageMemory := TMemoryStream.Create;
end;

destructor TPersonal.Destroy;
begin
  ImageMemory.Free;
  inherited;
end;

procedure TPersonal.SetAddress(const Value: string);
begin
  FAddress := Value;
end;

procedure TPersonal.SetAddrPart(const Value: string);
begin
  FAddrPart := Value;
end;

procedure TPersonal.SetAmphurName(const Value: string);
begin
  FAmphurName := Value;
end;

procedure TPersonal.SetAmpPart(const Value: string);
begin
  FAmpPart := Value;
end;

procedure TPersonal.SetBirthDate(const Value: TDateTime);
begin
  FBirthDate := Value;
end;

procedure TPersonal.SetCardType(const Value: string);
begin
  FCardType := Value;
end;

procedure TPersonal.SetChwPart(const Value: string);
begin
  FChwPart := Value;
end;

procedure TPersonal.SetCID(const Value: string);
begin
  FCID := Value;
end;

procedure TPersonal.SetExpireDate(const Value: TDateTime);
begin
  FExpireDate := Value;
end;

procedure TPersonal.SetFirstNameThai(const Value: string);
begin
  FFirstNameThai := Value;
end;

procedure TPersonal.SetFirstNameEng(const Value: string);
begin
  FFirstNameEng := Value;
end;

procedure TPersonal.SetImageMemory(const Value: TMemoryStream);
begin
  FImageMemory := Value;
end;

procedure TPersonal.SetIssueDate(const Value: TDateTime);
begin
  FIssueDate := Value;
end;

procedure TPersonal.SetLastNameEng(const Value: string);
begin
  FLastNameEng := Value;
end;

procedure TPersonal.SetLastNameThai(const Value: string);
begin
  FLastNameThai := Value;
end;

procedure TPersonal.SetMooPart(const Value: string);
begin
  FMooPart := Value;
end;

procedure TPersonal.SetPrefixThai(const Value: string);
begin
  FPrefixThai := Value;
end;

procedure TPersonal.SetPrefixEng(const Value: string);
begin
  FPrefixEng := Value;
end;

procedure TPersonal.SetProvinceName(const Value: string);
begin
  FProvinceName := Value;
end;

procedure TPersonal.SetRoad(const Value: String);
begin
  FRoad := Value;
end;

procedure TPersonal.SetSex(const Value: string);
begin
  FSex := Value;
end;

procedure TPersonal.SetSoi(const Value: string);
begin
  FSoi := Value;
end;

procedure TPersonal.SetTambolName(const Value: string);
begin
  FTambolName := Value;
end;

procedure TPersonal.SetTmbPart(const Value: string);
begin
  FTmbPart := Value;
end;

procedure CardInserted(Sender: TObject; ReaderName: string; ATR: TBytes);
begin

end;

//initialization
  //PCSC := TPCSC.Create;
  //PCSC.OnCardInserted := CardInserted;
  //PCSC.Start;
//finalization
  //PCSC.OnCardInserted := nil;
  //PCSC.Free;

end.
