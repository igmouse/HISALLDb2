unit CommonKHS3Unit;


interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls,
  ExtCtrls, StdCtrls, Dialogs, CommonKHS, AdvEdit, AdvOfficeButtons,
  AdvMoneyEdit,
  DB;


function CheckBox1(b: boolean; continue: string = ', '): string;

implementation

function CheckBox1(b: boolean; continue: string = ', '): string;
begin
  result := '';
  if b then
  begin
    result := '1' + continue;
  end
  else
  begin
    result := '0' + continue;
  end;
end;

end.
