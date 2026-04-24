unit CommonKHS2;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls,
  ExtCtrls, StdCtrls, Dialogs, CommonKHS, AdvEdit, AdvOfficeButtons,
  AdvMoneyEdit,
  DB;

{type
  TPrefixUpdate = class
  private
    FCompanyCode: string;
    FOutVisitDate: TDateTime;
    FHN: string;
    FAssignDate: TDateTime;
    FAssignNo: integer;
    FVisitDate: TDateTime;
    FVisitNo: integer;
    FLocalHN: string;
    procedure SetCompanyCode(const Value: string);
    procedure SetOutVisitDate(const Value: TDateTime);
    procedure SetAssignDate(const Value: TDateTime);
    procedure SetAssignNo(const Value: integer);
    procedure SetHN(const Value: string);
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetVisitNo(const Value: integer);
    function GetStringInsertSQL: string;
    function GetPrefixInsertSQL: string;
    function GetWherePrefixUpdateSQL: string;
    procedure SetLocalHN(const Value: string);

  const
    prefixInsert =
      'PB_CMP_CD, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, OUT_VT_DATE';
  published
  public
    // procedure GetValue(Field: TField; Component: TControl);
    property OutVisitDate: TDateTime read FOutVisitDate write SetOutVisitDate;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    property AssignDate: TDateTime read FAssignDate write SetAssignDate;
    property VisitNo: integer read FVisitNo write SetVisitNo;
    property AssignNo: integer read FAssignNo write SetAssignNo;
    property HN: string read FHN write SetHN;
    property LocalHN: string read FLocalHN write SetLocalHN;
    property StringInsertSQL: string read GetStringInsertSQL;
    property PrefixInsertSQL: string read GetPrefixInsertSQL;
    property PrefixUpdateSQL: string read GetWherePrefixUpdateSQL;
  end;}

  { function CheckBox(b: boolean; continue: string = ', '): string;
    function TextBox(b: string; continue: string = ', '): string;
    function NumberBox(b: string; continue: string = ', '): string;
    function RadioBox(const F: array of const; continue: string = ', '): string; }

function CheckBox(b: TAdvOfficeCheckBox; continue: string = ', '): string;
  overload;
function CheckBox(parameter: string; b: TAdvOfficeCheckBox;
  continue: string = ', '): string; overload;
//function CheckBox1(b: TAdvOfficeCheckBox; continue: string = ', '): string;

//function CheckBox(b: TCheckBox; continue: string = ', '): string;
  //overload;
function TextBox(b: TCustomEdit; continue: string = ', '): string; overload;
function RadioBox(const F: array of const ; continue: string = ', '): string; overload;
function RadioBox(parameter: string; const F: array of const ;
  continue: string = ', '): string; overload;
{function CheckBox(parameter: string; b: TCheckBox;
  continue: string = ', '): string; overload;}
function TextBox(parameter: string; b: TCustomEdit;
  continue: string = ', '): string; overload;
procedure GetValue(Field: TField; Component: TControl); overload;
procedure GetValue(Field: TField; const F: array of const ); overload;

implementation

{function CheckBox1(b: TAdvOfficeCheckBox; continue: string = ', '): string;
begin
  result := '';
  if b.Checked then
  begin
    result := '1' + continue;
  end
  else
  begin
    result := '0' + continue;
  end;
end;}

function RadioBox(const F: array of const ; continue: string = ', '): string;
  overload;
var
  i: integer;
begin
  result := '-1' + continue;
  for i := 0 to High(F) do
  begin
    if F[i].VObject is TAdvOfficeRadioButton then
      if TAdvOfficeRadioButton(F[i].VObject).Checked = true then
      begin
        result := QtdStr(i, continue);
        exit;
      end;
  end;
end;

{function CheckBox(parameter: string; b: TCheckBox;
  continue: string = ', '): string; overload;
begin
  result := parameter + '=' + CheckBox(b, continue);
end;}

function CheckBox(b: TAdvOfficeCheckBox; continue: string = ', '): string;
  overload;
begin
  result := '';
  if b.Checked then
  begin
    result := '1' + continue;
  end
  else
  begin
    result := '0' + continue;
  end;
end;

{function CheckBox(b: TCheckBox; continue: string = ', '): string;
  overload;
begin
  result := '';
  if b.Checked then
  begin
    result := '1' + continue;
  end
  else
  begin
    result := '0' + continue;
  end;
end;}

function TextBox(b: TCustomEdit; continue: string = ', '): string; overload;
begin
  result := '';
  if b is TAdvEdit then
  begin
    case TAdvEdit(b).EditType of
      etString:
        begin
          if trim(TAdvEdit(b).Text) = '' then
          begin
            result := QuotedStr('') + continue;
          end
          else
          begin
            result := QuotedStr(trim(TAdvEdit(b).Text)) + continue;
          end;
        end;
      etFloat, etNumeric, etMoney:
        begin
          result := FloatToStr(TAdvMoneyEdit(b).Value) + continue;
        end;
    end;
  end;
  {else if b is TEdit then
  begin
    if trim(TEdit(b).Text) = '' then
    begin
      result := QuotedStr('') + continue;
    end
    else
    begin
      result := QuotedStr(trim(TEdit(b).Text)) + continue;
    end;
  end;}
