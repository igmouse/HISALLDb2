unit frmARPictureUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxGridCardView, cxGridDBCardView, cxPC, Menus, StdCtrls, cxButtons, jpeg,
  EnDiGrph, EnMisc, EnScan, CommonKHS, ExtDlgs, DBClient, cxContainer,
  cxTextEdit, cxMemo, cxDBEdit, cxImage, cxEditRepositoryItems, siComp,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxNavigator, cxPCdxBarPopupMenu, cxGridCustomLayoutView;

type
  TSavePatientNevigator=(spnt_None, spnt_Add, spnt_AddNoHN, spnt_AddHurry, spnt_Edit, spnt_Del, spnt_Clear);
  TfrmARPicture = class(TForm)
    g_ar_pictureDBTableView1: TcxGridDBTableView;
    g_ar_picture: TcxGrid;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    g_ar_pictureDBTableView1Column1: TcxGridDBColumn;
    g_ar_pictureLevel1: TcxGridLevel;
    g_ar_pictureDBCardView1: TcxGridDBCardView;
    b_edit: TcxButton;
    b_add: TcxButton;
    b_scan: TcxButton;
    b_scan_setup: TcxButton;
    b_del: TcxButton;
    b_open_file: TcxButton;
    opd_pictures: TOpenPictureDialog;
    cds_pictures: TClientDataSet;
    ds_pictures: TDataSource;
    b_cancel: TcxButton;
    b_close: TcxButton;
    g_ar_pictureDBCardView1Row1: TcxGridDBCardViewRow;
    g_ar_pictureDBCardView1Row2: TcxGridDBCardViewRow;
    dbmo_memo: TcxDBMemo;
    b_save: TcxButton;
    EditRepository: TcxEditRepository;
    EditRepositoryImage: TcxEditRepositoryImageItem;
    EditRepositoryMemo: TcxEditRepositoryMemoItem;
    siLang1: TsiLang;
    procedure b_scan_setupClick(Sender: TObject);
    procedure b_scanClick(Sender: TObject);
    procedure b_open_fileClick(Sender: TObject);
    procedure b_addClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_delClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure g_ar_pictureDBCardView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    FHN: string;
    FARName: string;
    FARCode: string;
    FLHN: string;
    FPTNAME: string;
    froworder: integer;
    FNevigator: TSavePatientNevigator;
    { Private declarations }
    procedure OnAcquire( const DibHandle    : THandle;
                               const XDpi         : Word;
                               const YDpi         : Word;
                               const CallBackData : LongInt );
    procedure SetHN(const Value: string);
    procedure SetARCode(const Value: string);
    procedure SetARName(const Value: string);
    procedure SetLHN(const Value: string);
    procedure SetPTNAME(const Value: string);
    procedure Setroworder(const Value: integer);
    procedure SetNevigator(const Value: TSavePatientNevigator);
  public
    { Public declarations }
    property HN: string read FHN write SetHN;
    property LHN: string read FLHN write SetLHN;
    property PTNAME: string read FPTNAME write SetPTNAME;
    property ARName: string read FARName write SetARName;
    property ARCode: string read FARCode write SetARCode;
    property roworder: integer read froworder write Setroworder;
    property Nevigator: TSavePatientNevigator read FNevigator write SetNevigator default spnt_None;
    procedure SaveAll;
    procedure GetDB;
    procedure Ini;
  end;

var
  frmARPicture: TfrmARPicture;

function ARPictureExec(AHN, ALHN, AARCode, AARName, APTName: string): boolean;

implementation

uses dmMasterUnit, frmShowImageUnit;

{$R *.dfm}

function ARPictureExec(AHN, ALHN, AARCode, AARName, APTName: string): boolean;
begin
  frmARPicture := TfrmARPicture.Create(nil);
  with frmARPicture do
    try
      //Caption := ''
      HN := AHN;
      LHN := ALHN;
      ARCode := AARCode;
      PTName := APTName;
      ARName := AARName;
      roworder := -1;
      Ini;
      GetDB;
      Nevigator := spnt_None;
      frmARPicture.ShowModal;
    finally
      frmARPicture.free;
    end;
