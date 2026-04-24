unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxListBox, cxLookAndFeelPainters, cxButtons, cxProgressBar, cxDBEdit,
  Menus, ExtCtrls, cxMemo, ADOInt, IniFiles, DBCommon, AdoConEd, SQLEdit,
  IdBaseComponent, IdThreadComponent, cxGraphics, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue ;

type
  TMainFrm = class(TForm)
    ado_source: TADOQuery;
    ado_dist: TADOQuery;
    conn_source: TADOConnection;
    conn_dist: TADOConnection;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    e_source: TcxTextEdit;
    e_dist: TcxTextEdit;
    Panel2: TPanel;
    Panel3: TPanel;
    lb_source: TcxListBox;
    lb_dist: TcxListBox;
    Panel4: TPanel;
    Panel5: TPanel;
    l_source: TLabel;
    lb_source_field: TcxListBox;
    Panel6: TPanel;
    lb_dist_field: TcxListBox;
    l_dist: TLabel;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Panel7: TPanel;
    b_up: TcxButton;
    b_select: TcxButton;
    b_moveto: TcxButton;
    b_delete: TcxButton;
    b_copy: TcxButton;
    b_clr: TcxButton;
    b_dsmove: TcxButton;
    Panel8: TPanel;
    lb_selection1: TcxListBox;
    lb_selection2: TcxListBox;
    Panel9: TPanel;
    Label7: TLabel;
    cxProgressBar1: TcxProgressBar;
    Splitter3: TSplitter;
    mm_select: TcxMemo;
    b_sql: TcxButton;
    b_sqlselect: TcxButton;
    b_loaddata: TcxButton;
    b_source: TcxButton;
    OpenDialog1: TOpenDialog;
    b_savedata: TcxButton;
    SaveDialog1: TSaveDialog;
    b_destination: TcxButton;
    e_table: TcxTextEdit;
    ds_source: TDataSource;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    IdThreadComponent1: TIdThreadComponent;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    procedure b_upClick(Sender: TObject);
    procedure b_selectClick(Sender: TObject);
    procedure b_movetoClick(Sender: TObject);
    procedure b_deleteClick(Sender: TObject);
    procedure b_copyClick(Sender: TObject);
    procedure b_clrClick(Sender: TObject);
    procedure b_dsmoveClick(Sender: TObject);
    procedure b_sqlClick(Sender: TObject);
    procedure b_sqlselectClick(Sender: TObject);
    procedure b_loaddataClick(Sender: TObject);
    procedure b_savedataClick(Sender: TObject);
    procedure b_sourceClick(Sender: TObject);
    procedure b_destinationClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure IdThreadComponent1Run(Sender: TIdCustomThreadComponent);
    procedure IdThreadComponent1BeforeRun(
      Sender: TIdCustomThreadComponent);
    procedure IdThreadComponent1Stopped(Sender: TIdCustomThreadComponent);
    procedure IdThreadComponent1AfterRun(Sender: TIdCustomThreadComponent);
    procedure cxButton3Click(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    F: TStringList;
  end;

var
  MainFrm: TMainFrm;

implementation

uses Unit6;

{$R *.dfm}

procedure TMainFrm.b_upClick(Sender: TObject);
begin
  try
    conn_source.Close;
    conn_source.ConnectionString := e_source.Text;
    conn_source.Open;
    conn_source.GetTableNames(lb_source.Items);
  except
    conn_source.Close;
  end;
  try
    conn_dist.Close;
    conn_dist.ConnectionString := e_dist.Text;
    conn_dist.Open;
    conn_dist.GetTableNames(lb_dist.Items);
  except
    conn_dist.Close;
  end;
  
end;

procedure TMainFrm.b_selectClick(Sender: TObject);
begin
  l_source.Caption := lb_source.Items[lb_source.ItemIndex];
  l_dist.Caption := lb_dist.Items[lb_dist.ItemIndex];
  conn_source.GetFieldNames(lb_source.Items[lb_source.ItemIndex], lb_source_field.Items);
  conn_dist.GetFieldNames(lb_dist.Items[lb_dist.ItemIndex], lb_dist_field.Items);
end;

procedure TMainFrm.b_movetoClick(Sender: TObject);
begin
  if lb_source_field.ItemIndex=-1 then
    exit;
  if lb_dist_field.ItemIndex=-1 then
    exit;  
  lb_selection1.Items.add(lb_source_field.Items[lb_source_field.ItemIndex]);
  lb_selection2.Items.add(lb_dist_field.Items[lb_dist_field.ItemIndex]);
end;

procedure TMainFrm.b_deleteClick(Sender: TObject);
var
  c: integer;
begin
  if lb_selection1.ItemIndex=-1 then
    exit;
  c := lb_selection1.ItemIndex;
  lb_selection1.Items.Delete(c);
  lb_selection2.Items.Delete(c);
end;

procedure TMainFrm.b_copyClick(Sender: TObject);
var
  i, c: integer;
begin
  ado_source.Close;
  ado_dist.Close;
  ado_source.SQL.Text := 'select * from '+l_source.Caption;
  ado_dist.SQL.Text := 'select * from '+l_dist.Caption;
  ado_source.Open;
  ado_dist.Open;
  ado_source.First;
  cxProgressBar1.Position := 0;
  cxProgressBar1.Properties.Max := ado_source.RecordCount;
  c := 0;
  while not ado_source.Eof do
  begin
    try
      ado_dist.Insert;
      for i := 0 to lb_selection1.Count-1 do
      begin
        //if LowerCase(lb_selection2.Items[i])='fn_grp_cd' then
        //  ado_dist.FieldByName(lb_selection2.Items[i]).Value := '1'
        //else
        if not ado_dist.FieldByName(lb_selection2.Items[i]).IsBlob then
        begin
          if ado_dist.FieldByName(lb_selection2.Items[i]).DataType=ftLargeint then
            ado_dist.FieldByName(lb_selection2.Items[i]).AsInteger := ado_source.FieldByName(lb_selection1.Items[i]).AsInteger
          else
          //if ado_dist.FieldByName(lb_selection2.Items[i]).FieldName='' then
          //begin
            ado_dist.FieldByName(lb_selection2.Items[i]).value := ado_source.FieldByName(lb_selection1.Items[i]).value;
          //end;  
        end;
        Application.ProcessMessages;
      end;
      {try
        ado_dist.Post;
      except
        inc(c);
        ado_dist.Cancel;
      end;}
    finally
      cxProgressBar1.Position := cxProgressBar1.Position+1;
      Application.ProcessMessages;
      try
        ado_dist.Post;
      except
        ado_dist.Cancel;
        inc(c);
      end;
      Label7.Caption := 'Error : '+inttostr(c);
      ado_source.Next;
    end;
  end;

  ado_source.Close;
  ado_dist.Close;
end;

procedure TMainFrm.b_clrClick(Sender: TObject);
begin
  lb_selection1.Clear;
  lb_selection2.Clear;
end;

procedure TMainFrm.b_dsmoveClick(Sender: TObject);
var
  i, c: integer;
begin
  for i:=0 to lb_source_field.Count-1 do
  begin
    c := lb_dist_field.Items.IndexOf(lb_source_field.Items[i]);
    if c>=0 then
    begin
      if lb_source_field.Items[i]=
         lb_dist_field.Items[lb_dist_field.Items.IndexOf(lb_source_field.Items[i])] then
      begin
        lb_selection1.Items.add(lb_source_field.Items[i]);
        lb_selection2.Items.add(lb_source_field.Items[i]);
      end;
    end;
  end;
end;

procedure TMainFrm.b_sqlClick(Sender: TObject);
var
  i: integer;
begin
  //e_source.Text := mm_select.
  //e_source.Caption := lb_source.Items[lb_source.ItemIndex];
  //e_dist.Text := lb_dist.Items[lb_dist.ItemIndex];
  conn_dist.Close;
  conn_dist.ConnectionString := e_dist.Text;
  conn_dist.Open;
  ado_dist.SQL.Text := 'select * from '+e_table.Text;
  ado_dist.Open;
  lb_dist_field.Clear;
  for i:=0 to ado_dist.FieldCount-1 do
  begin
    lb_dist_field.Items.Add(ado_dist.Fields[i].FieldName);    
  end;
  //conn_dist.GetFieldNames(lb_dist.Items[lb_dist.ItemIndex], lb_dist_field.Items);

  conn_source.close;
  conn_source.ConnectionString := e_source.Text;
  conn_source.Open;
  ado_source.Close;
  ado_source.SQL.Clear;
  ado_source.SQL := mm_select.Lines;
  ado_source.Open;
  
  ado_source.Fields.GetFieldNames(lb_source_field.Items);

  {ado_source.Close;
  ado_dist.Close;
  ado_source.SQL.Clear;
  ado_source.SQL := mm_select.Lines;
  ado_source.Open;
  //ado_dist.SQL.Text := 'select * from '+label4.Caption;
  //ado_dist.Open;
  ado_source.First;
  cxProgressBar1.Properties.Max := ado_source.RecordCount;
  //conn_source.GetFieldNames(lb_source.Items[lb_source.ItemIndex], lb_source_field.Items);

  conn_dist.GetFieldNames(lb_dist.Items[lb_dist.ItemIndex], lb_dist_field.Items);
  {while not ado_source.Eof do
  begin
    try
      ado_dist.Insert;
      for i := 0 to lb_selection1.Count-1 do
      begin
        //if not ((ado_source.FieldByName(lb_selection1.Items[i]).DataType=ftDateTime) or
        //   (ado_source.FieldByName(lb_selection1.Items[i]).DataType=ftDate) or
        //   (ado_source.FieldByName(lb_selection1.Items[i]).DataType=ftTimeStamp)) then
          if not ado_source.FieldByName(lb_selection1.Items[i]).IsNull then
            ado_dist.FieldByName(lb_selection2.Items[i]).Value := ado_source.FieldByName(lb_selection1.Items[i]).Value;
        Application.ProcessMessages;
      end;
    finally
      cxProgressBar1.Position :=cxProgressBar1.Position+1;
      Application.ProcessMessages;
      ado_dist.Post;
      ado_source.Next;
    end;
  end;
  ado_source.Close;
  ado_dist.Close;}
end;

procedure TMainFrm.b_sqlselectClick(Sender: TObject);
var
  i, c: integer;
  F: TStringList;
  str: String;

  procedure errmessage(s: string);
  begin
    try
      if str='' then
      begin
        str := inttostr(ado_source.FieldByName(lb_selection1.Items[i]).AsInteger);
      end
      else
      begin
        str := Str+', '+ado_source.FieldByName(lb_selection1.Items[i]).AsString;
      end;
    except
      str := str+', ErrMessage';
    end;
  end;
begin
  if not ado_source.Active then
  begin
    exit;
  end;

  F := TStringList.Create;
  //ado_dist.Close;
  //ado_dist.SQL.Text := 'select * from '+l_dist.Caption;
  //ado_dist.Open;
  ado_source.First;
  cxProgressBar1.Position := 0;
  cxProgressBar1.Properties.Max := ado_source.RecordCount;
  c := 0;
  while not ado_source.Eof do
  begin
    try
      str := '';
      ado_dist.Insert;
      for i := 0 to lb_selection1.Count-1 do
      begin
        //if LowerCase(lb_selection2.Items[i])='fn_grp_cd' then
        //  ado_dist.FieldByName(lb_selection2.Items[i]).Value := '1'
        //else

        //str := ado_source.FieldByName('hnn').AsString;
        if not ado_dist.FieldByName(lb_selection2.Items[i]).IsBlob then
        begin
          if ado_dist.FieldByName(lb_selection2.Items[i]).DataType = ftLargeint then
          begin
            ado_dist.FieldByName(lb_selection2.Items[i]).AsInteger := ado_source.FieldByName(lb_selection1.Items[i]).AsInteger;
            errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
          end
          else
          {if ado_dist.FieldByName(lb_selection2.Items[i]).FieldName='OP_ID_NO' then
          begin
            if ado_source.FieldByName(lb_selection1.Items[i]).AsString=''
            ado_dist.FieldByName(lb_selection2.Items[i]).AsString := ado_source.FieldByName(lb_selection1.Items[i]).AsString;
            errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
          end
          else}
          begin
            if ado_source.FieldByName(lb_selection1.Items[i]).IsNull then
            begin
              ado_dist.FieldByName(lb_selection2.Items[i]).value := '.';
              errmessage('.');
            end
            else
            begin
              if (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_CTRY_CD') or
                 (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_AMPR_CD') or
                 (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_PROV_CD') or
                 (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_DIST_CD') then
              begin
                if trim(ado_dist.FieldByName(lb_selection2.Items[i]).AsString)='' then
                begin
                  ado_dist.FieldByName(lb_selection2.Items[i]).AsString := '.';
                  errmessage('.');
                end
                else
                begin
                  ado_dist.FieldByName(lb_selection2.Items[i]).AsString := trim(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
                  errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
                end;
              end
              else
              begin
                ado_dist.FieldByName(lb_selection2.Items[i]).value := trim(ado_source.FieldByName(lb_selection1.Items[i]).value);
                errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
              end;
            end;
          end;
        end
        else
        begin
          ado_dist.FieldByName(lb_selection2.Items[i]).value := trim(ado_source.FieldByName(lb_selection1.Items[i]).value);
          errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
        end;

        Application.ProcessMessages;
      end;

    finally
      //Label7.Caption := 'Error : '+inttostr(c);
      //ado_source.Next;
      cxProgressBar1.Position := cxProgressBar1.Position+1;
      Application.ProcessMessages;
      try
        ado_dist.Post;
      except
        //str := ado_source.FieldByName('hnn').AsString;
        ado_dist.Cancel;
        F.Add(str);
        str := '';
        inc(c);
      end;
      Label7.Caption := 'Error : '+inttostr(c);
      ado_source.Next;
    end;
  end;
  F.SaveToFile('C:\OPM_PT'+FormatDateTime('dd-mm-yyyy mm-hh-ss', now)+'.txt');
  F.Free;
  ado_source.Close;
  ado_dist.Close;
end;

procedure TMainFrm.b_loaddataClick(Sender: TObject);
var
  F: TIniFile;
  i: integer;
  IX, List: TStringList;
begin
  {
  if OpenDialog1.Execute then
  begin
     try
       F := TIniFile.Create(OpenDialog1.FileName);
       F.ReadSection('Database', lb_selection1.Items);
       for i := 0 to lb_selection1.Items.Count-1 do
       begin
         lb_selection2.Items.Add(F.ReadString('Database', lb_selection1.Items[i], ''));
       end;
     finally
       F.Free;
     end;
  end;
  }
  if OpenDialog1.Execute then
  begin
     try
       F := TIniFile.Create(OpenDialog1.FileName);
       IX:= TStringList.Create;
       List := TStringList.Create;
       List.Delimiter := ';';
       lb_selection1.Clear;
       lb_selection2.Clear;
       F.ReadSection('Database', IX);
       for i := 0 to IX.Count-1 do
       begin
         List.Clear;
         List.DelimitedText := F.ReadString('Database', inttostr(i), '');
         lb_selection1.Items.Add(List[0]);
         lb_selection2.Items.Add(List[1]);
       end;
     finally
       List.Free;
       IX.Free;
       F.Free;
     end;
  end;
end;

procedure TMainFrm.b_savedataClick(Sender: TObject);
var
  F: TIniFile;
  i: integer;
begin
  if SaveDialog1.Execute then
  begin
     try
       F := TIniFile.Create(SaveDialog1.FileName);
       for i := 0 to lb_selection1.Items.Count-1 do
       begin
         F.WriteString('Database', inttostr(i), lb_selection1.Items[i]+';'+lb_selection2.Items[i]); 
       end;
     finally
       F.Free;
     end;
  end;
end;

procedure TMainFrm.b_sourceClick(Sender: TObject);
begin
  e_source.Text := PromptDataSource(handle, conn_source.ConnectionString);
end;

procedure TMainFrm.b_destinationClick(Sender: TObject);
begin
  e_dist.Text := PromptDataSource(handle, conn_dist.ConnectionString);
end;

procedure TMainFrm.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TMainFrm.cxButton1Click(Sender: TObject);
begin
  Form6.cxGrid1DBTableView1.ClearItems;
  Form6.cxGrid1DBTableView1.DataController.CreateAllItems;
  Form6.ShowModal;  
end;

procedure TMainFrm.cxButton2Click(Sender: TObject);
var
  i, c: integer;
  F: TStringList;
  str: String;
begin
  if not ado_source.Active then
  begin
    exit;
  end;

  F := TStringList.Create;
  ado_source.First;
  cxProgressBar1.Position := 0;
  cxProgressBar1.Properties.Max := ado_source.RecordCount;
  c := 0;
  while not ado_source.Eof do
  begin
    try
      ado_dist.Insert;
      for i := 0 to lb_selection1.Count-1 do
      begin
        //str := ado_source.FieldByName('hnn').AsString;
        if not ado_dist.FieldByName(lb_selection2.Items[i]).IsBlob then
        begin

        end
        else
        begin
          ado_dist.FieldByName(lb_selection2.Items[i]).value := ado_source.FieldByName(lb_selection1.Items[i]).value;
        end;

        Application.ProcessMessages;
      end;

    finally
      cxProgressBar1.Position := cxProgressBar1.Position+1;
      Application.ProcessMessages;
      try
        ado_dist.Post;
      except
        //str := ado_source.FieldByName('hnn').AsString;
        ado_dist.Cancel;
        F.Add(str);
        inc(c);
      end;
      Label7.Caption := 'Error : '+inttostr(c);
      ado_source.Next;
    end;
  end;
  F.SaveToFile('C:\OPM_PT'+FormatDateTime('dd-mm-yyyy mm-hh-ss', now)+'.txt');
  F.Free;
  ado_source.Close;
  ado_dist.Close;
end;


procedure TMainFrm.IdThreadComponent1Run(Sender: TIdCustomThreadComponent);
var
  i, c: integer;
  str: String;

  procedure errmessage(s: string);
  begin
    try
      if str='' then
      begin
        str := inttostr(ado_source.FieldByName(lb_selection1.Items[i]).AsInteger);
      end
      else
      begin
        str := Str+', '+ado_source.FieldByName(lb_selection1.Items[i]).AsString;
      end;
    except
      str := str+', ErrMessage';
    end;
  end;
begin

  if not ado_source.Active then
  begin
    exit;
  end;

  //F := TStringList.Create;
  //ado_dist.Close;
  //ado_dist.SQL.Text := 'select * from '+l_dist.Caption;
  //ado_dist.Open;
  ado_source.First;
  cxProgressBar1.Position := 0;
  cxProgressBar1.Properties.Max := ado_source.RecordCount;
  c := 0;
  while not ado_source.Eof do
  begin
    try
      str := '';
      ado_dist.Insert;
      for i := 0 to lb_selection1.Count-1 do
      begin
        //if LowerCase(lb_selection2.Items[i])='fn_grp_cd' then
        //  ado_dist.FieldByName(lb_selection2.Items[i]).Value := '1'
        //else

        //str := ado_source.FieldByName('hnn').AsString;
        if not ado_dist.FieldByName(lb_selection2.Items[i]).IsBlob then
        begin
          if ado_dist.FieldByName(lb_selection2.Items[i]).DataType = ftLargeint then
          begin
            ado_dist.FieldByName(lb_selection2.Items[i]).AsInteger := ado_source.FieldByName(lb_selection1.Items[i]).AsInteger;
            errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
          end
          {else
          if ado_dist.FieldByName(lb_selection2.Items[i]).FieldName='OP_ID_NO' then
          begin
            if ado_source.FieldByName(lb_selection1.Items[i]).AsString=''
            ado_dist.FieldByName(lb_selection2.Items[i]).AsString := ado_source.FieldByName(lb_selection1.Items[i]).AsString;
            errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
          end}
          else
          begin
            if ado_source.FieldByName(lb_selection1.Items[i]).IsNull then
            begin
              ado_dist.FieldByName(lb_selection2.Items[i]).value := '.';
              errmessage('.');
            end
            else
            begin
              if (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_CTRY_CD') or
                 (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_AMPR_CD') or
                 (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_PROV_CD') or
                 (UpperCase(ado_source.FieldByName(lb_selection1.Items[i]).FieldName) = 'PB_DIST_CD') then
              begin
                if trim(ado_dist.FieldByName(lb_selection2.Items[i]).AsString)='' then
                begin
                  ado_dist.FieldByName(lb_selection2.Items[i]).AsString := '.';
                  errmessage('.');
                end
                else
                begin
                  ado_dist.FieldByName(lb_selection2.Items[i]).AsString := ado_source.FieldByName(lb_selection1.Items[i]).AsString;
                  errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
                end;
              end
              else
              begin
                ado_dist.FieldByName(lb_selection2.Items[i]).value := ado_source.FieldByName(lb_selection1.Items[i]).value;
                errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
              end;
            end;
          end;
        end
        else
        begin
          ado_dist.FieldByName(lb_selection2.Items[i]).value := ado_source.FieldByName(lb_selection1.Items[i]).value;
          errmessage(ado_source.FieldByName(lb_selection1.Items[i]).AsString);
        end;

        //Application.ProcessMessages;
      end;

    finally
      //Label7.Caption := 'Error : '+inttostr(c);
      //ado_source.Next;
      cxProgressBar1.Position := cxProgressBar1.Position+1;
      //Application.ProcessMessages;
      try
        ado_dist.Post;
      except
        //str := ado_source.FieldByName('hnn').AsString;
        ado_dist.Cancel;
        F.Add(str);
        str := '';
        inc(c);
      end;
      Label7.Caption := 'Error : '+inttostr(c);
      ado_source.Next;
    end;
  end;
  F.SaveToFile('C:\OPM_PT4 '+FormatDateTime('dd-mm-yyyy mm-hh-ss', now)+'.txt');
  Sender.Stop;
  //F.Free;
  ado_source.Close;
  ado_dist.Close;
end;


procedure TMainFrm.IdThreadComponent1BeforeRun(
  Sender: TIdCustomThreadComponent);
begin
  F := TStringList.Create;
end;

procedure TMainFrm.IdThreadComponent1Stopped(
  Sender: TIdCustomThreadComponent);
begin
  F.SaveToFile('C:\OPM_PT2 '+FormatDateTime('dd-mm-yyyy mm-hh-ss', now)+'.txt');
  F.Free;
end;

procedure TMainFrm.IdThreadComponent1AfterRun(
  Sender: TIdCustomThreadComponent);
begin
  F.SaveToFile('C:\OPM_PT1 '+FormatDateTime('dd-mm-yyyy mm-hh-ss', now)+'.txt');
end;

procedure TMainFrm.cxButton3Click(Sender: TObject);
begin
  IdThreadComponent1.Start;
end;

procedure TMainFrm.cxButton4Click(Sender: TObject);
begin
  if not IdThreadComponent1.Suspended then
    if MessageDlg('จะทำการหยุดเหรอใหม่', mtWarning, [mbNo,mbOK], 0)=mrok then
    begin
      F.SaveToFile('C:\OPM_PT3 '+FormatDateTime('dd-mm-yyyy mm-hh-ss', now)+'.txt');
      IdThreadComponent1.Stop;
    end;
end;

end.
