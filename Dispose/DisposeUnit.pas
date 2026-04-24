unit DisposeUnit;

interface

uses windows, SysUtils;

procedure DisposeFNIPDKeepFrm;
procedure DisposeFinIPDOrderRigthFrm;
procedure DisposeOPDKeepFrm;
//procedure DisposeFinOPDOrderRigthFrm;
procedure DisposeFinOrderRigthFrm;

implementation

uses IPDKeepFrmUnit, FinIPDOrderRigthUnit, OPDKeepFrmUnit, FinOrderRigthUnit;

procedure DisposeFNIPDKeepFrm;
begin
  if FNKeepFrm<>nil then
  begin
    freeandnil(FNKeepFrm);
    FNKeepFrm := nil;
  end;  
end;

procedure DisposeFinIPDOrderRigthFrm;
begin
  if FinIPDOrderRigthFrm<>nil then
  begin
    freeandnil(FinIPDOrderRigthFrm);
    FinIPDOrderRigthFrm := nil;
  end;  
end;

procedure DisposeOPDKeepFrm;
begin
  if FNOPDKeepFrm<>nil then
  begin
    freeandnil(FNOPDKeepFrm);
    FNOPDKeepFrm := nil;
  end; 
end;

procedure DisposeFinOrderRigthFrm;
begin
  if FinOrderRigthFrm<>nil then
  begin
    freeandnil(FinOrderRigthFrm);
    FinOrderRigthFrm := nil;
  end;  
end;

end.
