unit dmPictureUnit;

interface

uses
  SysUtils, Classes, IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdExplicitTLSClientServerBase, IdFTP, Dialogs, Jpeg, Graphics, EnJpgGr,
  IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL,
  clTcpClient, clFTP, clFTPUtils, clUtils, Generics.Collections, PictureUnit;

type
  TPictureStatus = (psNotChange, psChange, psNotValue);

  TdmPicture = class(TDataModule)
    clFTP: TclFtp;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
    procedure clFtpDirectoryListing(Sender: TObject; AFileInfo: TclFtpFileInfo;
      const Source: string);
    procedure clFtpClose(Sender: TObject);
  private
    { Private declarations }
    FServerHost: string;
    FPort: integer;
    FPassword: string;
    FUserName: string;
    FFileDirectory: TStringList;
    procedure SetServerHost(const Value: string);
    procedure SetPort(const Value: integer);
    procedure SetPassword(const Value: string);
    procedure SetUserName(const Value: string);
    function GetFolderHN(ACompany, AHN: string): string;
    function GetFolderAR(AHN, AARCODE: string): string;
    function CreatePath(Path: string): boolean;
    function CreatePathFTP(Path: string): boolean;
  public
    { Public declarations }
    //constructor Create(AOwner: TComponent; AServerHost: string; APort: integer;
    //  AUserName, APassword: string);
    property ServerHost: string read FServerHost write SetServerHost;
    property Port: integer read FPort write SetPort;
    property UserName: string read FUserName write SetUserName;
    property Password: string read FPassword write SetPassword;
    function Open: boolean;
    procedure Close;
    function GetFace(ACompany, AHN: string; var AStatus: TPictureStatus)
      : TJpegImage;
    function SetFace(ACompany, AHN: string; Jpeg: TJpegImage): boolean;
    function GetFront(ACompany, AHN: string; var AStatus: TPictureStatus)
      : TJpegImage;
    function SetFront(ACompany, AHN: string; Jpeg: TJpegImage): boolean;
    function GetBack(ACompany, AHN: string; var AStatus: TPictureStatus)
      : TJpegImage;
    function SetBack(ACompany, AHN: string; Jpeg: TJpegImage): boolean;
    // function GetInsurance(ACompany, AHN: string): TList<>;
    function SetInsurance(ACompany, AHN, AARCODE: string; RS: TList<TRecordStatus>)
      : boolean;
    function SetImageInsurance(ACompany, AHN, AARCODE: string; ms: TMemoryStream; FileName: string): boolean;
    function ListInsurances(UrlName: string): TList<TRecordStatus>;
    function ListImageInsurances(UlrName: string): TMemoryStream;
    function Get(AFile: string): TMemoryStream;
  end;

var
  dmPicture: TdmPicture;

implementation

{$R *.dfm}
{ TdmPicture }

procedure TdmPicture.clFtpClose(Sender: TObject);
begin
  if clFTP.Active then
    clFTP.Open;
end;

procedure TdmPicture.clFtpDirectoryListing(Sender: TObject;
  AFileInfo: TclFtpFileInfo; const Source: string);
const
  dirPrefix: array [boolean] of string = ('', '/');
begin
  FFileDirectory.Add(dirPrefix[AFileInfo.IsDirectory or AFileInfo.IsLink]
      + AFileInfo.FileName);
end;

procedure TdmPicture.Close;
begin
  {if idPictureFTP.Connected then
  begin
    idPictureFTP.Disconnect;
  end;}
  if clFTP.Active then
    clFTP.Close;
end;

{constructor TdmPicture.Create(AOwner: TComponent; AServerHost: string;
  APort: integer; AUserName, APassword: string);
begin
  //inherited Create(AOwner);
  //inherited Create;
  ServerHost := AServerHost;
  Port := APort;
  UserName := AUserName;
  Password := APassword;
end;}

function TdmPicture.CreatePath(Path: string): boolean;
var
  S: TStringList;
  I: integer;
begin
  S := TStringList.Create;
  S.Delimiter := '/';
  S.DelimitedText := Path;
  for I := 0 to S.Count - 1 do
  begin
    try
      try
        ///idPictureFTP.ChangeDir(S[I]);
      except
        ///idPictureFTP.MakeDir(S[I]);
      end;
      ///idPictureFTP.ChangeDir(S[I]);
    except

    end;
  end;
end;

function TdmPicture.CreatePathFTP(Path: string): boolean;
var
  S: TStringList;
  I: integer;
