unit Unit2;

interface

uses
  Classes, Variants;

type
  Thread1 = class(TThread)
  private
    { Private declarations }
  protected
    FHN: String;
    FK: integer;
    procedure Execute; override;
    procedure UpdateCaption;
  end;

implementation

uses unit1, DB, SysUtils;

{ Important: Methods and properties of objects in visual components can only be
  used in a method called using Synchronize, for example,

      Synchronize(UpdateCaption);

  and UpdateCaption could look like,

    procedure Thread1.UpdateCaption;
    begin
      Form1.Caption := 'Updated in a thread';
    end; }

{ Thread1 }

procedure Thread1.Execute;
var
  V: OleVariant;
  i, j, k, l: integer;
  S, A, B: String;
  FX: TextFile;
  function Add: string;
  begin
    result := '';
    with Datapumb do
    begin
      case ado_source.Fields[j].DataType of
        ftString, ftWideString, ftMemo: begin
                    if ado_source.Fields[j].IsNull then
                      result := QuotedStr('')
                    else
                      result := QuotedStr(trim(ado_source.Fields[j].AsString));
                  end;
        ftDateTime, ftTimeStamp, ftDate: begin
                    if ado_source.Fields[j].IsNull then
                      result := 'null'
                    else
                      result := QuotedStr(FormatDateTime('yyyy-mm-dd hh:ss:mm', ado_source.Fields[j].AsDateTime));
                  end;
        ftInteger, ftFloat, ftFMTBcd, ftLargeint, ftCurrency : begin
                    if ado_source.Fields[j].IsNull then
                      result := '0'
                    else
                      result :=  ado_source.Fields[j].Value;
                  end;              
      end;
    end;
  end;

begin
  { Place thread code here }
  FK := 0;
  k := 0;
  l := 1;
  with Datapumb do
  begin
    ado_source.DisableControls;
    //System.AssignFile(FX, 'C:\opm_pt.txt');
    //Rewrite(FX);
    if CheckBox1.Checked then
      S := 'insert into '+e_filltable.Text+' (op_hn, '
    else
      S := 'insert into '+e_filltable.Text+' (';
    for i:=0 to ado_source.FieldCount-2 do
    begin
      S := S+ado_source.Fields[i].FieldName+', ';      
    end;
    S := S+ado_source.Fields[i].FieldName+') values (';
    ado_source.First;
    System.AssignFile(FX, 'C:\error_opm_pt_local_hn_create-cmp-'+ado_source.FieldByName('pb_cmp_cd').AsString+'.log');
    Rewrite(FX);
    while not ado_source.Eof do
    begin
      //if k=0 then
      //begin
      //  System.AssignFile(FX, 'C:\error_opm_pt_local-'+inttostr(l)+'.txt');
      //  Rewrite(FX);
      //end;
      //adosto_dist.ExecProc;
      if CheckBox1.Checked then
      begin
        V := adosto_dist.Parameters[3].Value;
        FHN := vartostr(V);
        A := QuotedStr(FHN)+', ';
      end
      else
        A := '';

      for j := 0 to ado_source.FieldCount-2 do
      begin
        A := A+Add+', ';
      end;
      A := A+Add+');';
      try
        ado_dist.SQL.Text := S+A;
        ado_dist.ExecSQL;
      except
        on E : Exception do
          writeln(FX, 'E: '+E.Message+' : '+S+A);
      end;
      //writeln(FX, S+A);
      //k := k+1;
      //if k=2000 then
      //begin
      //  K := 0;
      //  inc(l);
      //  CloseFile(FX);
      //end;     
      FK := FK+1;
      Synchronize(UpdateCaption);
      ado_source.Next;
    end;
    CloseFile(FX);
    ado_source.EnableControls;
  end;
end;

procedure Thread1.UpdateCaption;
begin
  Datapumb.Label2.Caption := InttoStr(FK)+' Records';
end;

end.
