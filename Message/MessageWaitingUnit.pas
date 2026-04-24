unit MessageWaitingUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, RzLabel, RzPanel;

type
  TfrmMessageWaiting = class(TForm)
    RzPanel1: TRzPanel;
    RzLabel1: TRzLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMessageWaiting: TfrmMessageWaiting;

procedure MessageWaiting(MessShow: boolean=true);

implementation

uses DailyOPDUnit;

{$R *.dfm}
procedure MessageWaiting(MessShow: boolean=true);
//var
  //DEAC, AC: TNotifyEvent;
begin
  {if DailyOPDFrm<>nil then
  begin
    DEAC := DailyOPDFrm.OnDeActivate;
    AC := DailyOPDFrm.OnActivate;
    DailyOPDFrm.OnActivate := nil;
    DailyOPDFrm.OnDeActivate := nil;
  end;}
  try
    if frmMessageWaiting=nil then
      exit;
    if MessShow then
    begin
      frmMessageWaiting.Show;
      frmMessageWaiting.Refresh;
    end
    else
      frmMessageWaiting.hide;
  finally
    {if DailyOPDFrm<>nil then
    begin
      DailyOPDFrm.OnActivate := AC;
      DailyOPDFrm.OnDeActivate := DEAC;
    end;}
  end;
end;

end.
