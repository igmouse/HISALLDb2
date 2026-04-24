unit MessageDlgUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMemo, ExtCtrls,
  Menus, cxLookAndFeelPainters, StdCtrls, cxButtons, cxPC, ImgList;

type
  TmsState=(msMail, msSaveAs, msSave1, msSave2, msSave3, msHome, msBroad, msPaper, msFile,
         msPrinter, msSearch, msRepere, msError, msQuestion, msWarning, msGarbage);

  TMessageDlg = class(TForm)
    cpc: TcxPageControl;
    ts: TcxTabSheet;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    img_icon: TImage;
    img_list: TImageList;
    Shape1: TShape;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MessageDlg: TMessageDlg;

function MessageDlgOKCancel(State :TmsState; Caption, AMessage: string; language: boolean=true): boolean;
procedure MessageDlgOK(State :TmsState; Caption, AMessage: string; language: boolean=true);

implementation

{$R *.dfm}

function MessageDlgOKCancel(State :TmsState; Caption, AMessage: string; language: boolean=true): boolean;
begin
  MessageDlg := TMessageDlg.Create(Application);
  try
    if language then
    begin
      MessageDlg.b_ok.Caption := '&ตกลง';
      MessageDlg.b_cancel.Caption := '&ยกเลิก';
    end
    else
    begin
      MessageDlg.b_ok.Caption := '&OK';
      MessageDlg.b_cancel.Caption := '&Cancel';
    end;
    MessageDlg.Caption := Caption;
    MessageDlg.img_list.GetIcon(integer(State), MessageDlg.img_icon.Picture.Icon);
    //MessageDlg.l_message.Caption := AMessage;
    Result := MessageDlg.ShowModal=id_ok;
  finally
    MessageDlg.Free;
  end;
end;

procedure MessageDlgOK(State :TmsState; Caption, AMessage: string; language: boolean=true);
begin
  MessageDlg := TMessageDlg.Create(Application);
  try
    MessageDlg.b_cancel.Visible := false;
    if language then
    begin
      MessageDlg.b_ok.Caption := '&ตกลง';
      MessageDlg.b_ok.Left := round((MessageDlg.Width/2)-(MessageDlg.b_ok.Width/2));
    end
    else
    begin
      MessageDlg.b_ok.Caption := '&OK';
    end;
    MessageDlg.Caption := Caption;
    MessageDlg.img_list.GetIcon(integer(State), MessageDlg.img_icon.Picture.Icon);
    //MessageDlg.l_message.Caption := AMessage;
    MessageDlg.ShowModal;
  finally
    MessageDlg.Free;
  end;
end;

end.
