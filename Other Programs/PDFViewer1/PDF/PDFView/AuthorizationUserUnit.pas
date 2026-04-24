unit AuthorizationUserUnit;

interface
{$IfDef ATTR}
uses AttrUnit;
{$endif}

type
  TAuthorizationUser = record
  {$IfDef ATTR}
    [TAttr(20)]
    CompanyCode: string;
    [TAttr(50)]
    UserName: string;
    [TAttr(20)]
    EmployeeCode: string;
    [TAttr(50)]
    Password: string;
    [TAttr(20)]
    UserType: string;
    [TAttr(20)]
    UserDepartmentCode: string;
    {$else}
    CompanyCode: string;
    UserName: string;
    EmployeeCode: string;
    Password: string;
    UserType: string;
    UserDepartmentCode: string;
    {$EndIf}
  end;
implementation

end.
