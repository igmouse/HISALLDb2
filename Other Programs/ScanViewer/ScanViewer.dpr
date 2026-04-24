program ScanViewer;

uses
  Forms,
  SysUtils,
  IniFiles,
  DllPDFViewerUnit in 'DllPDFViewerUnit.pas',
  CommonKHS in '..\..\KHS Common\CommonKHS.pas';
{$R *.res}

var
  F: TIniFile;

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Path := ExtractFilePath(ParamStr(0));
  if FileExists(Path + 'KHSConfig.ini') then
  begin
    F := TIniFile.Create(Path + 'KHSConfig.ini');
    try
      ImageOPDURL.Enable := F.ReadBool('ImageOPDURL', 'Enable', false);
      ImageOPDURL.ImageURL := F.ReadString('ImageOPDURL', 'ImageURI', '');
      DefaultSkin.Skin := F.ReadString('SKIN', 'SKIN', 'DarkSide');
    finally
      F.Free;
    end;
    if ImageOPDURL.Enable then
    begin
      LoadPDFViewLibrary;
      PDFViewInitialization(Application.Handle, ImageOPDURL.ImageURL);
      PDFViewLoadExecuteSkin('1', DefaultSkin.Skin);
      PDFViewFinalization;
      Application.Title := 'Scan Viewer';
    end;
  end;
  Application.Run;

end.