begin
  Open;
  clFTP.ChangeCurrentDir('/');
  S := TStringList.Create;
  S.Delimiter := '/';
  S.DelimitedText := Path;
  for I := 0 to S.Count - 1 do
  begin
    try
      try
        clFTP.ChangeCurrentDir(S[I]);
      except
        clFTP.MakeDir(S[I]);
        clFTP.ChangeCurrentDir(S[I]);
      end;
    except

    end;
  end;
end;

procedure TdmPicture.DataModuleCreate(Sender: TObject);
begin
  FFileDirectory := TStringList.Create;
end;

procedure TdmPicture.DataModuleDestroy(Sender: TObject);
begin
  FFileDirectory.Free;
end;

function TdmPicture.Get(AFile: string): TMemoryStream;
begin
  try
    result := TMemoryStream.Create;
    if clFTP.FileExists(AFile) then
    begin
      result.Position := 0;
      clFTP.GetFile(AFile, result);
      result.Position := 0;
      clFTP.Noop;
    end;
  finally
  end;
end;

function TdmPicture.GetBack(ACompany, AHN: string; var AStatus: TPictureStatus)
  : TJpegImage;
var
  Folder: string;
  Ms: TMemoryStream;
begin
  try
    Open;
    Folder := GetFolderHN(ACompany, AHN);
    try
      Ms := Get('/Pictures/' + Folder + '/ID/Back.jpg');
      result := TJpegImage.Create;
      if Ms.Size > 0 then
      begin
        result.LoadFromStream(Ms);
        AStatus := psNotChange;
      end;
    except
      AStatus := psNotValue;
    end;
  finally
    Ms.Clear;
    Ms.Free;
  end;
end;

function TdmPicture.GetFace(ACompany, AHN: string; var AStatus: TPictureStatus)
  : TJpegImage;
var
  Folder: string;
  Ms: TMemoryStream;
begin
  try
    Open;
    Folder := GetFolderHN(ACompany, AHN);
    try
      Ms := Get('/Pictures/' + Folder + '/Face/Face.jpg');
      result := TJpegImage.Create;
      if Ms.Size > 0 then
      begin
        result.LoadFromStream(Ms);
        AStatus := psNotChange;
      end;
    except
      AStatus := psNotValue;
    end;
  finally
    Ms.Clear;
    Ms.Free;
  end;
end;

function TdmPicture.GetFront(ACompany, AHN: string;
  var AStatus: TPictureStatus): TJpegImage;
var
  Folder: string;
  Ms: TMemoryStream;
begin
  try
    Open;
    Folder := GetFolderHN(ACompany, AHN);
    try
      Ms := Get('/Pictures/' + Folder + '/ID/Front.jpg');
      result := TJpegImage.Create;
      if Ms.Size > 0 then
      begin
        result.LoadFromStream(Ms);
        AStatus := psNotChange;
      end;
    except
      AStatus := psNotValue;
    end;
  finally
    Ms.Clear;
    Ms.Free;
  end;
end;

function TdmPicture.GetFolderAR(AHN, AARCODE: string): string;
begin
  result := '/Pictures/'+AHN+'/Insurances/'+AARCODE;
end;

function TdmPicture.GetFolderHN(ACompany, AHN: string): string;
begin
  result := AHN;
end;

function TdmPicture.Open: boolean;
begin
  try
    {if not idPictureFTP.Connected then
    begin
      idPictureFTP.Connect;
    end;}
    result := false;
    //if not clFTP.Active then
    clFTP.Close;
    if not clFTP.Active then
      clFTP.Open;
    result := true;
  except
    {on E: EIdFTPException do
    begin
      ShowMessage(E.Message);
    end;}
  end;
end;

function TdmPicture.SetBack(ACompany, AHN: string; Jpeg: TJpegImage): boolean;
var
  Folder: string;
  F: TMemoryStream;
begin
  Folder := GetFolderHN(ACompany, AHN);
  CreatePathFTP('/Pictures/'+Folder + '/ID');
  try
    F := TMemoryStream.Create;
    F.Position := 0;
    Jpeg.SaveToStream(F);
    F.Position := 0;
    clFTP.PutFile('Back.jpg', F);
    clFTP.ChangeCurrentDir('/Pictures/');
  finally
    F.Free;
  end;
end;

function TdmPicture.SetFace(ACompany, AHN: string; Jpeg: TJpegImage): boolean;
var
  Folder: string;
  F: TMemoryStream;
