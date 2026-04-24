unit ShowCashPayoutUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RzBorder, StdCtrls, Menus, cxLookAndFeelPainters, cxButtons,
  siComp, cxGraphics, cxLookAndFeels;

type
  TfrmPayoutPaid = class(TForm)
    RzLEDDisplay1: TRzLEDDisplay;
    RzLEDDisplay2: TRzLEDDisplay;
    RzLEDDisplay3: TRzLEDDisplay;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    RzLEDDisplay4: TRzLEDDisplay;
    Label4: TLabel;
    RzLEDDisplay5: TRzLEDDisplay;
    Label5: TLabel;
    b_ok: TcxButton;
    siLang1: TsiLang;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPayoutPaid: TfrmPayoutPaid;

implementation

uses dmMasterUnit;

{$R *.dfm}

end.
