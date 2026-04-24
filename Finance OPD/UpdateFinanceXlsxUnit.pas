unit UpdateFinanceXlsxUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxButtonEdit, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdHTTP, IdMultipartFormData, CommonKHS,
  Menus, StdCtrls, cxButtons;

type
  TUpdateFinanceXlsxFrm = class(TForm)
    b_files: TcxButtonEdit;
    OpenDialog1: TOpenDialog;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure b_filesPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  UpdateFinanceXlsxFrm: TUpdateFinanceXlsxFrm;

implementation

{$R *.dfm}

procedure TUpdateFinanceXlsxFrm.b_filesPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  //
  //UploadExcelFile;
    if OpenDialog1.Execute then
      b_files.Text := OpenDialog1.FileName;
end;

procedure TUpdateFinanceXlsxFrm.FormCreate(Sender: TObject);
begin
  //edtCompanyCode.Text := '42';
  OpenDialog1.Filter := 'Excel Files (*.xlsx)|*.xlsx|All Files (*.*)|*.*';
  //memResult.Clear;
end;


end.
