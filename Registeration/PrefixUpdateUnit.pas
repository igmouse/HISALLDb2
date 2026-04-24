unit PrefixUpdateUnit;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, CommonKHS;

type

  TPrefixUpdate = class
  private
    FLocalHN: string;
    FHN: string;
    //FAssignDate: TDateTime;
    FCompanyCode: string;
    //FAssignNo: integer;
    FOutVisitDate: TDateTime;
    //FVisitDate: TDateTime;
    //FVisitNo: integer;
    function GetPrefixInsertSQL: string;
    function GetStringInsertSQL: string;
    function GetWherePrefixUpdateSQL: string;
    //procedure SetAssignDate(const Value: TDateTime);
    //procedure SetAssignNo(const Value: integer);
    procedure SetCompanyCode(const Value: string);
    procedure SetHN(const Value: string);
    procedure SetLocalHN(const Value: string);
    procedure SetOutVisitDate(const Value: TDateTime);
    //procedure SetVisitDate(const Value: TDateTime);
    //procedure SetVisitNo(const Value: integer);
  public
    // procedure GetValue(Field: TField; Component: TControl);
    property OutVisitDate: TDateTime read FOutVisitDate write SetOutVisitDate;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    //property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    //property AssignDate: TDateTime read FAssignDate write SetAssignDate;
    //property VisitNo: integer read FVisitNo write SetVisitNo;
    //property AssignNo: integer read FAssignNo write SetAssignNo;
    property HN: string read FHN write SetHN;
    property LocalHN: string read FLocalHN write SetLocalHN;
    property StringInsertSQL: string read GetStringInsertSQL;
    property PrefixInsertSQL: string read GetPrefixInsertSQL;
    property PrefixUpdateSQL: string read GetWherePrefixUpdateSQL;
  end;

const
    prefixInsert =
      'PB_CMP_CD, OP_HN, OUT_VT_DATE';

implementation

{ TPrefixUpdate }

function TPrefixUpdate.GetPrefixInsertSQL: string;
begin
  result := prefixInsert;
end;

function TPrefixUpdate.GetStringInsertSQL: string;
begin
  result := QtdStr(CompanyCode) + QtdStr(HN) +{ QtdBDMY_WO_TIME(VisitDate)
    + QtdStr(VisitNo) + QtdBDMY_WO_TIME(AssignDate) + QtdStr(AssignNo)
    + }QtdBDMY_WO_TIME(OutVisitDate, '');
end;

function TPrefixUpdate.GetWherePrefixUpdateSQL: string;
begin
  result := ' where pb_cmp_cd =' + QtdStr(CompanyCode, ' and op_hn=') + QtdStr
    (HN, ' and OUT_VT_DATE=')+QtdBDMY_WO_TIME(OutVisitDate, '');
    {' and op_vt_no=') + {QtdStr(VisitNo, ' and op_vt_date=')
    + QtdBDMY_WO_TIME(VisitDate, ' and op_asgn_no=') + QtdStr(AssignNo,
    ' and op_asgn_date=') + QtdBDMY_WO_TIME(AssignDate, '');}
end;

{procedure TPrefixUpdate.SetAssignDate(const Value: TDateTime);
begin
  FAssignDate := Value;
end;

procedure TPrefixUpdate.SetAssignNo(const Value: integer);
begin
  FAssignNo := Value;
end;}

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

{procedure TPrefixUpdate.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

procedure TPrefixUpdate.SetVisitNo(const Value: integer);
begin
  FVisitNo := Value;
end;
}
end.
