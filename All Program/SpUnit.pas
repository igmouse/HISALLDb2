unit SpUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, jpeg, ComCtrls, cxControls,
  cxContainer, cxEdit, cxProgressBar, StdCtrls, RzLabel, Shader,
  EllipsLabel, LayeredForm;

type
  TSpFrm = class(TForm)
    Panel1: TPanel;
    Shader1: TShader;
    EllipsLabel1: TEllipsLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SpFrm: TSpFrm;

implementation

{$R *.dfm}

procedure TSpFrm.FormCreate(Sender: TObject);
begin
  //Timer1.Enabled := True;
end;

procedure TSpFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //Timer1.Enabled := False;
end;

procedure TSpFrm.Timer1Timer(Sender: TObject);
begin
  {if AlphaBlendValue>=250 then
  begin
    Timer1.Enabled := False;
    Exit;
  end;
  AlphaBlendValue := AlphaBlendValue+10;}
end;

end.
