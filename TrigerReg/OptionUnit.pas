unit OptionUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, ExtDlgs, RequestCardUnit, Inifiles, CommonKHS, cxLookAndFeels;

type
  TfrmConfig = class(TForm)
    me_t1: TcxMaskEdit;
    me_t2: TcxMaskEdit;
    me_t3: TcxMaskEdit;
    e_wav1: TcxTextEdit;
    b_wav1: TcxButton;
    e_wav2: TcxTextEdit;
    b_wav2: TcxButton;
    e_wav3: TcxTextEdit;
    b_wav3: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    opd_main: TOpenDialog;
    procedure b_wav1Click(Sender: TObject);
    procedure b_wav2Click(Sender: TObject);
    procedure b_wav3Click(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    //procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    opt: TxOption;
  end;

var
  frmConfig: TfrmConfig;

function Option(opt: TxOption): TxOption;

implementation

{$R *.dfm}

function Option(opt: TxOption): TxOption;
begin
  frmConfig := TfrmConfig.Create(application);
  frmConfig.opt := opt;
  frmConfig.me_t1.Text := FormatDateTime('hh:mm', opt.T1);
  frmConfig.me_t2.Text := FormatDateTime('hh:mm', opt.T2);
  frmConfig.me_t3.Text := FormatDateTime('hh:mm', opt.T3);
  frmConfig.e_wav1.Text := opt.Wav1;
  frmConfig.e_wav2.Text := opt.Wav2;
  frmConfig.e_wav3.Text := opt.Wav3;
  if frmConfig.ShowModal=mrok then
  begin
    opt.T1 := StrToTime(frmConfig.me_t1.Text+':00');
    opt.T2 := StrToTime(frmConfig.me_t2.Text+':00');
    opt.T3 := StrToTime(frmConfig.me_t3.Text+':00');
    opt.Wav1 := frmConfig.e_wav1.Text;
    opt.Wav2 := frmConfig.e_wav2.Text;
    opt.Wav3 := frmConfig.e_wav3.Text;
    Result := opt;
  end;
end;

procedure TfrmConfig.b_wav1Click(Sender: TObject);
begin
  opd_main.FileName := opt.Wav1;
  if opd_main.Execute then
  begin
    e_wav1.Text := opd_main.FileName;
    //opt.Wav1 := opd_main.FileName;
  end;
end;

procedure TfrmConfig.b_wav2Click(Sender: TObject);
begin
  opd_main.FileName := opt.Wav2;
  if opd_main.Execute then
  begin
    e_wav2.Text := opd_main.FileName;
    //opt.Wav2 := opd_main.FileName;
  end;
end;

procedure TfrmConfig.b_wav3Click(Sender: TObject);
begin
  opd_main.FileName := opt.Wav3;
  if opd_main.Execute then
  begin
    e_wav3.Text := opd_main.FileName;
    //opt.Wav3 := opd_main.FileName;
  end;
end;

procedure TfrmConfig.b_okClick(Sender: TObject);
var
  F: TIniFile;
  S: string;
begin
  path := ExtractFilePath(paramstr(0));
  F := TIniFile.Create(path+'Khsconfig.ini');
  try
    S := F.ReadString('SERVER', 'MAIN', 'MAIN');
    F.WriteString(S, 'Wav1', e_wav1.Text);
    F.WriteString(S, 'Wav2', e_wav2.Text);
    F.WriteString(S, 'Wav3', e_wav3.Text);

    F.WriteString(S, 'D1', me_t1.Text+':00');
    F.WriteString(S, 'D2', me_t2.Text+':00');
    F.WriteString(S, 'D3', me_t3.Text+':00');
  finally
    F.Free;
  end;
end;

end.