end;

procedure TfrmARPicture.b_addClick(Sender: TObject);
begin
  Nevigator := spnt_Add;
end;

procedure TfrmARPicture.b_cancelClick(Sender: TObject);
begin
  Nevigator := spnt_None;
end;

procedure TfrmARPicture.b_delClick(Sender: TObject);
begin
  Nevigator := spnt_Del;
end;

procedure TfrmARPicture.b_editClick(Sender: TObject);
begin
  Nevigator := spnt_Edit;
end;

procedure TfrmARPicture.b_open_fileClick(Sender: TObject);
var
  S: TMemoryStream;
  jpg: TJPEGImage;
  B: TBitmap;
  Ext: string;
begin
  if opd_pictures.Execute then
  begin
    S := TMemoryStream.Create;
    jpg := TJPEGImage.Create;
    B := TBitmap.Create;
    Ext := ExtractFileExt(opd_pictures.FileName);
    jpg.PixelFormat := jf8Bit;
    if UpperCase(ext)='.BMP' then
    begin
      B.LoadFromFile(opd_pictures.FileName);
      S.Clear;
      B.SaveToStream(S);
      jpg.Assign(B);
    end
    else
    if UpperCase(ext)='.JPG' then
    begin
      jpg.LoadFromFile(opd_pictures.FileName);
    end
    else
      exit;
    jpg.CompressionQuality := 50;
    jpg.JPEGNeeded;
    S.Clear;
    jpg.SaveToStream(S);
    S.Position := 0;
    try
      cds_pictures.FieldByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
      cds_pictures.FieldByName('op_hn').AsString := HN;
      cds_pictures.FieldByName('op_ar_cd').AsString := ARCode;
      TBlobField(cds_pictures.FieldByName('ar_image')).LoadFromStream(S);
      if cds_pictures.State=dsInsert then
      begin
        cds_pictures.FieldByName('PB_USER_CREATE').AsString := user.pb_user_cd;
        cds_pictures.FieldByName('PB_USER_LAST').AsString := user.pb_user_cd;
        cds_pictures.FieldByName('PB_USER_NOW').AsString := user.pb_user_cd;
      end
      else
      if cds_pictures.State=dsEdit then
      begin
        cds_pictures.FieldByName('PB_USER_LAST').AsString := cds_pictures.FieldByName('PB_USER_NOW').AsString;
        cds_pictures.FieldByName('PB_USER_NOW').AsString := user.pb_user_cd;
      end;
      //cds_pictures.Post;
      Roworder := Roworder-1;
    finally
      B.Free;
      jpg.Free;
      S.Free;
    end;
  end;
end;

procedure TfrmARPicture.b_saveClick(Sender: TObject);
begin
  Saveall;
end;

procedure TfrmARPicture.b_scanClick(Sender: TObject);
var
  ScanInfo: TScanInfo;
begin
  if not Scanner.IsConfigured then
  begin
    ShowMessage('A scanner is not configured on your computer');
    Exit;
  end;
  FillChar(ScanInfo, SizeOf(ScanInfo), 0);
  try
    ScanInfo.MultiPage := False;
    Self.Enabled := False;
    try
      Scanner.OpenSource;
      {$Warnings off}
      Scanner.AcquireWithSourceOpen(OnAcquire, LongInt(@ScanInfo));
      {$Warnings on}
    finally
      Scanner.CloseSource;
    end;
  finally
    Self.Enabled := true;
  end;
end;

procedure TfrmARPicture.b_scan_setupClick(Sender: TObject);
begin
  Scanner.SelectScanner;
end;

procedure TfrmARPicture.cxButton1Click(Sender: TObject);
begin
  Nevigator := spnt_Add;
