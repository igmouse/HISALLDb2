unit ShowCashIPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, RzLabel, RzDBLbl, RzBorder,
  siComp;

type
  TShowIPDCashFrm = class(TForm)
    led_play1: TRzLEDDisplay;
    led_play2: TRzLEDDisplay;
    led_play3: TRzLEDDisplay;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    siLang1: TsiLang;
  private
    { Private declarations }
  public
    { Public declarations }

  end;


implementation

{$R *.dfm}

end.
