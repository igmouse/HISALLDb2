unit frmPrtInsertToSpreadBookUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxSSheet, DB, DBClient, CommonKHS, cxSSTypes, ComCtrls;

type
  TfrmPrtInsertToSpreadBook = class(TForm)
    ssb: TcxSpreadSheetBook;
    cdsSpreadBook: TClientDataSet;
    ProgressBar1: TProgressBar;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrtInsertToSpreadBook: TfrmPrtInsertToSpreadBook;

procedure InsertToSpreadBookExec(CommandText: string; FileName: string; TempPlate: string);

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure InsertToSpreadBookExec(CommandText: string; FileName: string; TempPlate: string);
var
  F: TField;
  x, y, i: integer;
  S: TcxSSCellObject;
  str: string;
begin
  if ExtractFileExt(FileName)='' then
     FileName := FileName+'.xls';
  frmPrtInsertToSpreadBook := TfrmPrtInsertToSpreadBook.Create(nil);
  with frmPrtInsertToSpreadBook do
  begin
    try
      frmPrtInsertToSpreadBook.Show;
      Application.ProcessMessages;
      cdsSpreadBook.CommandText := CommandText;
      cdsSpreadBook.Open;
      frmPrtInsertToSpreadBook.ProgressBar1.Max := cdsSpreadBook.RecordCount;
      frmPrtInsertToSpreadBook.ProgressBar1.Min := 0;
      frmPrtInsertToSpreadBook.ProgressBar1.Position := 0;
      ssb.ActivePage := 0;
      i:=0;
      y := 1;
      ssb.BeginUpdate;
      while not cdsSpreadBook.Eof do
      begin
        x := 0;
        for F in cdsSpreadBook.Fields do
        begin
          S := ssb.ActiveSheet.GetCellObject(x, y);
          if (F.DataType = ftString) or (F.DataType=ftMemo) or (F.DataType=ftWideString) then
          begin
            S.Text := VarToStr(F.Value);
            //S.Style.Format := 35;
          end
          else
          if (F.DataType=ftFloat) or (F.DataType=ftCurrency) then
          begin
            S.Text :=  FormatCurr('#,##0.00', F.Value);
            S.Style.Format := 2;
          end
          else
          if (F.DataType = ftWord) or
             (F.DataType = ftBCD) or (F.DataType=ftShortint) or (F.DataType=ftLongWord) or
             (F.DataType = ftInteger) or (F.DataType=ftLargeint) or (F.DataType=ftSmallint) then
          begin
            S.Text := FormatCurr('#,##0.00', F.Value);
            S.Style.Format := 3;
          end
          else
          if (F.DataType = ftDate) then
          begin
            S.Text := FormatDateTime('dd/mm/yyyy', F.Value);
            S.Style.Format := 14;
          end
          else
          if (F.DataType = ftDateTime) then
          begin
            S.Text := FormatDateTime('dd/mm/yyyy hh:mm:ss', F.Value);
            S.Style.Format := 22;
          end;
          inc(x);
        end;
        inc(i);
        inc(y);
        frmPrtInsertToSpreadBook.ProgressBar1.Position := cdsSpreadBook.RecNo;
        cdsSpreadBook.Next;
      end;
      ssb.EndUpdate;
      ssb.SaveToFile(FileName);
    finally
      cdsSpreadBook.Close;
      frmPrtInsertToSpreadBook.Free;
    end;
  end;
end;

end.