end;

procedure TfrmARPicture.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  i: Word;
begin
  if Nevigator<>spnt_None then
  begin
    i := MessageDlg('ยังไม่มีการบันทึกข้อมูลคุณต้องการจะบันทึกหรือไม่?', mtWarning, [mbYes, mbNo, mbCancel], 0);
    case i of
      mrYes: begin
        SaveAll;
        CanClose := true;
      end;
      mrNo: begin
        CanClose := true;
      end;
      mrCancel: begin
        CanClose := false;
      end;
    end;
  end;
end;

procedure TfrmARPicture.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    ModalResult := id_cancel;
end;

procedure TfrmARPicture.GetDB;
var
  s: string;
begin
  cds_pictures.Close;
  s := 'select roworder, PB_CMP_CD, OP_HN, OP_AR_CD, AR_MEMO, AR_IMAGE, PB_USER_CREATE, '+
       'PB_USER_LAST, PB_USER_NOW from FNM_AR_IMAGE where pb_cmp_cd='''+
    user.pb_cmp_cd+''' and op_hn='''+HN+''' and OP_AR_CD='''+
    ARCode+''' and AR_STS='''' ';
  cds_pictures.CommandText := s;
  cds_pictures.Open;
end;

procedure TfrmARPicture.g_ar_pictureDBCardView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  S: TMemoryStream;
  jpg: TJPEGImage;
begin
  {if cds_pictures .Picture.Graphic=nil then
  begin
    exit;
  end;}
  S := TMemoryStream.Create;
  frmShowImage := TfrmShowImage.Create(application);
  TBlobField(cds_pictures.FieldByName('ar_image')).SaveToStream(s);
  s.Position := 0;
  jpg := TJPEGImage.Create;
  jpg.LoadFromStream(s);
  frmShowImage.im_id.Picture.Assign(jpg);
  try
    frmShowImage.Top := (frmShowImage.im_id.Picture.Graphic.Height div 2);
    frmShowImage.Left := (frmShowImage.im_id.Picture.Graphic.Width div 2);
    frmShowImage.Width := frmShowImage.im_id.Picture.Graphic.Width;
    frmShowImage.Height := frmShowImage.im_id.Picture.Graphic.Height;
    frmShowImage.ShowModal;
  finally
    frmShowImage.Free;
    jpg.Free;
    S.Free;
  end;
end;

procedure TfrmARPicture.Ini;
begin
  Caption := ARName;
end;

procedure TfrmARPicture.OnAcquire( const DibHandle    : THandle;
                               const XDpi         : Word;
                               const YDpi         : Word;
                               const CallBackData : LongInt );
var
  Graphic    : TDibGraphic;
  pScanInfo  : TpScanInfo;
  H: HBITMAP;
  B: TBitmap;
  Jpg: TJPEGImage;
  S: TMemoryStream;
begin
  {$WARNINGS OFF}
  pScanInfo := TpScanInfo(CallBackData);
  Graphic := TDibGraphic.Create;
  try
    Graphic.AssignFromDIBHandle(DibHandle);
    Graphic.XDotsPerInch := XDpi;
    Graphic.YDotsPerInch := YDpi;
    B := TBitmap.Create;
    B.Assign(Graphic);
    Jpg := TJPEGImage.Create;
    jpg.PixelFormat := jf8Bit;
    Jpg.Assign(B);
    S := TMemoryStream.Create;
    Jpg.SaveToStream(S);
    S.Position := 0;
    //cds_pictures.Insert;
    cds_pictures.FieldByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
    cds_pictures.FieldByName('op_hn').AsString := HN;
    cds_pictures.FieldByName('op_ar_cd').AsString := ARCode;
    TBlobField(cds_pictures.FieldByName('ar_image')).LoadFromStream(S);
    if cds_pictures.State=dsInsert then
    begin
      cds_pictures.FieldByName('PB_USER_CREATE').AsString := user.pb_user_cd;
      cds_pictures.FieldByName('PB_USER_LAST').AsString := user.pb_user_cd;
      cds_pictures.FieldByName('PB_USER_NOW').AsString := user.pb_user_cd;
    end
    else
    if cds_pictures.State=dsEdit then
    begin
      cds_pictures.FieldByName('PB_USER_LAST').AsString := cds_pictures.FieldByName('PB_USER_NOW').AsString;
      cds_pictures.FieldByName('PB_USER_NOW').AsString := user.pb_user_cd;
    end;
    Roworder := Roworder-1;
  finally
    Jpg.Free;
    B.Free;
    S.Free;
    Graphic.Free;
  end;
  {$WARNINGS ON}