begin
  Folder := GetFolderHN(ACompany, AHN);
  CreatePathFTP('/Pictures/'+Folder + '/Face');
  try
    F := TMemoryStream.Create;
    F.Position := 0;
    Jpeg.SaveToStream(F);
    F.Position := 0;
    clFTP.PutFile('Face.jpg', F);
    clFTP.ChangeCurrentDir('/Pictures/');
  finally
    F.Free;
  end;
end;

function TdmPicture.SetFront(ACompany, AHN: string; Jpeg: TJpegImage): boolean;
var
  Folder: string;
  F: TMemoryStream;
begin
  Folder := GetFolderHN(ACompany, AHN);
  CreatePathFTP('/Pictures/'+Folder + '/ID');
  try
    F := TMemoryStream.Create;
    F.Position := 0;
    Jpeg.SaveToStream(F);
    F.Position := 0;
    clFTP.PutFile('Front.jpg', F);
    clFTP.ChangeCurrentDir('/Pictures/');
  finally
    F.Free;
  end;
end;

function TdmPicture.ListImageInsurances(UlrName: string): TMemoryStream;
//var
  //ms: TMemoryStream;
begin
  result := nil;
  UlrName := '/Pictures/'+UlrName;
  if not clFTP.FileExists(UlrName) then
  begin
    exit;
  end;
  try
    result := TMemoryStream.Create;
    result.Position := 0;
    clFTP.GetFile(UlrName, result);
    result.Position := 0;
    //result := TJpegImage.Create;
    //result.SaveToStream(ms);
  finally
    //ms.Clear;
    //ms.Free;
  end;
end;

function TdmPicture.ListInsurances(UrlName: string): TList<TRecordStatus>;
var
  F, F1: TMemoryStream;
  RecordSTS: TRecordSTS;
  rec: TRecordStatus;
  PathOfImage: string;
  x: widechar;
  FFX: string;
begin
  try
    result := nil;
    if not clFTP.FileExists(UrlName) then
    begin
      exit;
    end;
    result := TList<TRecordStatus>.Create;
    F := TMemoryStream.Create;
    F.Position := 0;
    try
      clFTP.GetFile(UrlName, F);
    except

    end;
    F.Position := 0;
    PathOfImage := ExtractFilePath(UrlName);
    while F.Position<F.Size do
    begin
      F.Read(x, sizeof(x));
      FFX := FFX+x;
    end;

    {while F.Position <= F.Size do
    begin
      F.ReadBuffer(RecordSTS, SizeOf(RecordSTS));
      rec := TRecordStatus.Create;
      try
        rec.idx := RecordSTS.index;
        rec.Desception1 := RecordSTS.Desception1;
        rec.ImageFile := RecordSTS.ImageFile;
        rec.ImageFilePermanent := RecordSTS.ImageFile;
        rec.SizeImage := RecordSTS.SizeImage;
        rec.RecordStatus := '';
        rec.RecordStatusPermanent := RecordSTS.RecordStatus;
        rec.UserCreate := RecordSTS.UserCreate;
        rec.UserLast := RecordSTS.UserLast;
        rec.UserNow := RecordSTS.UserNow;
        rec.Now := RecordSTS.Now;
        if rec.RecordStatus <> 'D' then
        begin
          try
            try
              F1 := TMemoryStream.Create;
              F1.Position := 0;
              clFTP.GetFile(PathOfImage + '/' + rec.ImageFile, F1);
              rec.SizeTrueImage := F1.Size;
              F1.Position := 0;
              rec.Image := TJpegImage.Create;
              rec.Image.LoadFromStream(F1);
            except

            end;
          finally
            F1.Clear;
            F1.Free;
          end;
        end;
        result.Add(rec);
      finally
        rec.Free;
      end;
    end;}
  except

  end;
end;

function TdmPicture.SetImageInsurance(ACompany, AHN, AARCODE: string;
  ms: TMemoryStream; FileName: string): boolean;
begin
  CreatePathFTP('/Pictures/'+AHN + '/Insurances/'+AARCODE);
  ms.Position := 0;
  clFTP.PutFile(FileName, ms);
end;

function TdmPicture.SetInsurance(ACompany, AHN, AARCODE: string;
  RS: TList<TRecordStatus>): boolean;
var
  Folder: string;
  F, F1, ms: TMemoryStream;
  X: TFileStream;
  JPG: TJpegImage;
  Succuss: boolean;
  RecordSTS: TRecordSTS;
  i: integer;

procedure CreateHISDB;
var
  rec: TRecordStatus;
