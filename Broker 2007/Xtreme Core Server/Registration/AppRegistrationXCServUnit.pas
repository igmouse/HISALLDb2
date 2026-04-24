unit AppRegistrationXCServUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, cxListView, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMemo, Menus, ExtCtrls, CommonKHS, ImgList, dxBar, RzTray,
  RzLaunch, RzStatus, RzBHints, IniFiles, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue;

type
  TAppRegistrationXCServFrm = class(TForm)
    t_main: TTimer;
    sb_main: TStatusBar;
    ppm_main: TPopupMenu;
    mi_item: TMenuItem;
    m_systeminfo: TcxMemo;
    lv_connect: TcxListView;
    ImageList1: TImageList;
    RzTrayIcon1: TRzTrayIcon;
    PopupMenu1: TPopupMenu;
    MenuItem1: TMenuItem;
    RzVersionInfo1: TRzVersionInfo;
    procedure FormCreate(Sender: TObject);
    procedure t_mainTimer(Sender: TObject);
    procedure mi_itemClick(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
  private
    FClientCount: Integer;
  public
    { Public declarations }
    procedure UpdateClientCount(value: Integer);
  end;

var
  AppRegistrationXCServFrm: TAppRegistrationXCServFrm;

const
  IniFileName='AppServ.ini';

implementation

uses
  DataUnit;

{$R *.dfm}

procedure TAppRegistrationXCServFrm.FormCreate(Sender: TObject);
var
  F: TIniFile;
begin
  Path :=  ExtractFilePath(ParamStr(0));
  RzTrayIcon1.Hint := Application.Title;
  MenuItem1.Caption := 'Exit ('+Application.Title+')';
  RzVersionInfo1.FilePath := Application.ExeName;
  m_systeminfo.Clear;
  m_systeminfo.Lines.Add('File Version  '+RzVersionInfo1.FileVersion);
  m_systeminfo.Lines.Add(RzVersionInfo1.CompanyName);
  m_systeminfo.Lines.Add(RzVersionInfo1.Copyright);
  m_systeminfo.Lines.Add(RzVersionInfo1.FilePath);

  if FileExists(Path+IniFileName) then
  begin
    F := TIniFile.Create(Path+IniFileName);
    try
      Conserv.DriverName := DecodeText(F.ReadString('DB2_SERV_REG', 'DriverName', ''));
      Conserv.HostName := DecodeText(F.ReadString('DB2_SERV_REG', 'HostName', ''));
      Conserv.DataBase := DecodeText(F.ReadString('DB2_SERV_REG', 'DataBase', ''));
      Conserv.User_Name := DecodeText(F.ReadString('DB2_SERV_REG', 'User_Name', ''));
      Conserv.Password := DecodeText(F.ReadString('DB2_SERV_REG', 'Password', ''));
    finally
      F.Free;
    end;
  end
  else
  begin
    MessageDlg('File not found '+Path+IniFileName, mtWarning, [mbOK], 0);
    exit;
  end;

  FClientCount := 0;

  m_systeminfo.Lines.Add('--------- System info ---------');
  m_systeminfo.Lines.Add('DriverName : '+ Conserv.DriverName);
  m_systeminfo.Lines.Add('DataBase : '+ Conserv.DataBase);
  m_systeminfo.Lines.Add('User Name : '+ Conserv.User_Name);
  m_systeminfo.Lines.Add('Password : xxxxx');
end;

procedure TAppRegistrationXCServFrm.t_mainTimer(Sender: TObject);
var
  HS : TheapStatus;
begin
  HS := GetHeapstatus;
  lv_connect.Items.BeginUpdate;
  sb_main.Panels[0].Text := 'Client : '+inttostr(lv_connect.Items.Count);
  sb_main.Panels[1].Text := 'Allocate Memory : '+floattostrF(HS.TotalAllocated, ffnumber,10,0)+' Bytes';
  lv_connect.Items.EndUpdate;
end;

procedure TAppRegistrationXCServFrm.UpdateClientCount(value: Integer);
begin
  FClientCount := FClientCount + value;
  sb_main.Panels[0].Text := 'Client : '+IntToStr(FClientCount);
end;

procedure TAppRegistrationXCServFrm.mi_itemClick(Sender: TObject);
var
  D: TData;
begin
  D := TData(lv_connect.Selected.Data);
  lv_connect.Selected.Data := nil;
  D.FreeOnRelease;
  D.Free;
end;

procedure TAppRegistrationXCServFrm.MenuItem1Click(Sender: TObject);
begin
  Close;
end;

end.
