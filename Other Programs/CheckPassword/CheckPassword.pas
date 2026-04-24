unit CheckPassword;

interface

uses
  SysUtils, Classes, DB, DBClient, Controls,
  MConnect, SConnect, FrmCheckPasswordUiUnit, forms, Dialogs;

type
  TCheckPassword = class(TComponent)
  private
    FConnection: TSocketConnection;
    FChangePasswordEnable: boolean;
    procedure SetConnection(const Value: TSocketConnection);
    procedure SetChangePasswordEnable(const Value: boolean);
    { Private declarations }
  protected
    { Protected declarations }
    SQLQuery: TClientDataSet;
  public
    { Public declarations }

    function CheckPassword(User: string; Password: string): boolean;
    function ChangePassword(User, OldUser, NewPassword, RepeatNewPassword: string)
      : boolean;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    { Published declarations }
    property Connection: TSocketConnection read FConnection write SetConnection;
    property ChangePasswordEnable: boolean read FChangePasswordEnable write
      SetChangePasswordEnable default true;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('HISKHS', [TCheckPassword]);
end;

{ TCheckPassword }

function TCheckPassword.ChangePassword(User, OldUser, NewPassword,
  RepeatNewPassword: string): boolean;
var
  s: string;
begin
  result := false;
  SQLQuery.Close;
  SQLQuery.CommandText := 'select * from scm_user pb_user='+QuotedStr(User)+' and pb_user_pwd='+QuotedStr(OldUser);
  SQLQuery.Open;
  try
    if SQLQuery.IsEmpty then
    begin
      ShowMessage('รหัสผู้ใช้เดิมไม่ถูกต้อง');
      exit;
    end;

    if NewPassword<>RepeatNewPassword then
    begin
      ShowMessage('รหัสผู้ใช้ใหม่ และรหัสผู้ใช้ใหม่ช้ำ  ไม่เหมือนกัน');
      exit;
    end;

    if StringReplace(NewPassword, ' ', '', [rfReplaceAll, rfIgnoreCase])<>NewPassword then
    begin
      ShowMessage('มีค่าว่าง');
      exit;
    end;

    if length(NewPassword)<8 then
    begin
      ShowMessage('รหัสผ่านต้องเกิน 8 ตัว');
      exit;
    end;
    SQLQuery.Close;
    SQLQuery.CommandText := 'update scm_user set pb_user_pwd='+
      QuotedStr(NewPassword)+' where pb_user='+QuotedStr(User);
    SQLQuery.Execute;
    result := true;
  finally
    SQLQuery.Close;
  end;
end;

function TCheckPassword.CheckPassword(User, Password: string): boolean;
begin
  if Connection = nil then
    exit;
  SQLQuery.Close;
  SQLQuery.CommandText := 'SELECT CHECKUSEREXPIRE(' + QuotedStr(User)
    + ') STATUS ' + ' FROM SYSIBM.SYSDUMMY1 ';
  SQLQuery.Open;
  result := SQLQuery.fieldbyname('STATUS').asstring = 'N';
  if ChangePasswordEnable then
  begin
    FrmCheckPasswordUi := TFrmCheckPasswordUi.Create(self);
    try
      FrmCheckPasswordUi.Caption := 'Changing password for : '+ User;
      if FrmCheckPasswordUi.ShowModal=mrok then
      begin

      end;
    finally
      FrmCheckPasswordUi.Free;
    end;
  end;
end;

constructor TCheckPassword.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SQLQuery := TClientDataSet.Create(AOwner);
  SQLQuery.ProviderName := 'dsp_cmd';
  ChangePasswordEnable := true;
end;

destructor TCheckPassword.Destroy;
begin
  SQLQuery.Free;
  Connection := nil;
  inherited;
end;

procedure TCheckPassword.SetChangePasswordEnable(const Value: boolean);
begin
  FChangePasswordEnable := Value;
end;

procedure TCheckPassword.SetConnection(const Value: TSocketConnection);
begin
  FConnection := Value;
  SQLQuery.RemoteServer := Value;
end;

end.
