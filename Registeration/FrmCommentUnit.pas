unit FrmCommentUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, StdCtrls,
  cxButtons, ExtCtrls;

type
  TFrmComment = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Memo_comment: TMemo;
    b_save: TcxButton;
    b_cancel: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmComment: TFrmComment;

implementation

{$R *.dfm}

uses OldPTReferUnit;

procedure TFrmComment.b_cancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmComment.b_saveClick(Sender: TObject);
begin
  if Trim(Memo_comment.Text) = '' then
  begin
    ShowMessage('ระบุเหตุผลก่อนบันทึก ความยาวไม่น้อยกว่า 5 ตัวอักษร');
    Memo_comment.SetFocus;
    exit;
  end;

  if length(Trim(Memo_comment.Text)) < 5 then
  begin
    ShowMessage('ระบุเหตุผลต้องไม่น้อยกว่า 5 ตัวอักษร');
    Memo_comment.SetFocus;
    exit;
  end;

  ModalResult := mrOk;
end;

procedure TFrmComment.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  Action := caFree;
//  FreeAndNil(FrmComment);
end;

procedure TFrmComment.FormShow(Sender: TObject);
begin
  Memo_comment.Lines.Clear;
  Memo_comment.SetFocus;
end;

end.
