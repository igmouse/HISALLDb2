unit WPatientUnit;

interface

uses Generics.Collections, SysUtils, DateUtils;
{uses
Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, cxSSheet, Menus, StdCtrls,
  cxButtons, tmsAdvGridExcel, Grids, AdvObj, BaseGrid, AdvGrid, AdvGridWorkbook,
  cxContainer, cxEdit, cxLabel, cxSSTypes, cxSSStyles,
  Generics.Collections, Generics.Defaults, cxCheckBox, DB,
  DBClient;}

type
  TWPatient = class
  private
    FLastName: string;
    FIDCard: string;
    FFirstName: string;
    FPrefix: string;
    FError: boolean;
    FSex: integer;
    FBirthDay: TDateTime;
    FErrorMessages: TList<string>;
    FAges: integer;
    FSchool: string;
    FAClass: string;
    procedure SetFirstName(const Value: string);
    procedure SetIDCard(const Value: string);
    procedure SetLastName(const Value: string);
    procedure SetPrefix(const Value: string);
    procedure SetError(const Value: boolean);
    procedure SetSex(const Value: integer);
    //procedure SetBirthDay(const Value: TDateTime);
    procedure SetErrorMessages(const Value: TList<string>);
    procedure SetAges(const Value: integer);
    function GetBirthDay: TDateTime;
    procedure SetSchool(const Value: string);
    procedure SetAClass(const Value: string);
  published
  public
    destructor Destroy; virtual;
    property Sex: integer read FSex write SetSex;
    property IDCard: string read FIDCard write SetIDCard;
    property Prefix: string read FPrefix write SetPrefix;
    property FirstName: string read FFirstName write SetFirstName;
    property LastName: string read FLastName write SetLastName;
    property School: string read FSchool write SetSchool;
    property AClass: string read FAClass write SetAClass;
    //property BirthDay: TDateTime read FBirthDay write SetBirthDay;
    property BirthDay: TDateTime read GetBirthDay;
    property Ages: integer read FAges write SetAges;
    property Error: boolean read FError write SetError;
    property ErrorMessages: TList<string>read FErrorMessages write
      SetErrorMessages;
    constructor Create; virtual;
  end;

implementation

{ TWPatient }

constructor TWPatient.Create;
begin
  ErrorMessages := TList<string>.Create();
end;

destructor TWPatient.Destroy;
begin
  ErrorMessages.Clear;
  ErrorMessages.Free;
end;

function TWPatient.GetBirthDay: TDateTime;
var
  DT: TDateTime;
  y, m, d: word;
begin
  if Ages=0 then
    exit;
  DecodeDate(now, y, m, d);
  y := y-Ages;
  result := EncodeDate(y, 1, 1);
end;

procedure TWPatient.SetAClass(const Value: string);
begin
  FAClass := Value;
end;

procedure TWPatient.SetAges(const Value: integer);
begin
  FAges := Value;
end;

{rocedure TWPatient.SetBirthDay(const Value: TDateTime);
begin
  FBirthDay := Value;
end;}

procedure TWPatient.SetError(const Value: boolean);
begin
  FError := Value;
end;

procedure TWPatient.SetErrorMessages(const Value: TList<string>);
begin
  FErrorMessages := Value;
end;

procedure TWPatient.SetFirstName(const Value: string);
begin
  FFirstName := Value;
end;

procedure TWPatient.SetIDCard(const Value: string);
begin
  FIDCard := Value;
end;

procedure TWPatient.SetLastName(const Value: string);
begin
  FLastName := Value;
end;

procedure TWPatient.SetPrefix(const Value: string);
begin
  FPrefix := Value;
end;

procedure TWPatient.SetSchool(const Value: string);
begin
  FSchool := Value;
end;

procedure TWPatient.SetSex(const Value: integer);
begin
  FSex := Value;
end;

end.