end;

{ function TextBox(b: string; continue: string = ', '): string;
  begin
  result := '';
  if trim(b) = '' then
  begin
  result := QuotedStr('') + continue;
  end
  else
  begin
  result := QuotedStr(b) + continue;
  end;
  end;
}
function RadioBox(parameter: string; const F: array of const ;
  continue: string = ', '): string; overload;
begin
  result := parameter + '=' + RadioBox(F, continue);
end;

function CheckBox(parameter: string; b: TAdvOfficeCheckBox;
  continue: string = ', '): string; overload;
begin
  result := parameter + '=' + CheckBox(b, continue);
end;

function TextBox(parameter: string; b: TCustomEdit;
  continue: string = ', '): string; overload;
begin
  result := parameter + '=' + TextBox(b, continue);
end;

{ function RadioBox(const F: array of const; continue: string = ', '): string;
  var
  i: integer;
  begin
  result := '-1'+continue;
  for I := 0 to High(F) do
  begin
  if F[i].VBoolean=true then
  begin
  result := QtdStr(i, continue);
  exit;
  end;
  end;
  end;

  function CheckBox(b: boolean; continue: string = ', '): string;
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

  function TextBox(b: string; continue: string = ', '): string;
  begin
  result := '';
  if trim(b) = '' then
  begin
  result := QuotedStr('') + continue;
  end
  else
  begin
  result := QuotedStr(b) + continue;
  end;
  end;

  function NumberBox(b: string; continue: string = ', '): string;
  begin
  result := b+ continue;
  end; }

{ TPrefixUpdate }

{function TPrefixUpdate.GetPrefixInsertSQL: string;
begin
  result := prefixInsert;
end;

function TPrefixUpdate.GetWherePrefixUpdateSQL: string;
begin
  result := ' where pb_cmp_cd =' + QtdStr(CompanyCode, ' and op_hn=') + QtdStr
    (HN, ' and op_vt_no=') + QtdStr(VisitNo, ' and op_vt_date=')
    + QtdBDMY_WO_TIME(VisitDate, ' and op_asgn_no=') + QtdStr(AssignNo,
    ' and op_asgn_date=') + QtdBDMY_WO_TIME(AssignDate, '');
end;

function TPrefixUpdate.GetStringInsertSQL: string;
begin
  result := QtdStr(CompanyCode) + QtdStr(HN) + QtdBDMY_WO_TIME(VisitDate)
    + QtdStr(VisitNo) + QtdBDMY_WO_TIME(AssignDate) + QtdStr(AssignNo)
    + QtdBDMY_WO_TIME(OutVisitDate, '');
end;
}
procedure GetValue(Field: TField; Component: TControl);
begin
  if Component is TAdvOfficeCheckBox then
  begin
    TAdvOfficeCheckBox(Component).Checked := Field.AsInteger = 1;
  end
  else if (Component is TAdvEdit) then
  begin
    TAdvEdit(Component).Text := Field.AsString;
  end
  else if (Component is TEdit) then
  begin
    TEdit(Component).Text := Field.AsString;
  end
  else if (Component is TAdvMoneyEdit) then
  begin
    TAdvMoneyEdit(Component).Value := Field.AsFloat;
  end;
  {else if Component is TCheckBox then
  begin
    TCheckBox(Component).Checked := Field.AsInteger = 1;
  end}
end;

procedure GetValue(Field: TField; const F: array of const );
//var
//  i: integer;
begin
  if Field.AsInteger=-1 then
    exit;
  //i := Field.AsInteger;
  //F[Field.AsInteger].VObject
  if F[Field.AsInteger].VObject is TRadioButton then
  begin
    TRadioButton(F[Field.AsInteger].VObject).Checked := true;
  end;

  if F[Field.AsInteger].VObject is TAdvOfficeRadioButton then
  begin
    TAdvOfficeRadioButton(F[Field.AsInteger].VObject).Checked := true;
  end;
end;

{procedure TPrefixUpdate.SetAssignDate(const Value: TDateTime);
begin
  FAssignDate := Value;
end;

procedure TPrefixUpdate.SetAssignNo(const Value: integer);
begin
  FAssignNo := Value;
end;

procedure TPrefixUpdate.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TPrefixUpdate.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TPrefixUpdate.SetLocalHN(const Value: string);
begin
  FLocalHN := Value;
end;

procedure TPrefixUpdate.SetOutVisitDate(const Value: TDateTime);
begin
  FOutVisitDate := Value;
end;

procedure TPrefixUpdate.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

procedure TPrefixUpdate.SetVisitNo(const Value: integer);
begin
  FVisitNo := Value;
end;
 }
end.