begin
  ms := TMemoryStream.Create;
  F := TMemoryStream.Create;
  try
    ms.Position := 0;
    F.Position := 0;
    i := 1;
    for rec in RS do
    begin
      RecordSTS.index := i;
      if rec.RecordStatus='D' then
      begin
        RecordSTS.ImageFile := rec.ImageFile;
        RecordSTS.Desception1 := rec.Desception1;
        RecordSTS.RecordStatus := rec.RecordStatus;
        RecordSTS.UserCreate := rec.UserCreate;
        RecordSTS.UserLast := rec.UserLast;
        RecordSTS.UserNow := rec.UserNow;
        RecordSTS.Now := rec.Now;
        RecordSTS.SizeImage := rec.SizeImage;
      end
      else
      begin
        if rec.RecordStatusPermanent='D' then
        begin
          RecordSTS.ImageFile := rec.ImageFile;
          RecordSTS.Desception1 := rec.Desception1;
          RecordSTS.RecordStatus := rec.RecordStatus;
          RecordSTS.UserCreate := rec.UserCreate;
          RecordSTS.UserLast := rec.UserNow;
          RecordSTS.UserNow := rec.User;
          RecordSTS.SizeImage := rec.SizeImage;
          RecordSTS.Now := rec.Now;
        end
        else
        if rec.RecordStatusPermanent='I' then
        begin
          {RecordSTS.ImageFile := rec.ImageFile;
          RecordSTS.Desception1 := rec.Desception1;
          RecordSTS.RecordStatus := rec.RecordStatus;
          RecordSTS.UserCreate := rec.UserCreate;
          RecordSTS.UserLast := rec.UserNow;
          RecordSTS.UserNow := rec.User;
          RecordSTS.Now := rec.Now;}
          RecordSTS.ImageFile := rec.ImageFile;
          RecordSTS.Desception1 := 'XXX1';//rec.Desception1;
          RecordSTS.RecordStatus := 'XXX2';//rec.RecordStatus;
          RecordSTS.UserCreate := 'XXX3';//rec.UserCreate;
          RecordSTS.UserLast := 'XXX4';//rec.UserNow;
          RecordSTS.UserNow := 'XXX5';//rec.User;
          RecordSTS.Now := now;
          ms.Clear;
          ms.Position := 0;
          rec.Image.SaveToStream(ms);
          ms.Position := 0;
          RecordSTS.SizeImage := ms.Size;
          clFTP.PutFile(RecordSTS.ImageFile, ms);
          ms.Clear;
        end
        else
        if rec.RecordStatusPermanent='U' then
        begin
          RecordSTS.ImageFile := rec.ImageFile;
          RecordSTS.Desception1 := rec.Desception1;
          RecordSTS.RecordStatus := rec.RecordStatus;
          RecordSTS.UserCreate := rec.UserCreate;
          RecordSTS.UserLast := rec.UserNow;
          RecordSTS.UserNow := rec.User;
          RecordSTS.Now := rec.Now;
          ms.Clear;
          ms.Position := 0;
          rec.Image.SaveToStream(ms);
          ms.Position := 0;
          clFTP.PutFile(RecordSTS.ImageFile, ms);
          ms.Clear;
        end;
      end;
      F.WriteBuffer(RecordSTS, SizeOf(RecordSTS));
      inc(i);
    end;
    F.Position := 0;
    clFTP.PutFile('Index.hisdb', F);
  finally
    ms.Clear;
    F.Clear;
    F.Free;
    ms.Free;
  end;
end;

begin
  Folder := GetFolderHN(ACompany, AHN);
  clFTP.ChangeCurrentDir('/Pictures/');
  if not clFTP.FileExists('/Pictures/'+Folder + '/Insurances/'+AARCODE+'/Index.hisdb') then
  begin
    CreatePathFTP('/Pictures/'+Folder + '/Insurances/'+AARCODE);
    CreateHISDB;
  end
  else
  begin
    CreateHISDB;
  end;
end;

procedure TdmPicture.SetPassword(const Value: string);
begin
  FPassword := Value;
  ///idPictureFTP.Password := Value;
  clFTP.Password := Value;
end;

procedure TdmPicture.SetPort(const Value: integer);
begin
  FPort := Value;
  ///idPictureFTP.Port := Value;
  clFTP.Port := Value;
end;

procedure TdmPicture.SetServerHost(const Value: string);
begin
  FServerHost := Value;
  ///idPictureFTP.Host := Value;
  clFTP.Server := Value;
end;

procedure TdmPicture.SetUserName(const Value: string);
begin
  FUserName := Value;
  ///idPictureFTP.UserName := Value;
  clFTP.UserName := Value;
end;


end.