end;

procedure TfrmARPicture.SaveAll;
var
  Delta: TClientDataSet;
begin
  if cds_pictures.State<>dsBrowse then
  begin
    cds_pictures.Post;
  end;
  cds_pictures.ApplyUpdates(-1);
  GetDB;
  //Delta := TClientDataSet.Create(self);
  //Delta := cds_pictures.Delta;
  //if True then
  
  Nevigator := spnt_None;
end;

procedure TfrmARPicture.SetARCode(const Value: string);
begin
  FARCode := Value;
end;

procedure TfrmARPicture.SetARName(const Value: string);
begin
  FARName := Value;
end;

procedure TfrmARPicture.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TfrmARPicture.SetLHN(const Value: string);
begin
  FLHN := Value;
end;

procedure TfrmARPicture.SetNevigator(const Value: TSavePatientNevigator);
begin
  FNevigator := Value;
  case Value of
    spnt_None: begin
      cds_pictures.Cancel;
      dbmo_memo.Enabled := false;
      b_scan.Enabled := false;
      b_open_file.Enabled := false;
      b_add.Enabled := true;
      b_edit.Enabled := not cds_pictures.IsEmpty;
      b_del.Enabled := true;
      b_cancel.Enabled := false;
      b_save.Enabled := false;
      b_open_file.Enabled := false;
      b_scan.Enabled := false;
      g_ar_picture.Enabled := true;
      dbmo_memo.Enabled := false;
    end;
    spnt_Add : begin
      dbmo_memo.Enabled := false;
      b_scan.Enabled := false;
      b_open_file.Enabled := false;
      b_add.Enabled := False;
      b_edit.Enabled := False;
      b_del.Enabled := false;
      b_cancel.Enabled := true;
      b_save.Enabled := true;
      b_open_file.Enabled := true;
      b_scan.Enabled := true;
      g_ar_picture.Enabled := false;
      dbmo_memo.Enabled := true;
      cds_pictures.Insert;
    end;
    spnt_Edit: begin
      dbmo_memo.Enabled := false;
      b_scan.Enabled := false;
      b_open_file.Enabled := false;
      b_add.Enabled := False;
      b_edit.Enabled := False;
      b_del.Enabled := false;
      b_cancel.Enabled := true;
      b_save.Enabled := true;
      b_open_file.Enabled := true;
      b_scan.Enabled := true;
      g_ar_picture.Enabled := false;
      dbmo_memo.Enabled := true;
      cds_pictures.Edit;
    end;
    spnt_Del : begin
      {dbmo_memo.Enabled := false;
      b_scan.Enabled := false;
      b_open_file.Enabled := false;
      b_add.Enabled := False;}
      cds_pictures.Delete;
      b_edit.Enabled := not cds_pictures.IsEmpty;
      cds_pictures.ApplyUpdates(-1);
      {b_del.Enabled := false;
      b_cancel.Enabled := false;
      b_save.Enabled := true;}
    end;
  end;

end;

procedure TfrmARPicture.SetPTNAME(const Value: string);
begin
  FPTNAME := Value;
end;

procedure TfrmARPicture.Setroworder(const Value: integer);
begin
  froworder := Value;
end;

end.
