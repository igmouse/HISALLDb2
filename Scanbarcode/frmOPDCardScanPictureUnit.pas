unit frmOPDCardScanPictureUnit;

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
  cxTextEdit, cxMemo, cxDBEdit, cxImage, cxEditRepositoryItems, cxSplitter,
  ExtCtrls, AdvPicture, EnImgScr, Buttons, RzBorder, EnTifGr,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  ScanBarcode,
  ZBar, EnTransf,
  magick_wand, Math,
  ImageMagick, cxMaskEdit, cxSpinEdit, Generics.Collections, ActnList,
  IdMultipartFormData,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, IdHTTP,
  cxExtEditRepositoryItems, cxLabel, cxProgressBar, cxDBEditRepository,
  DataTypeIdUnit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  PatientInformationUnit, cxCheckBox, frmScanInformationUnit, cxCalendar, Grids,
  DBGrids, ImgList, IdCoder, IdCoderQuotedPrintable, IdCoder3to4, IdCoder00E,
  IdCoderUUE, dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, cxNavigator, cxGridCustomLayoutView;
// , ScanBarcodeUnit;

type

  TSavePatientNevigator = (spnt_None, spnt_Add, spnt_AddNoHN, spnt_AddHurry,
    spnt_Edit, spnt_Del, spnt_Clear);

  TfrmOPDCardScanPicture = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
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
    b_save: TcxButton;
    EditRepository: TcxEditRepository;
    EditRepositoryImage: TcxEditRepositoryImageItem;
    EditRepositoryMemo: TcxEditRepositoryMemoItem;
    cds_insert: TClientDataSet;
    Panel1: TPanel;
    g_ar_picture: TcxGrid;
    g_ar_pictureDBCardView1: TcxGridDBCardView;
    g_ar_pictureDBCardViewImage: TcxGridDBCardViewRow;
    g_ar_pictureDBCardViewMemo: TcxGridDBCardViewRow;
    g_ar_pictureLevel1: TcxGridLevel;
    cxSplitter1: TcxSplitter;
    Panel2: TPanel;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    RzLEDDisplay1: TRzLEDDisplay;
    cxButton1: TcxButton;
    se_Zoom: TcxSpinEdit;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    ActionList1: TActionList;
    acSaveAll: TAction;
    HTTP: TIdHTTP;
    EditRepositoryLabel: TcxEditRepositoryLabel;
    spZoom100: TSpeedButton;
    spZoom200: TSpeedButton;
    spZoom300: TSpeedButton;
    spZoom400: TSpeedButton;
    SpeedButton1: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton6: TSpeedButton;
    seZoom: TcxSpinEdit;
    cxLabel1: TcxLabel;
    cxLabel3: TcxLabel;
    ProgressBar: TcxProgressBar;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxProgressBar1: TcxProgressBar;
    g_ar_pictureDBCardViewPage: TcxGridDBCardViewRow;
    EditRepositoryTypeId: TcxEditRepositoryLookupComboBoxItem;
    cds_typeid: TClientDataSet;
    ds_typeid: TDataSource;
    g_ar_pictureDBCardViewTypeId: TcxGridDBCardViewRow;
    cxLabel2: TcxLabel;
    cbTypeIdDefault: TcxComboBox;
    EditRepositoryVisitActive: TcxEditRepositoryCheckBoxItem;
    EditRepositoryVisitNumber: TcxEditRepositorySpinItem;
    EditRepositoryVisitDate: TcxEditRepositoryDateItem;
    EditRepositoryAssignNumber: TcxEditRepositorySpinItem;
    EditRepositoryAssignDate: TcxEditRepositoryDateItem;
    g_ar_pictureDBCardViewVisitNumber: TcxGridDBCardViewRow;
    g_ar_pictureDBCardViewVisitDate: TcxGridDBCardViewRow;
    g_ar_pictureDBCardViewAssignNumber: TcxGridDBCardViewRow;
    g_ar_pictureDBCardViewAssignDate: TcxGridDBCardViewRow;
    g_ar_pictureDBCardViewHospitalNumber: TcxGridDBCardViewRow;
    g_ar_pictureDBCardViewCompany: TcxGridDBCardViewRow;
    cds_company: TClientDataSet;
    ds_company: TDataSource;
    cxStyleRepository2: TcxStyleRepository;
    cxStyle3: TcxStyle;
    g_ar_pictureDBCardViewAdmisionNumber: TcxGridDBCardViewRow;
    cds_temp: TClientDataSet;
    g_ar_pictureLevel2: TcxGridLevel;
    g_ar_pictureDBTableView1: TcxGridDBTableView;
    g_ar_pictureDBTableViewCompany: TcxGridDBColumn;
    g_ar_pictureDBTableViewHospitalNumber: TcxGridDBColumn;
    g_ar_pictureDBTableViewVisitNumber: TcxGridDBColumn;
    g_ar_pictureDBTableViewVisitDate: TcxGridDBColumn;
    g_ar_pictureDBTableViewAssignNumber: TcxGridDBColumn;
    g_ar_pictureDBTableViewAssignDate: TcxGridDBColumn;
    g_ar_pictureDBTableViewAdmisionNumber: TcxGridDBColumn;
    bChangeView: TcxButton;
    g_ar_pictureDBTableViewTypeId: TcxGridDBColumn;
    cds_CheckTypeId: TClientDataSet;
    bSetProfile: TcxButton;
    ds_CheckTypeId: TDataSource;
    cxImageList1: TcxImageList;
    IdEncoderQuotedPrintable1: TIdEncoderQuotedPrintable;
    IdEncoderUUE1: TIdEncoderUUE;
    g_ar_pictureDBCardView1ID: TcxGridDBCardViewRow;
    cxButton5: TcxButton;
    ListBox1: TListBox;
    cbFeedMode: TcxCheckBox;
    isbShow: TImageScrollBox;
    cb_showui: TcxCheckBox;
    b_Clear: TcxButton;
    g_ar_pictureDBCardViewRequestNumber: TcxGridDBCardViewRow;
    g_ar_pictureDBCardViewRequestAdditional: TcxGridDBCardViewRow;
    cds_custom: TClientDataSet;
    procedure b_scan_setupClick(Sender: TObject);
    procedure b_scanClick(Sender: TObject);
    procedure b_open_fileClick(Sender: TObject);
    procedure b_addClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_delClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure g_ar_pictureDBCardView1CellDblClick
      (Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure cds_picturesAfterScroll(DataSet: TDataSet);
    procedure cxDBImage1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure SpeedButton1Click(Sender: TObject);
    procedure se_ZoomPropertiesChange(Sender: TObject);
    procedure bZoomClick(Sender: TObject);
    procedure acSaveAllExecute(Sender: TObject);
    procedure g_ar_pictureDBCardView1Row3GetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure spZoom100Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButton4Click(Sender: TObject);
    procedure isbShowZoomChange(const Sender: TImageScrollBox;
      const Zoom: Single);
    procedure seZoomPropertiesChange(Sender: TObject);
    procedure g_ar_pictureDBCardView1DragOver(Sender, Source: TObject;
      X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure g_ar_pictureDBCardView1StartDrag(Sender: TObject;
      var DragObject: TDragObject);
    procedure g_ar_pictureDBCardView1DragDrop(Sender, Source: TObject;
      X, Y: Integer);
    procedure cbTypeIdDefaultPropertiesChange(Sender: TObject);
    procedure EditRepositoryVisitActivePropertiesChange(Sender: TObject);
    procedure cds_picturesAfterDelete(DataSet: TDataSet);
    procedure bChangeViewClick(Sender: TObject);
    procedure bSetProfileClick(Sender: TObject);

    procedure g_ar_pictureDBTableView1CellDblClick
      (Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxButton5Click(Sender: TObject);
    procedure cbFeedModePropertiesChange(Sender: TObject);
    procedure cds_picturesBeforeDelete(DataSet: TDataSet);
    procedure b_ClearClick(Sender: TObject);
  private
    FHN: string;
    FARName: string;
    FARCode: string;
    FLHN: string;
    FPTNAME: string;
    froworder: Integer;
    FNevigator: TSavePatientNevigator;
    FCompanyCode: string;
    FUndoGraphic: TDibGraphic;
    AKeys: Variant;
    FDefaultTypeId: Integer;
    FPatientInfo: TPatientInformation;
    FIsDisableControl: Boolean;
    { Private declarations }
    procedure OnAcquire(const DibHandle: THandle; const XDpi: Word;
      const YDpi: Word; const CallBackData: LongInt);
    procedure SetHN(const Value: string);
    procedure SetARCode(const Value: string);
    procedure SetARName(const Value: string);
    procedure SetLHN(const Value: string);
    procedure SetPTNAME(const Value: string);
    procedure Setroworder(const Value: Integer);
    procedure SetNevigator(const Value: TSavePatientNevigator);
    procedure SetCompanyCode(const Value: string);
    procedure Rotate(r: Integer);
    procedure OnProgress(const Sender: TObject; const PercentProgress: Byte);
    procedure SetOrderValue(DS: TDataSet; AValue: Variant);
    procedure ReorderRows(AView: TcxGridTableView;
      ADestRow: TcxCustomGridRecord);
    procedure SetDefaultTypeId(const Value: Integer);
    procedure SetPatientInfo(const Value: TPatientInformation);
    procedure SetIsDisableControl(const Value: Boolean);
    procedure SendAlertData;
  public
    { Public declarations }
    function getDateStr(date: TDateTime): String;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property HN: string read FHN write SetHN;
    property LHN: string read FLHN write SetLHN;
    property PTNAME: string read FPTNAME write SetPTNAME;
    property ARName: string read FARName write SetARName;
    property ARCode: string read FARCode write SetARCode;
    property DefaultTypeId: Integer read FDefaultTypeId write SetDefaultTypeId;
    property roworder: Integer read froworder write Setroworder;
    property Nevigator
      : TSavePatientNevigator read FNevigator write SetNevigator
      default spnt_None;
    property PatientInfo: TPatientInformation read FPatientInfo write
      SetPatientInfo;
    property IsDisableControl: Boolean read FIsDisableControl write
      SetIsDisableControl;
    procedure SaveAll;
    procedure GetDB;
    procedure SetDB;
    procedure Ini;
    procedure UpdateStatus;
    procedure SendPostData;
    procedure SendPostData1;
    function RecallGobalHN: Boolean;
    procedure Profile;
    procedure UpdateState;
    function ParchScan(Mem: TMemoryStream; var leg: integer): TPatientInformation;
  end;

var
  frmOPDCardScanPicture: TfrmOPDCardScanPicture;

function OPDCardScanPictureExec(CompanyCode, HN, LHN, PTNAME: string): Boolean;
//function OPDCardScanPictureExec1(CompanyCode, HN, LHN, PTNAME: string): Boolean;
function OPDCardScanPictureExecEx: Boolean;

function GetStringToDateTime(d: string): TDateTime;

implementation

uses dmMasterUnit, frmProgressUnit, SelectOPDUnit;
{$R *.dfm}

function GetStringToDateTime(d: string): TDateTime;
var
  yy, mm, dd: string;
begin
  yy := inttostr(strtoint('20' + Copy(d, 1, 2)) + 543);
  // yy := inttostr(strtoint('20' + Copy(d, 1, 2)));
  mm := Copy(d, 3, 2);
  dd := Copy(d, 5, 2);
  result := VarToDateTime(dd + '/' + mm + '/' + yy);
end;

// function OPDCardScanPictureExec(CompanyCode, HN, LHN, PTName: string;  TypeIds: TList<TDataTypeId>): boolean;
function OPDCardScanPictureExec(CompanyCode, HN, LHN, PTNAME: string): Boolean;
var
  AGraphicClass: TGraphicClass;
  i: Integer;
  TypeId: TDataTypeId;
begin
  frmOPDCardScanPicture := TfrmOPDCardScanPicture.Create(nil);
  frmOPDCardScanPicture.CompanyCode := CompanyCode;
  frmOPDCardScanPicture.HN := HN;
  frmOPDCardScanPicture.LHN := LHN;
  frmOPDCardScanPicture.PTNAME := PTNAME;
  frmOPDCardScanPicture.PatientInfo := TPatientInformation.Create;
  frmOPDCardScanPicture.PatientInfo.CompanyCode := CompanyCode;
  frmOPDCardScanPicture.PatientInfo.HospitalNumber := HN;
  frmOPDCardScanPicture.roworder := 1;
  frmOPDCardScanPicture.Caption := 'Scan OPD Card : HN : ' + LHN + ' ' + PTNAME;
  // frmOPDCardScanPicture.cds_typeid.CreateDataSet;
  RegisterGraphicClass(TTiffGraphic);
  frmOPDCardScanPicture.cds_typeid.CommandText :=
    'select id as TypeId, description from opm_type order by id';
  frmOPDCardScanPicture.cds_typeid.Open;
  frmOPDCardScanPicture.cds_typeid.First;
  frmOPDCardScanPicture.cds_CheckTypeId.CommandText :=
    'select ''0''||ltrim(rtrim(char(id)))||''X'' as TypeId, description, status from opm_type order by id';
  frmOPDCardScanPicture.cds_CheckTypeId.Open;
  frmOPDCardScanPicture.cds_company.CommandText :=
    'select * from PBM_CMP order by pb_cmp_id';
  frmOPDCardScanPicture.cds_company.Open;
  frmOPDCardScanPicture.cds_company.First;
  try
    frmOPDCardScanPicture.cbTypeIdDefault.Properties.BeginUpdate;
    frmOPDCardScanPicture.cds_typeid.DisableControls;
    while not frmOPDCardScanPicture.cds_typeid.Eof do
    begin
      frmOPDCardScanPicture.cbTypeIdDefault.Properties.Items.Add
        (frmOPDCardScanPicture.cds_typeid.FieldByName('description').AsString);
      frmOPDCardScanPicture.cds_typeid.Next;
    end;
    frmOPDCardScanPicture.DefaultTypeId := 1;
  finally
    frmOPDCardScanPicture.cbTypeIdDefault.Properties.EndUpdate;
    frmOPDCardScanPicture.cds_typeid.EnableControls;
  end;
  frmOPDCardScanPicture.cbTypeIdDefault.ItemIndex := 1;
  try
    frmOPDCardScanPicture.EditRepositoryImage.Properties.GraphicClassName :=
      'TTiffGraphic';
    frmOPDCardScanPicture.ShowModal;
  finally
    frmOPDCardScanPicture.cds_typeid.Close;
    frmOPDCardScanPicture.free;
  end;
end;

function OPDCardScanPictureExecEx: Boolean;
var
  AGraphicClass: TGraphicClass;
  i: Integer;
  TypeId: TDataTypeId;
begin
  //Scanner.ShowUI := false;
  frmOPDCardScanPicture := TfrmOPDCardScanPicture.Create(nil);
  // frmOPDCardScanPicture.CompanyCode := CompanyCode;
  // frmOPDCardScanPicture.HN := HN;
  // frmOPDCardScanPicture.LHN := LHN;
  // frmOPDCardScanPicture.PTNAME := PTNAME;
  frmOPDCardScanPicture.PatientInfo := TPatientInformation.Create;
  frmOPDCardScanPicture.PatientInfo.CompanyCode := User.pb_cmp_cd;
  // frmOPDCardScanPicture.PatientInfo.HospitalNumber := HN;
  frmOPDCardScanPicture.roworder := 1;
  frmOPDCardScanPicture.Caption := 'Scan OPD Card';
  // frmOPDCardScanPicture.cds_typeid.CreateDataSet;
  RegisterGraphicClass(TTiffGraphic);
  frmOPDCardScanPicture.cds_typeid.CommandText :=
    'select id as TypeId, description from opm_type order by id';
  frmOPDCardScanPicture.cds_typeid.Open;
  frmOPDCardScanPicture.cds_typeid.First;
  frmOPDCardScanPicture.cds_company.CommandText :=
    'select * from PBM_CMP order by pb_cmp_id';
  frmOPDCardScanPicture.cds_company.Open;
  frmOPDCardScanPicture.cds_company.First;
  frmOPDCardScanPicture.IsDisableControl := false;
  frmOPDCardScanPicture.cds_CheckTypeId.CommandText :=
    'select ltrim(rtrim(char(id))) as TypeId, description, status from opm_type order by id';
  frmOPDCardScanPicture.cds_CheckTypeId.Open;
  try
    frmOPDCardScanPicture.cbTypeIdDefault.Properties.BeginUpdate;
    frmOPDCardScanPicture.cds_typeid.DisableControls;
    while not frmOPDCardScanPicture.cds_typeid.Eof do
    begin
      frmOPDCardScanPicture.cbTypeIdDefault.Properties.Items.Add
        (frmOPDCardScanPicture.cds_typeid.FieldByName('description').AsString);
      frmOPDCardScanPicture.cds_typeid.Next;
    end;
    frmOPDCardScanPicture.DefaultTypeId := 1;
  finally
    frmOPDCardScanPicture.cbTypeIdDefault.Properties.EndUpdate;
    frmOPDCardScanPicture.cds_typeid.EnableControls;
  end;
  frmOPDCardScanPicture.cbTypeIdDefault.ItemIndex := 1;
  try
    frmOPDCardScanPicture.EditRepositoryImage.Properties.GraphicClassName :=
      'TTiffGraphic';
    frmOPDCardScanPicture.ShowModal;
  finally
    frmOPDCardScanPicture.cds_typeid.Close;
    //frmOPDCardScanPicture.free;
    FreeAndNil(frmOPDCardScanPicture);
  end;
end;

procedure TfrmOPDCardScanPicture.b_addClick(Sender: TObject);
begin
  Nevigator := spnt_Add;
end;

procedure TfrmOPDCardScanPicture.b_cancelClick(Sender: TObject);
begin
  Nevigator := spnt_None;
end;

procedure TfrmOPDCardScanPicture.b_ClearClick(Sender: TObject);
var
  Image: TBitmap;
begin
  Scanner.Threshold := 255;
  cds_pictures.Close;
  cds_pictures.CreateDataSet;
  cds_pictures.Open;
  acSaveAll.Enabled := cds_pictures.RecordCount > 0;
  roworder := 1;
  FUndoGraphic := TDibGraphic.Create;
  Image := TBitmap.Create;
  cxImageList1.GetBitmap(0, Image);
  bChangeView.Glyph := Image;
  Image.free;
  RzLEDDisplay1.Caption := '0';
  isbShow.Clear;
  //PatientInfo := TPatientInformation.Create;
  PatientInfo.CompanyCode := CompanyCode;
  PatientInfo.HospitalNumber := '';
  PatientInfo.TypeId := 0;
  PatientInfo.HospitalLocalNumber := '';
  PatientInfo.VisitNumber := 0;
  PatientInfo.AssignNumber := 0;
end;

procedure TfrmOPDCardScanPicture.b_delClick(Sender: TObject);
begin
  Nevigator := spnt_Del;
end;

procedure TfrmOPDCardScanPicture.b_editClick(Sender: TObject);
begin
  Nevigator := spnt_Edit;
end;

procedure TfrmOPDCardScanPicture.b_open_fileClick(Sender: TObject);
var
  S: TMemoryStream;
  J: TJPEGImage;
  B: TBitmap;
  Ext, LHN: string;
  G: TGUID;
  Tiff: TTiffGraphic;
  i, jx, leg: Integer;
  SL: TStringList;
  ST: string;
  PTI: TPatientInformation;
  bookmark: TBookmark;
  row: Integer;
  str: string;
begin
  if opd_pictures.Execute then
  begin
    cds_pictures.DisableControls;
    S := TMemoryStream.Create;
    try
      for i := 0 to opd_pictures.Files.count - 1 do
      begin
        S.Clear;
        if UpperCase(ExtractFileExt(opd_pictures.Files[i])) = '.BMP' then
        begin
          try
            B := TBitmap.Create;
            B.LoadFromFile(opd_pictures.Files[i]);
            Tiff := TTiffGraphic.Create;
            Tiff.Assign(B);
            S.Position := 0;
            Tiff.SaveToStream(S);
          finally
            Tiff.free;
            B.free;
          end;
        end
        else if UpperCase(ExtractFileExt(opd_pictures.Files[i])) = '.JPG' then
        begin
          try
            J := TJPEGImage.Create;
            J.LoadFromFile(opd_pictures.Files[i]);
            Tiff := TTiffGraphic.Create;
            Tiff.Assign(J);
            S.Position := 0;
            Tiff.SaveToStream(S);
          finally
            J.free;
            Tiff.free;
          end;
        end
        else if UpperCase(ExtractFileExt(opd_pictures.Files[i])) = '.TIF' then
        begin
          try
            Tiff := TTiffGraphic.Create;
            Tiff.LoadFromFile(opd_pictures.Files[i]);
            S.Position := 0;
            Tiff.SaveToStream(S);
          finally
            Tiff.free;
          end;
        end;

        S.Position := 0;
        try
          cds_pictures.Append;
          //bookmark := cds_pictures.GetBookmark;
          cds_pictures.FieldByName('roworder').AsInteger := roworder;
          cds_pictures.FieldByName('ID').AsInteger := roworder;
          row := roworder;
          TBlobField(cds_pictures.FieldByName('Image')).LoadFromStream(S);
          try
            S.Position := 0;
            PTI := ParchScan(S, leg);
            if (leg=15) then
            begin
              try
                cds_custom.Close;
                cds_custom.CommandText := 'select * from v_scanner_local where ip_cmp_cd='''+User.pb_cmp_cd+''' and ip_an='''+PTI.AdmisionNumber+'''';
                cds_custom.Open;
                cds_custom.first;
                PTI.HospitalNumber := cds_custom.FieldByName('op_hn').asString;
                PTI.HospitalLocalNumber := cds_custom.FieldByName('op_hn_local').asString;
                PTI.VisitNumber := cds_custom.FieldByName('op_vt_no').AsInteger;
                PTI.VisitDate := cds_custom.FieldByName('op_vt_date').AsDateTime;
                PTI.AssignNumber := cds_custom.FieldByName('op_asgn_no').AsInteger;
                PTI.AssignDate := cds_custom.FieldByName('op_asgn_date').AsDateTime;
                PTI.AdmisionNumber := cds_custom.FieldByName('ip_an').AsString;
              finally
                cds_custom.Close;
              end;

            end;
            //else
            if leg<>0 then
            begin
              cds_pictures.FieldByName('HospitalNumber').AsString := PTI.HospitalNumber;
              cds_pictures.FieldByName('CompanyCode').AsString := PTI.CompanyCode;
              cds_pictures.FieldByName('LocalHN').AsString := PTI.HospitalLocalNumber;
              cds_pictures.FieldByName('AdmisionNumber').AsString := PTI.AdmisionNumber;
              cds_pictures.FieldByName('TypeId').AsInteger := PTI.TypeId;
              cds_pictures.FieldByName('VisitNumber').AsInteger := PTI.VisitNumber;
              cds_pictures.FieldByName('VisitDate').AsDateTime := PTI.VisitDate;
              cds_pictures.FieldByName('AssignNumber').AsInteger := PTI.AssignNumber;
              cds_pictures.FieldByName('AssignDate').AsDateTime := PTI.AssignDate;

              if cbFeedMode.Checked then
              begin
                PatientInfo.CompanyCode := PTI.CompanyCode;
                PatientInfo.HospitalNumber := PTI.HospitalNumber;
                PatientInfo.HospitalLocalNumber := PTI.HospitalLocalNumber;
                PatientInfo.TypeId := PTI.TypeId;
                PatientInfo.VisitNumber := PTI.VisitNumber;
                PatientInfo.VisitDate := PTI.VisitDate;
                PatientInfo.AssignNumber := PTI.AssignNumber;
                PatientInfo.AssignDate := PTI.AssignDate;
                PatientInfo.AdmisionNumber := PTI.AdmisionNumber;
                //art add
                PatientInfo.OLabType := PTI.OLabType;
                PatientInfo.OLabNum := PTI.OLabNum;
                PatientInfo.OLabCode := PTI.OLabCode;
                //end art add
              end;
            end;
          finally
            FreeAndNil(PTI);
          end;
          if cds_pictures.FieldByName('LocalHN').AsString = '' then
          begin
            cds_pictures.FieldByName('LocalHN').AsString :=
              PatientInfo.HospitalLocalNumber;
          end;

          if cds_pictures.FieldByName('AdmisionNumber').AsString = '' then
          begin
            cds_pictures.FieldByName('AdmisionNumber').AsString :=
              PatientInfo.AdmisionNumber;
          end;

          if cds_pictures.FieldByName('TypeId').IsNull then
          begin
            cds_pictures.FieldByName('TypeId').AsInteger := PatientInfo.TypeId;
          end;

          if cds_pictures.FieldByName('CompanyCode').IsNull then
          begin
            cds_pictures.FieldByName('CompanyCode').AsString :=
              PatientInfo.CompanyCode;
          end;


          //art add
          if cds_pictures.FieldByName('RequestType').AsString = '' then
          begin
            cds_pictures.FieldByName('RequestType').AsString := PatientInfo.OLabType;
          end;

          if cds_pictures.FieldByName('RequestNumber').AsString = '' then
          begin
            cds_pictures.FieldByName('RequestNumber').AsString := PatientInfo.OLabNum;
          end;

          if cds_pictures.FieldByName('RequestAdditional').AsString = '' then
          begin
            cds_pictures.FieldByName('RequestAdditional').AsString := PatientInfo.OLabCode;
          end;
          //end art add

          if cds_pictures.FieldByName('TypeId').AsInteger <> 1 then
          begin
            if cds_pictures.FieldByName('VisitNumber').AsInteger = 0 then
            begin
              cds_pictures.FieldByName('VisitNumber').AsInteger :=
                PatientInfo.VisitNumber;
            end;
            if cds_pictures.FieldByName('VisitDate').IsNull then
            begin
              if FormatDateTime('yyyymmdd', PatientInfo.VisitDate)
                <> '18991230' then
                cds_pictures.FieldByName('VisitDate').AsDateTime :=
                  PatientInfo.VisitDate;
            end;
            if cds_pictures.FieldByName('AssignNumber').AsInteger = 0 then
            begin
              cds_pictures.FieldByName('AssignNumber').AsInteger :=
                PatientInfo.AssignNumber;
            end;
            if cds_pictures.FieldByName('AssignDate').IsNull then
            begin
              if FormatDateTime('yyyymmdd', PatientInfo.AssignDate)
                <> '18991230' then
                cds_pictures.FieldByName('AssignDate').AsDateTime :=
                  PatientInfo.AssignDate;
            end;

          end;

          cds_pictures.FieldByName('ImageFile').AsString := CreateGuid + '.tif';
          // cds_pictures.FieldByName('TypeId').AsInteger := DefaultTypeId + 1;
          cds_pictures.Post;
          roworder := roworder + 1;
        finally
          // S.Free;
        end;
      end;
    finally
      S.free;
      //cds_pictures.FieldByName('roworder').AsInteger
      cds_pictures.Locate('roworder', row, []);
      //cds_pictures.GotoBookmark(bookmark);
      cds_pictures.EnableControls;
      UpdateStatus;
    end;
  end;
end;

procedure TfrmOPDCardScanPicture.b_scanClick(Sender: TObject);
var
  ScanInfo: TScanInfo;
begin
  Scanner.ShowUI := true;
  if not Scanner.IsConfigured then
  begin
    ShowMessage('A scanner is not configured on your computer');
    Exit;
  end;
  FillChar(ScanInfo, SizeOf(ScanInfo), 0);
  try
    ScanInfo.MultiPage := false;
    Self.Enabled := false;
    cds_pictures.DisableControls;
    /// cds_pictures.DisableControls;
    /// /cds_pictures.AfterScroll := nil;    ///
    try
      cds_pictures.AfterScroll := nil;
      g_ar_pictureDBCardView1.OptionsView.ScrollBars := ssNone;
      Scanner.OpenSource;
{$WARNINGS off}
      Scanner.AcquireWithSourceOpen(OnAcquire, LongInt(@ScanInfo));
{$WARNINGS on}
    finally
      Scanner.CloseSource;
      cds_pictures.AfterScroll := cds_picturesAfterScroll;
      g_ar_pictureDBCardView1.OptionsView.ScrollBars := ssBoth;
    end;
  finally
    Self.Enabled := true;
    cds_pictures.Last;
    /// cds_picturesAfterScroll(cds_pictures);
    /// cds_pictures.AfterScroll := cds_picturesAfterScroll;
    /// cds_pictures.EnableControls;
    // RzLEDDisplay1.Caption := inttostr(cds_pictures.RecordCount);
    // RzLEDDisplay1.Caption := inttostr(cds_pictures.RecordCount);
    cds_pictures.EnableControls;
    UpdateStatus;
  end;
end;

procedure TfrmOPDCardScanPicture.b_scan_setupClick(Sender: TObject);
begin
  Scanner.SelectScanner;
end;

procedure TfrmOPDCardScanPicture.cxButton1Click(Sender: TObject);
begin
  Nevigator := spnt_Add;
end;

procedure TfrmOPDCardScanPicture.cxButton5Click(Sender: TObject);
var
  i: Integer;
begin
  ListBox1.Items.Clear;
  for i := 0 to g_ar_pictureDBCardView1.ViewData.CardCount - 1 do
  begin
    ListBox1.Items.Add(g_ar_pictureDBCardView1.ViewData.Cards[i].Values[0])
    // ListBox1.Items.Add( cxGrid1DBTableView1.ViewData.Rows[i].DisplayTexts[0]);
    // ListBox1.Items.Add(g_ar_pictureDBCardView1.ViewData.Rows[i].Values[2]);
    // ListBox1.Items.Add(inttostr(cxGrid1DBTableView1.ViewData.Rows[i].Index));
  end;
end;

procedure TfrmOPDCardScanPicture.bChangeViewClick(Sender: TObject);
var
  Image: TBitmap;
begin
  if not bChangeView.Down then
  begin
    g_ar_picture.ActiveLevel := g_ar_pictureLevel1;
    Image := TBitmap.Create;
    cxImageList1.GetBitmap(0, Image);
    bChangeView.Glyph := Image;
    Image.free;
  end
  else
  begin
    g_ar_picture.ActiveLevel := g_ar_pictureLevel2;
    Image := TBitmap.Create;
    cxImageList1.GetBitmap(1, Image);
    bChangeView.Glyph := Image;
    Image.free;
  end;
end;

procedure TfrmOPDCardScanPicture.bSetProfileClick(Sender: TObject);
var
  B: TBookmark;
begin
  frmSelectOPD := TfrmSelectOPD.Create(Self);
  try
    frmSelectOPD.eHn.Text := cds_pictures.FieldByName('LocalHN').AsString;
    if cds_pictures.FieldByName('TypeId').AsInteger > 0 then
    begin
      // cds_CheckTypeId.Locate('TypeId', cds_pictures.FieldByName('TypeId').AsInteger, []);
      frmSelectOPD.eTypeId.Text := cds_pictures.FieldByName('TypeId').AsString;
    end;
    frmSelectOPD.eTypeId.ExitControl;
    frmSelectOPD.seVisitNumber.Value := cds_pictures.FieldByName('VisitNumber')
      .AsInteger;
    if not cds_pictures.FieldByName('VisitDate').IsNull then
      frmSelectOPD.deVisitDate.Date := cds_pictures.FieldByName('VisitDate')
        .AsDateTime;
    frmSelectOPD.seAssignNumber.Value := cds_pictures.FieldByName
      ('AssignNumber').AsInteger;
    if not cds_pictures.FieldByName('AssignDate').IsNull then
      frmSelectOPD.deAssignDate.Date := cds_pictures.FieldByName('AssignDate')
        .AsDateTime;
    if frmSelectOPD.ShowModal = ID_OK then
    begin
      if frmSelectOPD.cbAll.Checked then
      begin
        try
          B := cds_pictures.GetBookmark;
          cds_pictures.First;
          cds_pictures.DisableControls;
          IsDisableControl := true;
          while not cds_pictures.Eof do
          begin
            cds_pictures.Edit;
            cds_pictures.FieldByName('LocalHN').AsString :=
              frmSelectOPD.eHn.Text;
            cds_pictures.FieldByName('TypeId').AsString :=
              frmSelectOPD.eTypeId.Text;
            cds_CheckTypeId.Locate('TypeId', frmSelectOPD.eTypeId.Text, []);
            if cds_CheckTypeId.FieldByName('status').AsString <> 'T' then
            begin
              cds_pictures.FieldByName('VisitNumber').AsString :=
                frmSelectOPD.seVisitNumber.Text;
              cds_pictures.FieldByName('VisitDate').AsDateTime :=
                frmSelectOPD.deVisitDate.Date;
              cds_pictures.FieldByName('AssignNumber').AsString :=
                frmSelectOPD.seAssignNumber.Text;
              cds_pictures.FieldByName('AssignDate').AsDateTime :=
                frmSelectOPD.deAssignDate.Date;
            end
            else
            begin
              cds_pictures.FieldByName('VisitNumber').AsInteger := 0;
              cds_pictures.FieldByName('VisitDate').Clear;
              cds_pictures.FieldByName('AssignNumber').AsInteger := 0;
              cds_pictures.FieldByName('AssignDate').Clear;
            end;
            cds_pictures.Post;
            cds_pictures.Next;
          end;
        finally
          IsDisableControl := false;
          cds_pictures.EnableControls;
          cds_pictures.Bookmark := B;
        end;
      end
      else
      begin
        cds_pictures.Edit;
        cds_pictures.FieldByName('LocalHN').AsString := frmSelectOPD.eHn.Text;
        cds_pictures.FieldByName('TypeId').AsString :=
          frmSelectOPD.eTypeId.Text;
        cds_CheckTypeId.Locate('TypeId', frmSelectOPD.eTypeId.Text, []);
        if cds_CheckTypeId.FieldByName('status').AsString <> 'T' then
        begin
          cds_pictures.FieldByName('VisitNumber').AsString :=
            frmSelectOPD.seVisitNumber.Text;
          cds_pictures.FieldByName('VisitDate').AsDateTime :=
            frmSelectOPD.deVisitDate.Date;
          cds_pictures.FieldByName('AssignNumber').AsString :=
            frmSelectOPD.seAssignNumber.Text;
          cds_pictures.FieldByName('AssignDate').AsDateTime :=
            frmSelectOPD.deAssignDate.Date;
        end
        else
        begin
          cds_pictures.FieldByName('VisitNumber').AsInteger := 0;
          cds_pictures.FieldByName('VisitDate').Clear;
          cds_pictures.FieldByName('AssignNumber').AsInteger := 0;
          cds_pictures.FieldByName('AssignDate').Clear;
        end;
        cds_pictures.Post;
      end;
    end;
  finally
    frmSelectOPD.free;
  end;
end;


function TfrmOPDCardScanPicture.getDateStr(date: TDateTime): String;
var
  str : String;
  myYear, myMonth, myDay : Word;
begin
  str := formatdatetime('mmdd', date);
  DecodeDate(date, myYear, myMonth, myDay);
  result := inttostr(myYear+543)+str;
end;

procedure  TfrmOPDCardScanPicture.SendAlertData;
var
  params : TStringList;
  Response: TStringStream;
  date: TDateTime;
begin
  try
    response := TStringStream.Create;
    params := TStringList.Create;
    cds_pictures.First;
    HTTP.Request.ContentType := 'application/x-www-form-urlencoded';
    HTTP.Request.Charset := 'utf-8';
    while not cds_pictures.Eof do
    begin
      if (cds_pictures.FieldByName('AdmisionNumber').AsString<>'') then
      begin
        cds_custom.Close;
        cds_custom.CommandText := 'select * from v_scanner_local where ip_cmp_cd='''+User.pb_cmp_cd+''' and ip_an='''+cds_pictures.FieldByName('AdmisionNumber').AsString+'''';
        cds_custom.Open;
        cds_custom.first;
        params.Clear;
        response.Clear;
        date := now;
        params.Add('pb_cmp_cd='+User.pb_cmp_cd);
        params.Add('op_vt_date='+getDateStr(cds_custom.FieldByName('op_vt_date').AsDateTime));
        params.Add('op_vt_no='+cds_custom.FieldByName('op_vt_no').AsString);
        params.Add('op_asgn_date='+getDateStr(cds_custom.FieldByName('op_asgn_date').AsDateTime));
        params.Add('op_asgn_no='+cds_custom.FieldByName('op_asgn_no').AsString);
        params.Add('ghn='+cds_custom.FieldByName('op_hn').AsString);
        params.Add('lhn='+cds_custom.FieldByName('op_hn_local').AsString);
        params.Add('type=43');
        params.Add('pageNo=');
        params.Add('totalPages=1');
        params.Add('flag=1');
        params.Add('an='+cds_custom.FieldByName('ip_an').AsString);
        params.Add('wardName='+cds_custom.FieldByName('pb_dep_des').AsString);
        params.Add('fullname='+cds_custom.FieldByName('ptname').AsString);
        params.Add('sendDate='+getDateStr(date));
        params.Add('sendTime='+formatdatetime('hhmm', date));
        HTTP.Post(DefaultHN.Alert, params, response);
        cds_pictures.Next;
      end;
    end;

  finally
    cds_custom.Close;
    params.Free;
  end;
end;

procedure TfrmOPDCardScanPicture.SendPostData;
var
  Stream: TStringStream;
  Params: TIdMultipartFormDataStream;
  i: Integer;
  S: TMemoryStream;
  v, vresult: string;
  SS: array [0 .. 255] of WideChar;
  A: UTF8String;
  STS: TStringStream;
  memo: String;

  procedure Add(ABlobField: TBlobField);
  var
    C: TMemoryStream;
  begin
    C := TMemoryStream.Create;
    try
      ABlobField.SaveToStream(C);
      Params.AddObject('Chana', 'application/octet-stream', C, '.tif');
    finally
    end;
  end;

begin
  Stream := TStringStream.Create('');
  try
    frmProgress := TfrmProgress.Create(Self);
    frmProgress.Show;
    frmProgress.pbProgress.Properties.Max := cds_pictures.RecordCount;
    frmProgress.Progress := 0;
    Application.ProcessMessages;
    try
      cds_pictures.AfterScroll := nil;
      cds_pictures.DisableControls;
      cds_pictures.Last;
      frmProgress.Progress := 0;
      frmProgress.ProgressText := 'Uploading Progress...';
      Application.ProcessMessages;

      //for i := 0 to g_ar_pictureDBCardView1.ViewData.CardCount - 1 do
      for i := g_ar_pictureDBCardView1.ViewData.CardCount-1 downto 0 do
      begin
        if cds_pictures.Locate('ID',
          g_ar_pictureDBCardView1.ViewData.Cards[i].Values[0], []) then
        begin
          Stream.Clear;
          // Params := TIdMultipartFormDataStream.Create;
          try
            Params := TIdMultipartFormDataStream.Create;
            Params.AddFormField('Topic', 'root');
            Params.AddFormField('CompanyId',
              cds_pictures.FieldByName('CompanyCode').AsString);
            Params.AddFormField('HospitalNumber',
              cds_pictures.FieldByName('HospitalNumber').AsString);
            Params.AddFormField('AdmissionNumber',
              cds_pictures.FieldByName('AdmisionNumber').AsString);
            memo := IdEncoderQuotedPrintable1.EncodeString
              (cds_pictures.FieldByName('Memo').AsString, TEncoding.UTF7);
            Params.AddFormField('Memo', memo);
            Params.AddFormField('RequestType', cds_pictures.FieldByName('RequestType').AsString);
            Params.AddFormField('RequestNumber', cds_pictures.FieldByName('RequestNumber').AsString);
            Params.AddFormField('RequestAdditional', cds_pictures.FieldByName('RequestAdditional').AsString);
            Params.AddFormField('TypeId',
              cds_pictures.FieldByName('TypeId').AsString);
            if cds_pictures.FieldByName('TypeId').AsInteger = 1 then
            begin
              Params.AddFormField('VisitNumber', '0');
              Params.AddFormField('VisitDate', FormatDateTime('yyyy-mm-dd',
                  cds_pictures.FieldByName('VisitDate').AsDateTime));
              Params.AddFormField('AssignNumber', '0');
              Params.AddFormField('AssignDate', FormatDateTime('yyyy-mm-dd',
                  cds_pictures.FieldByName('AssignDate').AsDateTime));
              Params.AddFormField('UserCode', User.pb_user_cd);
            end
            else
            begin
              Params.AddFormField('VisitNumber',
                inttostr(cds_pictures.FieldByName('VisitNumber').AsInteger));
              Params.AddFormField('VisitDate', FormatDateTime('yyyy-mm-dd',
                  cds_pictures.FieldByName('VisitDate').AsDateTime));
              Params.AddFormField('AssignNumber',
                inttostr(cds_pictures.FieldByName('AssignNumber').AsInteger));
              Params.AddFormField('AssignDate', FormatDateTime('yyyy-mm-dd',
                  cds_pictures.FieldByName('AssignDate').AsDateTime));
              Params.AddFormField('UserCode', User.pb_user_cd);
            end;
            Add(TBlobField(cds_pictures.FieldByName('Image')));
            HTTP.Post(ImageOPDURL.ImageURI +
                'PostDocument', Params, Stream);
            Stream.Position := 0;
            vresult := Stream.ReadString(Stream.size);
            if trim(vresult) = '400' then
            begin

            end;
          finally
            FreeAndNil(Params);
            frmProgress.Progress := frmProgress.Progress + 1;
            Application.ProcessMessages;
          end;
        end;
      end;
      frmProgress.ProgressText := 'Uploaded Complate.';
//      SendAlertData;
    finally
      cds_pictures.EnableControls;
      cds_pictures.AfterScroll := cds_picturesAfterScroll;
      Params.free;
    end;
  finally
    cxProgressBar1.Visible := false;
    Application.ProcessMessages;
    frmProgress.free;
    Stream.free;
  end;
end;

procedure TfrmOPDCardScanPicture.SendPostData1;
var
  Stream: TStringStream;
  Params: TIdMultipartFormDataStream;
  i: Integer;
  S: TMemoryStream;
  v, vresult: string;
  SS: array [0 .. 255] of WideChar;
  A: UTF8String;
  STS: TStringStream;
  memo: String;
  { sss: RawByteString;
    UnicodeStr: wideString;
    UTF8Str: RawByteString;
    UTF8S, R: UTF8String; }
  // e: TEncoding;
  // C: TList<TMemoryStream>;
  procedure Add(ABlobField: TBlobField);
  var
    C: TMemoryStream;
  begin
    C := TMemoryStream.Create;
    try
      ABlobField.SaveToStream(C);
      Params.AddObject('Chana', 'application/octet-stream', C, '.tif');
    finally
      // C.Free;
    end;
  end;

begin
  Stream := TStringStream.Create('');
  try
    frmProgress := TfrmProgress.Create(Self);
    frmProgress.Show;
    frmProgress.pbProgress.Properties.Max := cds_pictures.RecordCount;
    frmProgress.Progress := 0;
    Application.ProcessMessages;
    try
      // frmProgress.ProgressText := 'Prepare Progress...';
      // RecallGobalHN();
      cds_pictures.AfterScroll := nil;
      cds_pictures.DisableControls;
      cds_pictures.Last;
      frmProgress.Progress := 0;
      frmProgress.ProgressText := 'Uploading Progress...';
      Application.ProcessMessages;

      // while not cds_pictures.BOF do
      for i := g_ar_pictureDBCardView1.ViewData.CardCount - 1 downto 0 do
      begin
        if cds_pictures.Locate('ID',
          g_ar_pictureDBCardView1.ViewData.Cards[i].Values[0], []) then
        begin
          Stream.Clear;
          // Params := TIdMultipartFormDataStream.Create;
          try
            Params := TIdMultipartFormDataStream.Create;
            Params.AddFormField('Topic', 'root');
            Params.AddFormField('CompanyId',
              cds_pictures.FieldByName('CompanyCode').AsString);
            Params.AddFormField('HospitalNumber',
              cds_pictures.FieldByName('HospitalNumber').AsString);
            Params.AddFormField('AdmissionNumber',
              cds_pictures.FieldByName('AdmisionNumber').AsString);
            memo := IdEncoderQuotedPrintable1.EncodeString
              (cds_pictures.FieldByName('Memo').AsString, TEncoding.UTF7);
            Params.AddFormField('Memo', memo);
            Params.AddFormField('TypeId',
              cds_pictures.FieldByName('TypeId').AsString);
            if cds_pictures.FieldByName('TypeId').AsInteger = 1 then
            begin
              Params.AddFormField('VisitNumber', '0');
              Params.AddFormField('VisitDate', FormatDateTime('dd/mm/yyyy',
                  cds_pictures.FieldByName('VisitDate').AsDateTime));
              Params.AddFormField('AssignNumber', '0');
              Params.AddFormField('AssignDate', FormatDateTime('dd/mm/yyyy',
                  cds_pictures.FieldByName('AssignDate').AsDateTime));
              Params.AddFormField('UserCode', User.pb_user_cd);
            end
            else
            begin
              Params.AddFormField('VisitNumber',
                inttostr(cds_pictures.FieldByName('VisitNumber').AsInteger));
              Params.AddFormField('VisitDate', FormatDateTime('dd/mm/yyyy',
                  cds_pictures.FieldByName('VisitDate').AsDateTime));
              Params.AddFormField('AssignNumber',
                inttostr(cds_pictures.FieldByName('AssignNumber').AsInteger));
              Params.AddFormField('AssignDate', FormatDateTime('dd/mm/yyyy',
                  cds_pictures.FieldByName('AssignDate').AsDateTime));
              Params.AddFormField('UserCode', User.pb_user_cd);
            end;
            Add(TBlobField(cds_pictures.FieldByName('Image')));
            HTTP.Post(ImageOPDURL.ImageURL +
                '/DocumentService/api/Document/PostDocument', Params, Stream);
            Stream.Position := 0;
            vresult := Stream.ReadString(Stream.size);
            if trim(vresult) = '400' then
            begin

            end;
          finally
            FreeAndNil(Params);
            frmProgress.Progress := frmProgress.Progress + 1;
            Application.ProcessMessages;
          end;
        end;
        // cds_pictures.Prior;
      end;
      frmProgress.ProgressText := 'Uploaded Complate.';
    finally
      cds_pictures.EnableControls;
      cds_pictures.AfterScroll := cds_picturesAfterScroll;
      Params.free;
    end;
  finally
    cxProgressBar1.Visible := false;
    Application.ProcessMessages;
    frmProgress.free;
    Stream.free;
  end;

end;

procedure TfrmOPDCardScanPicture.acSaveAllExecute(Sender: TObject);
var
  HN, AN: string;
  B: TBookmark;
begin
  try
    acSaveAll.Enabled := false;
    acSaveAll.Visible := false;
    try
      cds_pictures.AfterScroll := nil;
      cds_pictures.DisableControls;
      if not RecallGobalHN then
      begin
        ShowMessage('มีบ้างค่าไม่ใม่มี Golbal HN');
        Exit;
      end;
      cds_pictures.first;
      // while not cds_pictures.Eof do
      while not cds_pictures.eof do
      begin
        if cds_pictures.FieldByName('CompanyCode').AsString = '' then
        begin
          ShowMessage('ไม่มีCompany');
          Exit;
        end;

        if cds_pictures.FieldByName('TypeId').IsNull then
        begin
          ShowMessage('ไม่มีType Id');
          Exit;
        end;

        if cds_pictures.FieldByName('LocalHN').AsString = '' then
        begin
          ShowMessage('ไม่มีLocal HN');
          Exit;
        end;

        // if cds_typeid.Locate() cds_pictures.FieldByName('TypeId').AsInteger <>  then
        cds_CheckTypeId.Locate('TypeId',
          cds_pictures.FieldByName('TypeId').AsInteger, [loCaseInsensitive]);
        if cds_CheckTypeId.FieldByName('Status').AsString <> 'T' then
        begin
          // if cds_pictures.FieldByName('VisitActive').AsBoolean then
          begin
            if cds_pictures.FieldByName('VisitNumber').AsInteger <= 0 then
            begin
              ShowMessage('ไม่มีVisit Number');
              Exit;
            end;
            if cds_pictures.FieldByName('AssignNumber').AsInteger <= 0 then
            begin
              ShowMessage('ไม่มีAssign Number');
              Exit;
            end;
            if cds_pictures.FieldByName('VisitNumber').AsInteger > 0 then
            begin
//              if cds_pictures.FieldByName('VisitNumber')
//                .AsInteger > cds_pictures.FieldByName('AssignNumber')
//                .AsInteger then
//              begin
//                ShowMessage('Visit Number มีค่าน้อยกว่า Assign Number ');
//                Exit;
//              end;
              if FormatDateTime('yyyy',
                cds_pictures.FieldByName('VisitDate').AsDateTime) = '1899' then
              begin
                ShowMessage('ไม่มีVisit Date');
                Exit;
              end;
              if FormatDateTime('yyyy',
                cds_pictures.FieldByName('AssignDate').AsDateTime) = '1899' then
              begin
                ShowMessage('ไม่มีAssign Date');
                Exit;
              end;
              if strtoint(FormatDateTime('yyyy',
                  cds_pictures.FieldByName('VisitDate').AsDateTime)) > 1899 then
                if cds_pictures.FieldByName('VisitDate')
                  .AsDateTime > cds_pictures.FieldByName('AssignDate')
                  .AsDateTime then
                begin
                  ShowMessage('Visit Date มีค่าน้อยกว่า Assign Date ');
                  Exit;
                end;
            end;
          end;
        end;
        cds_pictures.Next;
      end;
    finally
      cds_pictures.EnableControls;
      cds_pictures.AfterScroll := cds_picturesAfterScroll;
    end;
    SendPostData;
    g_ar_picture.SetFocus;
  //ShowMessage('Scan Completed');
  //b_ClearClick(nil)

    ModalResult := ID_OK;
  finally
    acSaveAll.Enabled := true;
    acSaveAll.Visible := true;
  end;
  // HN := PatientInfo.HospitalNumber;
  // AN := PatientInfo.AdmisionNumber;
  // if CreateScanInformation(HN, AN) then
  // begin
  // PatientInfo.HospitalNumber := HN;
  // PatientInfo.AdmisionNumber := AN;

  // end;
end;

procedure TfrmOPDCardScanPicture.bZoomClick(Sender: TObject);
begin
  case TcxButton(Sender).Tag of
    1:
      isbShow.ZoomMode := zmFitToPage;
    2:
      isbShow.ZoomMode := zmFitWidth;
    3:
      isbShow.ZoomMode := zmFitHeight;
    4:
      isbShow.ZoomMode := zmOriginalSize;
  end;
  se_Zoom.Value := isbShow.ZoomPercent;
end;

procedure TfrmOPDCardScanPicture.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  FUndoGraphic.free;
end;

procedure TfrmOPDCardScanPicture.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  i: Word;
begin
  if Nevigator <> spnt_None then
  begin
    i := MessageDlg('ยังไม่มีการบันทึกข้อมูลคุณต้องการจะบันทึกหรือไม่?',
      mtWarning, [mbYes, mbNo, mbCancel], 0);
    case i of
      mrYes:
        begin
          SaveAll;
          CanClose := true;
        end;
      mrNo:
        begin
          CanClose := true;
        end;
      mrCancel:
        begin
          CanClose := false;
        end;
    end;
  end;
end;

procedure TfrmOPDCardScanPicture.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    ModalResult := id_cancel;
end;

procedure TfrmOPDCardScanPicture.GetDB;
var
  S: string;
  ms: TMemoryStream;
begin
  { try
    cds_temp.DisableControls;
    cds_pictures.DisableControls;
    cds_temp.Close;
    s := 'select roworder, PB_CMP_CD, OP_HN, OP_AR_CD, AR_MEMO, '+
    'AR_IMAGE_FILE, PB_USER_CREATE, '+
    'PB_USER_LAST, PB_USER_NOW from FNM_AR_IMAGE where pb_cmp_cd='''+
    user.pb_cmp_cd+''' and op_hn='''+HN+''' and OP_AR_CD='''+
    ARCode+''' and AR_STS='''' ';
    cds_temp.CommandText := s;
    cds_temp.Open;
    cds_pictures.Close;
    cds_pictures.CreateDataSet;
    cds_pictures.Open;
    cds_pictures.First;
    while not cds_temp.Eof do
    begin
    cds_pictures.Insert;
    cds_pictures.FieldByName('roworder').AsInteger := cds_temp.FieldByName('roworder').AsInteger;
    cds_pictures.FieldByName('PB_CMP_CD').AsString := cds_temp.FieldByName('PB_CMP_CD').AsString;
    cds_pictures.FieldByName('OP_HN').AsString := cds_temp.FieldByName('OP_HN').AsString;
    cds_pictures.FieldByName('AR_MEMO').AsString := cds_temp.FieldByName('AR_MEMO').AsString;
    cds_pictures.FieldByName('AR_IMAGE_FILE').AsString := cds_temp.FieldByName('AR_IMAGE_FILE').AsString;
    cds_pictures.FieldByName('PB_USER_CREATE').AsString := cds_temp.FieldByName('PB_USER_CREATE').AsString;
    cds_pictures.FieldByName('PB_USER_LAST').AsString := cds_temp.FieldByName('PB_USER_LAST').AsString;
    cds_pictures.FieldByName('PB_USER_NOW').AsString := cds_temp.FieldByName('PB_USER_NOW').AsString;
    cds_pictures.FieldByName('PB_STATUS').AsString := '';
    if trim(cds_temp.FieldByName('AR_IMAGE_FILE').AsString)<>'' then
    begin
    ms := dmPicture.ListImageInsurances('/'+HN+'/Insurances/'+ARCode+'/'+cds_temp.FieldByName('AR_IMAGE_FILE').AsString);
    if ms<>nil then
    begin
    try
    ms.Position := 0;
    TBlobField(cds_pictures.FieldByName('AR_IMAGE')).LoadFromStream(ms);//.AsBytes := ms.Memory;
    finally
    ms.Position := 0;
    ms.Clear;
    ms.Free;
    end;
    end;
    end;
    cds_pictures.Post;
    cds_temp.Next;
    end;
    finally
    cds_temp.close;
    cds_temp.EnableControls;
    cds_pictures.EnableControls;
    end; }
end;

procedure TfrmOPDCardScanPicture.g_ar_pictureDBCardView1CellDblClick
  (Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
// var
// S: TMemoryStream;
// jpg: TJPEGImage;
begin
  { if cds_pictures .Picture.Graphic=nil then
    begin
    exit;
    end;

    S := TMemoryStream.Create;
    frmShowImage := TfrmShowImage.Create(application);
    TBlobField(cds_pictures.FieldByName('ar_image')).SaveToStream(s);
    frmShowImage.ARMemo := cds_pictures.FieldByName('AR_MEMO').AsString;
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
    end; }
  Profile;
end;

procedure TfrmOPDCardScanPicture.g_ar_pictureDBCardView1DragDrop(Sender,
  Source: TObject; X, Y: Integer);
var
  HT: TcxCustomGridHitTest;
  ASourceMinOrderValue, ASourceMaxOrderValue, ADestOrderValue: Variant;
  i: Integer;
  AController: TcxGridTableController;
  AOrderIndex: Integer;
  ADataSet: TDataSet;
  AField: TField;
  IsUp: Boolean;
  ADataController: TcxDBDataController;
  v: Variant;
begin
  { with TcxGridSite(Sender) do
    begin
    HT := ViewInfo.GetHitTest(X, Y);
    //ReorderRows(TcxGridTableView(GridView),
    //TcxGridRecordCellHitTest(HT).GridRecord);

    end; }
  IsDisableControl := true;
  // cds_pictures.DisableControls;
  try
    AOrderIndex := g_ar_pictureDBCardViewPage.Index;
    with TcxGridSite(Sender) do
    begin
      HT := ViewInfo.GetHitTest(X, Y);
      ADestOrderValue := TcxGridRecordCellHitTest(HT).GridRecord.Values
        [AOrderIndex];
      AController := TcxGridTableController(GridView.Controller);
      ADataController := TcxDBDataController(GridView.DataController);
      ASourceMinOrderValue := AController.SelectedRows[0].Values[AOrderIndex];
      ASourceMaxOrderValue := AController.SelectedRows
        [AController.SelectedRowCount - 1].Values[AOrderIndex];
      ADataSet := ADataController.DataSet;
      AField := ADataSet.FieldByName('roworder');
      IsUp := (ADestOrderValue < ASourceMinOrderValue);
      ADataSet.First;
      ADataSet.DisableControls;
      try
        for i := 0 to ADataSet.RecordCount - 1 do
        begin
          ADataSet.Edit;
          if IsUp and (AField.AsInteger >= ADestOrderValue) and
            (AField.AsInteger < ASourceMinOrderValue) then
            AField.AsInteger := AField.AsInteger + AController.SelectedRowCount;
          if not IsUp and (AField.AsInteger <= ADestOrderValue) and
            (AField.AsInteger > ASourceMaxOrderValue) then
            AField.AsInteger := AField.AsInteger - AController.SelectedRowCount;
          ADataSet.Post;
          ADataSet.Next;
        end;
      finally
        ADataSet.EnableControls;
      end;

      if Not IsUp then
        ADestOrderValue := ADestOrderValue - AController.SelectedRowCount + 1;
      ADataSet.DisableControls;
      try
        for i := 0 to AController.SelectedRowCount - 1 do
        begin
          TcxDBDataController(GridView.DataController).LocateByKey(AKeys[i]);
          ADataSet.Edit;
          AField.Value := ADestOrderValue + i;
          ADataSet.Post;
        end;
      finally
        ADataSet.EnableControls;
      end;
    end;
  finally
    IsDisableControl := false;
    // cds_pictures.EnableControls;
  end;
end;

function TfrmOPDCardScanPicture.RecallGobalHN: Boolean;
begin
  try
    result := true;
    // cds_pictures.DisableControls;
    frmProgress := TfrmProgress.Create(Self);
    frmProgress.Show;
    frmProgress.pbProgress.Properties.Max := cds_pictures.RecordCount;
    frmProgress.Progress := 0;
    frmProgress.ProgressText := 'Prepare Progress...';
    Application.ProcessMessages;
    if cds_pictures.State <> dsBrowse then
      cds_pictures.Post;
    cds_pictures.First;
    while not cds_pictures.Eof do
    begin
      cds_temp.Close;
      cds_temp.CommandText :=
        'select op_hn from opm_pt_local where pb_cmp_cd=''' +
        cds_pictures.FieldByName('CompanyCode').AsString +
        ''' and op_hn_local=''' + cds_pictures.FieldByName('LocalHN')
        .AsString + '''';
      cds_temp.Open;
      if not cds_temp.IsEmpty then
      begin
        cds_pictures.Edit;
        cds_pictures.FieldByName('HospitalNumber').AsString := cds_temp.Fields
          [0].AsString;
        cds_pictures.Post;
      end
      else
      begin
        result := false;
        Exit;
      end;
      cds_pictures.Next;
      frmProgress.Progress := frmProgress.Progress + 1;
      Application.ProcessMessages;
    end;
  finally
    FreeAndNil(frmProgress);
    cds_temp.Close;
    g_ar_picture.SetFocus;
    // cds_pictures.EnableControls;
  end;
end;

procedure TfrmOPDCardScanPicture.ReorderRows(AView: TcxGridTableView;
  ADestRow: TcxCustomGridRecord);
var
  i: Integer;
  ADC, ADC1, ADC2: TcxDBDataController;
  AOrderValue, AOrderValue1: Variant;
  AImageValue, AImageValue1: Variant;
  AMemoValue, AMemoValue1: Variant;
  AVisitActive, AVisitActive1: Variant;
  AVisitDateValue, AVisitDateValue1: Variant;
  AAssignDateValue, AAssignDateValue1: Variant;
  AVisitNumberValue, AVisitNumberValue1: Variant;
  AAssignNumberValue, AAssignNumberValue1: Variant;
  ACompanyCodeValue, ACompanyCodeValue1: Variant;
  ATypeIdValue, ATypeIdValue1: Variant;
  AOrderColumnIndex: Integer;
  IsUpper: Boolean;
begin

  try
    cds_pictures.DisableControls;
    with AView do
    begin
      ADC := TcxDBDataController(DataController);
      ADC1 := TcxDBDataController(DataController);
      ADC2 := TcxDBDataController(DataController);

      AOrderColumnIndex := TcxGridColumn(ADC.GetItemByFieldName('roworder'))
        .Index;
      AOrderValue := ADestRow.Values[AOrderColumnIndex];
      AImageValue := ADestRow.Values
        [TcxGridColumn(ADC.GetItemByFieldName('Image')).Index];
      AMemoValue := ADestRow.Values
        [TcxGridColumn(ADC1.GetItemByFieldName('Memo')).Index];
      // AVisitActive := ADestRow.Values[TcxGridColumn(ADC.GetItemByFieldName
      // ('VisitActive')).Index];
      AVisitDateValue := ADestRow.Values
        [TcxGridColumn(ADC.GetItemByFieldName('VisitDate')).Index];
      AAssignDateValue := ADestRow.Values
        [TcxGridColumn(ADC.GetItemByFieldName('AssignDate')).Index];
      AVisitNumberValue := ADestRow.Values
        [TcxGridColumn(ADC.GetItemByFieldName('VisitNumber')).Index];
      AAssignNumberValue := ADestRow.Values
        [TcxGridColumn(ADC.GetItemByFieldName('AssignNumber'))
        .Index];
      ACompanyCodeValue := ADestRow.Values
        [TcxGridColumn(ADC.GetItemByFieldName('CompanyCode')).Index];
      ATypeIdValue := ADestRow.Values
        [TcxGridColumn(ADC.GetItemByFieldName('TypeId')).Index];
      AMemoValue := ADestRow.Values[TcxGridColumn(ADC.GetItemByFieldName('Memo')
        ).Index];

      // IsUpper := ADestRow .Index < ADC.GetRowIndexByRecordIndex(ADC.FindRecordIndexByKey(AKeys), False);
      ADC1.LocateByKey(AKeys);
      AOrderValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC1.GetItemByFieldName('roworder')).Index).Value;
      AImageValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC1.GetItemByFieldName('Image')).Index).Value;
      AMemoValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC1.GetItemByFieldName('Memo')).Index).Value;
      // AVisitActive1 := ADC1.GetItemField
      // (TcxGridColumn(ADC.GetItemByFieldName('VisitActive')).Index).Value;
      AVisitDateValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC.GetItemByFieldName('VisitDate'))
          .Index).Value;
      AAssignDateValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC.GetItemByFieldName('AssignDate')).Index).Value;
      AVisitNumberValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC.GetItemByFieldName('VisitNumber')).Index).Value;
      AAssignNumberValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC.GetItemByFieldName('AssignNumber')).Index).Value;
      ACompanyCodeValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC.GetItemByFieldName('CompanyCode')).Index).Value;
      ATypeIdValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC.GetItemByFieldName('TypeId')).Index).Value;
      AMemoValue1 := ADC1.GetItemField
        (TcxGridColumn(ADC.GetItemByFieldName('Memo')).Index).Value;

    end;
    ADestRow.Focused := true;
    // SetOrderValue(ADC.DataSet, AOrderValue - Ord(not IsUpper) + 0.5);  // move dragged record 1 record lower
    // ADC1.GetItemField(TcxGridColumn(ADC1.GetItemByFieldName('roworder')).Index).Value;
    ADC.LocateByKey(AOrderValue);
    ADC.DataSet.Edit;
    ADC.DataSet.FieldByName('roworder').Value := inttostr(AOrderValue);
    ADC.DataSet.FieldByName('Image').Value := AImageValue1;
    ADC.DataSet.FieldByName('Memo').Value := AMemoValue1;
    // ADC.DataSet.FieldByName('VisitActive').Value := AVisitActive1;
    ADC.DataSet.FieldByName('VisitDate').Value := AVisitDateValue1;
    ADC.DataSet.FieldByName('AssignDate').Value := AAssignDateValue1;
    ADC.DataSet.FieldByName('VisitNumber').Value := AVisitNumberValue1;
    ADC.DataSet.FieldByName('AssignNumber').Value := AAssignNumberValue1;
    ADC.DataSet.FieldByName('CompanyCode').Value := ACompanyCodeValue1;
    ADC.DataSet.FieldByName('TypeId').Value := ATypeIdValue1;
    ADC.DataSet.FieldByName('Memo').Value := AMemoValue1;
    ADC.DataSet.Post;
    // ADestRow.Focused := False;

    cds_pictures.Locate('roworder', VarArrayOf([AOrderValue1]), []);
    cds_pictures.Edit;
    cds_pictures.FieldByName('roworder').Value := inttostr(AOrderValue1);
    cds_pictures.FieldByName('Image').Value := AImageValue;
    cds_pictures.FieldByName('Memo').Value := AMemoValue;
    // cds_pictures.FieldByName('VisitActive').Value := AVisitActive;
    cds_pictures.FieldByName('VisitDate').Value := AVisitDateValue;
    cds_pictures.FieldByName('AssignDate').Value := AAssignDateValue;
    cds_pictures.FieldByName('VisitNumber').Value := AVisitNumberValue;
    cds_pictures.FieldByName('AssignNumber').Value := AAssignNumberValue;
    cds_pictures.FieldByName('CompanyCode').Value := ACompanyCodeValue;
    cds_pictures.FieldByName('TypeId').Value := ATypeIdValue;
    cds_pictures.FieldByName('Memo').Value := AMemoValue;
    cds_pictures.Post;
  finally
    cds_pictures.EnableControls;
  end;
  { ADC2.LocateByKey(AOrderValue1);
    TcxGridColumn(ADC2.GetItemByFieldName('roworder')).Focused := true;
    //ADC1.LocateByKey(AKeys);
    ADC2.DataSet.Edit;
    //b_close.Caption := inttostr(ADC1.DataSet.FieldByName('roworder').Value);// := AOrderValue;
    ADC2.DataSet.FieldByName('roworder').Value := inttostr(AOrderValue1);
    ADC2.DataSet.FieldByName('Image').Value := AImageValue;
    ADC2.DataSet.FieldByName('Memo').Value := AMemoValue;
    ADC2.DataSet.Post; }

  // ADC.LocateByKey(AKeys); // focus the dragged record in the DataSet

  { ADC.DataSet.Edit;
    ADC.DataSet.FieldByName('roworder').Value := AOrderValue;
    ADC.DataSet.FieldByName('Image').Value := AImageValue;
    ADC.DataSet.FieldByName('Memo').Value := AMemoValue;
    ADC.DataSet.Post; }
  // SetOrderValue(ADC.DataSet, AOrderValue);
  // SetOrderValue(ADC.DataSet, AOrderValue);
  { if isUpper then
    ADC.GotoLast
    else
    ADC.GotoFirst;

    I := 0;
    while ADC.Values[ADC.FocusedRecordIndex, AOrderColumnIndex] <> AOrderValue do
    begin
    SetOrderValue(ADC.DataSet, Ord(IsUpper) * ADC.RowCount - Sign(Ord(IsUpper) - 0.1) * (I + Ord(not IsUpper)));
    Inc(I);
    if IsUpper then
    ADC.GotoPrev
    else
    ADC.GotoNext;
    end; }
end;

procedure TfrmOPDCardScanPicture.g_ar_pictureDBCardView1DragOver(Sender,
  Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
var
  HT: TcxCustomGridHitTest;
begin
  { with TcxGridSite(Sender) do
    begin
    HT := ViewInfo.GetHitTest(X, Y);
    Accept := (HT is TcxGridRecordCellHitTest) and
    (TcxGridRecordCellHitTest(HT).GridRecord.RecordIndex <>
    GridView.DataController.FocusedRecordIndex)
    end; }
  with TcxGridSite(Sender) do
  begin
    HT := ViewInfo.GetHitTest(X, Y);
    Accept := (HT is TcxGridRecordCellHitTest) and
      (TcxGridRecordCellHitTest(HT).GridRecord.RecordIndex <>
        GridView.DataController.FocusedRecordIndex)
  end;
end;

procedure TfrmOPDCardScanPicture.SetOrderValue(DS: TDataSet; AValue: Variant);
begin ;
  DS.Edit;
  DS.FieldByName('roworder').Value := AValue;
  DS.Post;
end;

procedure TfrmOPDCardScanPicture.g_ar_pictureDBCardView1Row3GetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  // AText := 'หน้าที่ '+ FormatCurr('#,##0', strtoint(AText));
end;

procedure TfrmOPDCardScanPicture.g_ar_pictureDBCardView1StartDrag
  (Sender: TObject; var DragObject: TDragObject);
var
  i: Integer;
begin
  with TcxGridDBCardView(TcxGridSite(Sender).GridView) do
  begin
    AKeys := VarArrayCreate([0, Controller.SelectedRecordCount - 1],
      varVariant);
    for i := 0 to Controller.SelectedRecordCount - 1 do
      AKeys[i] := Controller.SelectedRecords[i].Values
        [g_ar_pictureDBCardView1ID.Index];
  end;
  // with TcxGridDBTableView(TcxGridSite(Sender).GridView) do
  // AKeys := DataController.DataSet.FieldValues['roworder'];
end;

procedure TfrmOPDCardScanPicture.g_ar_pictureDBTableView1CellDblClick
  (Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  //
  Profile;
end;

procedure TfrmOPDCardScanPicture.Ini;
begin
  Caption := ARName;
end;

procedure TfrmOPDCardScanPicture.isbShowZoomChange
  (const Sender: TImageScrollBox; const Zoom: Single);
begin
  seZoom.Value := int(Zoom);
end;

function TfrmOPDCardScanPicture.ParchScan(Mem: TMemoryStream; var leg: integer)
  : TPatientInformation;
var
  SL: TStringList;
  jx: Integer;
//  test: string;

  function CheckPipe(SPipe: string): integer;
  var
    strPhonelist:Tstringlist;
    i,i2:integer; //our counters
    strTest,strTemp:String;
  begin
    strPhoneList := TStringlist.Create;
    //Add the phonelist line to the stringlist
  //  strPhonelist.Add('01019200603647118111208911811121072OLAB|2018098475|B01|B003');
    strPhonelist.Add(SPipe);
    //Loop through all list items...
    i2 := 0;
    For i:= 0 to strPhonelist.count -1 do
    begin
      //set our temp string as the listitem
      strTemp:=strPhoneList[i];
      while pos('|',strTemp) > 0 do
      begin
        Inc(i2);
        delete(strTemp,1,pos('|',strTemp));
      end;
    End;
    result := i2;
  end;


begin
  result := TPatientInformation.Create;
  leg := 0;
  try
    SL := scan_image_from_stream(Mem);
    if SL <> nil then
    begin
      try
        for jx := 0 to SL.count - 1 do
        begin
          if CheckPipe(SL[jx]) = 3 then
          begin
//            test :=  SL[jx];
              result.CompanyCode := inttostr(strtoint(Copy(SL[jx], 1, 2)));
              result.TypeId := strtoint((Copy(SL[jx], 3, 3)));
              result.HospitalLocalNumber := Copy(SL[jx], 6, 10);
              result.VisitDate := GetStringToDateTime(Copy(SL[jx], 16, 6));
              result.VisitNumber := strtoint(Copy(SL[jx], 22, 4));
              result.AssignDate := GetStringToDateTime(Copy(SL[jx], 26, 6));
              result.AssignNumber := strtoint(Copy(SL[jx], 32, 4));

              Result.OLabType := Copy(SL[jx], 36, 4);
              Result.OLabNum := Copy(SL[jx] ,Pos(Result.OLabType, SL[jx])+5,10);
              Result.OLabCode := Copy(SL[jx] ,Pos(Result.OLabType, SL[jx])+16,length(SL[jx]));

//              Result.OLabNum := inttostr(strtoint(Copy(SL[jx] ,Pos('OLAB', SL[jx])+1,10)));
//              Result.OLabCode := inttostr(strtoint(Copy(SL[jx] ,Pos('OLAB', SL[jx])+12,length(SL[jx]))));

              leg := 49;
          end
          else
          begin
            if Length(SL[jx]) = 11 then
            begin
              PatientInfo.HospitalLocalNumber := StringReplace(SL[jx], '-', '',
                [rfReplaceAll]);
              result.TypeId := 1;
              result.HospitalLocalNumber := PatientInfo.HospitalLocalNumber;
              leg := 11;
            end;
            if Length(SL[jx]) = 10 then
            begin
              PatientInfo.HospitalLocalNumber := SL[jx];
              result.TypeId := 1;
              result.HospitalLocalNumber := PatientInfo.HospitalLocalNumber;
              leg := 10;
            end;
            if Length(SL[jx]) = 35 then
            begin
              result.CompanyCode := inttostr(strtoint(Copy(SL[jx], 1, 2)));
              result.TypeId := strtoint((Copy(SL[jx], 3, 3)));
              result.HospitalLocalNumber := Copy(SL[jx], 6, 10);
              result.VisitDate := GetStringToDateTime(Copy(SL[jx], 16, 6));
              result.VisitNumber := strtoint(Copy(SL[jx], 22, 4));
              result.AssignDate := GetStringToDateTime(Copy(SL[jx], 26, 6));
              result.AssignNumber := strtoint(Copy(SL[jx], 32, 4));
              leg := 35;
            end;
            if Length(SL[jx]) = 15 then
            begin
              result.CompanyCode := inttostr(strtoint(Copy(SL[jx], 1, 2)));
              result.AdmisionNumber := Copy(SL[jx], 3, 10);
              result.TypeId := strtoint((Copy(SL[jx], 13, 3)));
              leg := 15;
            end;
          end;
        end;
      except

      end;
    end;
  finally
    if SL <> nil then
      FreeAndNil(SL);
  end;
end;

procedure TfrmOPDCardScanPicture.OnAcquire(const DibHandle: THandle;
  const XDpi: Word; const YDpi: Word; const CallBackData: LongInt);
var
  Graphic: TDibGraphic;
  pScanInfo: TpScanInfo;
  H: HBITMAP;
  B: TBitmap;
  jpg: TJPEGImage;
  S, F: TMemoryStream;
  Tiff: TTiffGraphic;
  SL: TStringList;
  ST: string;
  i, jx, leg: Integer;
  FX: string;
  PTI: TPatientInformation;
// Scan: TScanImage;
// ScanBarCodes: TList<TScanBarcode>;
// ScanBarcode: TScanBarcode;
begin
{$WARNINGS OFF}
  // pScanInfo := TpScanInfo(CallBackData);
  try
    // B := TBitmap.Create;
    { Graphic := TDibGraphic.Create;
      Graphic.AssignFromDIBHandle(DibHandle);
      Graphic.XDotsPerInch := XDpi;
      Graphic.YDotsPerInch := YDpi;
      }
    Tiff := TTiffGraphic.Create;
    Tiff.AssignFromDIBHandle(DibHandle);
    Tiff.XDotsPerInch := XDpi;
    Tiff.YDotsPerInch := YDpi;
    S := TMemoryStream.Create;
    Tiff.SaveToStream(S);
    S.Position := 0;
    cds_pictures.Append;
    cds_pictures.FieldByName('roworder').AsInteger := roworder;
    cds_pictures.FieldByName('ID').AsInteger := roworder;
    TBlobField(cds_pictures.FieldByName('Image')).LoadFromStream(S);
    try
      S.Position := 0;
      try
        TBlobField(cds_pictures.FieldByName('Image')).LoadFromStream(S);
        try
          S.Position := 0;
          PTI := ParchScan(S, leg);
          if leg<>0 then
          begin
            if PTI.TypeId=1 then
              cds_pictures.FieldByName('CompanyCode').AsString := '1'
            else
              cds_pictures.FieldByName('CompanyCode').AsString := PTI.CompanyCode;

            if (leg=15) then
            begin
              try
                cds_custom.Close;
                cds_custom.CommandText := 'select * from v_scanner_local where ip_cmp_cd='''+User.pb_cmp_cd+''' and ip_an='''+PTI.AdmisionNumber+'''';
                cds_custom.Open;
                cds_custom.first;
                PTI.HospitalNumber := cds_custom.FieldByName('op_hn').asString;
                PTI.HospitalLocalNumber := cds_custom.FieldByName('op_hn_local').asString;
                PTI.VisitNumber := cds_custom.FieldByName('op_vt_no').AsInteger;
                PTI.VisitDate := cds_custom.FieldByName('op_vt_date').AsDateTime;
                PTI.AssignNumber := cds_custom.FieldByName('op_asgn_no').AsInteger;
                PTI.AssignDate := cds_custom.FieldByName('op_asgn_date').AsDateTime;
                PTI.AdmisionNumber := cds_custom.FieldByName('ip_an').AsString;
              finally
                cds_custom.Close;
              end;

            end;
            //else
            if leg>0 then
            begin
              cds_pictures.FieldByName('HospitalNumber').AsString := PTI.HospitalNumber;
              cds_pictures.FieldByName('CompanyCode').AsString := PTI.CompanyCode;
              cds_pictures.FieldByName('LocalHN').AsString := PTI.HospitalLocalNumber;
              cds_pictures.FieldByName('AdmisionNumber').AsString := PTI.AdmisionNumber;
              //cds_pictures.FieldByName('TypeId').AsInteger := PTI.TypeId;
              cds_pictures.FieldByName('VisitNumber').AsInteger := PTI.VisitNumber;
              cds_pictures.FieldByName('VisitDate').AsDateTime := PTI.VisitDate;
              cds_pictures.FieldByName('AssignNumber').AsInteger := PTI.AssignNumber;
              cds_pictures.FieldByName('AssignDate').AsDateTime := PTI.AssignDate;

              if cbFeedMode.Checked then
              begin
                PatientInfo.CompanyCode := PTI.CompanyCode;
                PatientInfo.HospitalNumber := PTI.HospitalNumber;
                PatientInfo.HospitalLocalNumber := PTI.HospitalLocalNumber;
                PatientInfo.TypeId := PTI.TypeId;
                PatientInfo.VisitNumber := PTI.VisitNumber;
                PatientInfo.VisitDate := PTI.VisitDate;
                PatientInfo.AssignNumber := PTI.AssignNumber;
                PatientInfo.AssignDate := PTI.AssignDate;
                PatientInfo.AdmisionNumber := PTI.AdmisionNumber;
                //art add
                PatientInfo.OLabType := PTI.OLabType;
                PatientInfo.OLabNum := PTI.OLabNum;
                PatientInfo.OLabCode := PTI.OLabCode;
                //end art add
              end;
            end;

//            cds_pictures.FieldByName('LocalHN').AsString := PTI.HospitalLocalNumber;
//            cds_pictures.FieldByName('TypeId').AsInteger := PTI.TypeId;
//            cds_pictures.FieldByName('VisitNumber').AsInteger := PTI.VisitNumber;
//            cds_pictures.FieldByName('VisitDate').AsDateTime := PTI.VisitDate;
//            cds_pictures.FieldByName('AssignNumber').AsInteger := PTI.AssignNumber;
//            cds_pictures.FieldByName('AssignDate').AsDateTime := PTI.AssignDate;
//            cds_pictures.FieldByName('AssignNumber').AsInteger := PTI.AssignNumber;

            if cbFeedMode.Checked then
            begin
              PatientInfo.CompanyCode := PTI.CompanyCode;
              PatientInfo.HospitalNumber := PTI.HospitalNumber;
              PatientInfo.HospitalLocalNumber := PTI.HospitalLocalNumber;
              PatientInfo.TypeId := PTI.TypeId;
              PatientInfo.VisitNumber := PTI.VisitNumber;
              PatientInfo.VisitDate := PTI.VisitDate;
              PatientInfo.AssignNumber := PTI.AssignNumber;
              PatientInfo.AssignDate := PTI.AssignDate;
              PatientInfo.AdmisionNumber := PTI.AdmisionNumber;
              //art add
              PatientInfo.OLabType := PTI.OLabType;
              PatientInfo.OLabNum := PTI.OLabNum;
              PatientInfo.OLabCode := PTI.OLabCode;
              //end art add
            end;
          end;
        finally
          FreeAndNil(PTI);
        end;
        if cds_pictures.FieldByName('LocalHN').AsString = '' then
        begin
          cds_pictures.FieldByName('LocalHN').AsString :=
            PatientInfo.HospitalLocalNumber;
        end;

        if cds_pictures.FieldByName('AdmisionNumber').AsString = '' then
        begin
          cds_pictures.FieldByName('AdmisionNumber').AsString :=
            PatientInfo.AdmisionNumber;
        end;

        if cds_pictures.FieldByName('TypeId').IsNull then
        begin
          cds_pictures.FieldByName('TypeId').AsInteger := PatientInfo.TypeId;
        end;

        if cds_pictures.FieldByName('CompanyCode').IsNull then
        begin
          cds_pictures.FieldByName('CompanyCode').AsString :=
            PatientInfo.CompanyCode;
        end;

        //art add
        if cds_pictures.FieldByName('RequestType').AsString = '' then
        begin
          cds_pictures.FieldByName('RequestType').AsString := PatientInfo.OLabType;
        end;

        if cds_pictures.FieldByName('RequestNumber').AsString = '' then
        begin
          cds_pictures.FieldByName('RequestNumber').AsString := PatientInfo.OLabNum;
        end;

        if cds_pictures.FieldByName('RequestAdditional').AsString = '' then
        begin
          cds_pictures.FieldByName('RequestAdditional').AsString := PatientInfo.OLabCode;
        end;
        //end art add

        if cds_pictures.FieldByName('TypeId').AsInteger <> 1 then
        begin
          if cds_pictures.FieldByName('VisitNumber').AsInteger = 0 then
          begin
            cds_pictures.FieldByName('VisitNumber').AsInteger :=
              PatientInfo.VisitNumber;
          end;
          if cds_pictures.FieldByName('VisitDate').IsNull then
          begin
            if FormatDateTime('yyyymmdd', PatientInfo.VisitDate)
              <> '18991230' then
              cds_pictures.FieldByName('VisitDate').AsDateTime :=
                PatientInfo.VisitDate;
          end;
          if cds_pictures.FieldByName('AssignNumber').AsInteger = 0 then
          begin
            cds_pictures.FieldByName('AssignNumber').AsInteger :=
              PatientInfo.AssignNumber;
          end;
          if cds_pictures.FieldByName('AssignDate').IsNull then
          begin
            if FormatDateTime('yyyymmdd', PatientInfo.AssignDate)
              <> '18991230' then
              cds_pictures.FieldByName('AssignDate').AsDateTime :=
                PatientInfo.AssignDate;
          end;
        end;
        cds_pictures.FieldByName('ImageFile').AsString := CreateGuid + '.tif';
      finally
      end;
    finally

    end;
    cds_pictures.FieldByName('ImageFile').AsString := CreateGuid + '.tif';
    cds_pictures.Post;
    roworder := roworder + 1;
    Application.ProcessMessages;
  finally
    S.free;
    Tiff.free;
  end;
{$WARNINGS ON}
end;

procedure TfrmOPDCardScanPicture.OnProgress(const Sender: TObject;
  const PercentProgress: Byte);
begin
  if (PercentProgress < 100) then
  begin
    ProgressBar.Position := PercentProgress;
    if SpeedButton1.Enabled then
    begin
      SpeedButton1.Enabled := false;
      SpeedButton3.Enabled := false;
      SpeedButton4.Enabled := false;
    end;
    if not ProgressBar.Visible then
      ProgressBar.Visible := true;
    Application.ProcessMessages;
  end
  else
  begin
    ProgressBar.Visible := false;
    ProgressBar.Position := 0;
    SpeedButton1.Enabled := true;
    SpeedButton3.Enabled := true;
    SpeedButton4.Enabled := true;
  end;
end;

procedure TfrmOPDCardScanPicture.Profile;
var
  B: TBookmark;
  I: Integer;
  id: integer;
  idx: Boolean;
  idxx: Integer;
begin
  frmSelectOPD := TfrmSelectOPD.Create(Self);
  try
    frmSelectOPD.e_hospital_cd.Text := cds_pictures.FieldByName('CompanyCode')
      .AsString;
    frmSelectOPD.mm_memo.Lines.Text := cds_pictures.FieldByName('memo').Value;
    frmSelectOPD.e_hospital_cd.ExitControl;
    frmSelectOPD.eHn.Text := cds_pictures.FieldByName('LocalHN').AsString;

    //art add
    frmSelectOPD.e_Reqtype.Text := cds_pictures.FieldByName('RequestType').AsString;
    frmSelectOPD.e_labno.Text := cds_pictures.FieldByName('RequestNumber').AsString;
    frmSelectOPD.e_labAdditional.Text := cds_pictures.FieldByName('RequestAdditional').AsString;
    //end art add

    if cds_pictures.FieldByName('TypeId').AsInteger > 0 then
    begin
      // cds_CheckTypeId.Locate('TypeId', cds_pictures.FieldByName('TypeId').AsInteger, []);
      frmSelectOPD.eTypeId.Text := cds_pictures.FieldByName('TypeId').AsString;
    end;
    frmSelectOPD.eTypeId.ExitControl;
    frmSelectOPD.seVisitNumber.Value := cds_pictures.FieldByName('VisitNumber')
      .AsInteger;
    if not cds_pictures.FieldByName('VisitDate').IsNull then
      frmSelectOPD.deVisitDate.Date := cds_pictures.FieldByName('VisitDate')
        .AsDateTime;
    frmSelectOPD.seAssignNumber.Value := cds_pictures.FieldByName
      ('AssignNumber').AsInteger;
    if not cds_pictures.FieldByName('AssignDate').IsNull then
      frmSelectOPD.deAssignDate.Date := cds_pictures.FieldByName('AssignDate')
        .AsDateTime;
    if frmSelectOPD.ShowModal = ID_OK then
    begin
      if frmSelectOPD.cbAll.Checked then
      begin
        try
          B := cds_pictures.GetBookmark;
          cds_pictures.First;
          cds_pictures.DisableControls;
          IsDisableControl := true;
          while not cds_pictures.Eof do
          begin
            cds_pictures.Edit;
            cds_pictures.FieldByName('memo').Value :=
              frmSelectOPD.mm_memo.Lines.Text;
            cds_pictures.FieldByName('CompanyCode').AsString :=
              frmSelectOPD.e_hospital_cd.Text;
            cds_pictures.FieldByName('LocalHN').AsString :=
              frmSelectOPD.eHn.Text;
            cds_pictures.FieldByName('TypeId').AsString :=
              frmSelectOPD.eTypeId.Text;

            //art add
            cds_pictures.FieldByName('RequestType').AsString := frmSelectOPD.e_Reqtype.Text;
            cds_pictures.FieldByName('RequestNumber').AsString := frmSelectOPD.e_labno.Text;
            cds_pictures.FieldByName('RequestAdditional').AsString := frmSelectOPD.e_labAdditional.Text;
            //end art add

            cds_CheckTypeId.Locate('TypeId', frmSelectOPD.eTypeId.Text, []);
            if cds_CheckTypeId.FieldByName('status').AsString <> 'T' then
            begin
              cds_pictures.FieldByName('VisitNumber').AsString :=
                frmSelectOPD.seVisitNumber.Text;
              cds_pictures.FieldByName('VisitDate').AsDateTime :=
                frmSelectOPD.deVisitDate.Date;
              cds_pictures.FieldByName('AssignNumber').AsString :=
                frmSelectOPD.seAssignNumber.Text;
              cds_pictures.FieldByName('AssignDate').AsDateTime :=
                frmSelectOPD.deAssignDate.Date;
            end
            else
            begin
              cds_pictures.FieldByName('VisitNumber').AsInteger := 0;
              cds_pictures.FieldByName('VisitDate').Clear;
              cds_pictures.FieldByName('AssignNumber').AsInteger := 0;
              cds_pictures.FieldByName('AssignDate').Clear;
            end;
            cds_pictures.Post;
            cds_pictures.Next;
          end;
        finally
          IsDisableControl := false;
          cds_pictures.EnableControls;
          cds_pictures.Bookmark := B;
        end;
      end
      else
      begin
        try
          cds_pictures.DisableControls;
          idx := false;
          //if g_ar_pictureDBCardView1.Controller.SelectedRecordCount>=2 then
          for I := 0 to g_ar_pictureDBCardView1.Controller.SelectedRecordCount-1 do
          begin
            id := g_ar_pictureDBCardView1.Controller.SelectedRecords[i].Values[0];
            try
              if not idx then
              begin
                idx := true;
                idxx := id;
              end;
              cds_pictures.Filter := 'Id='+inttostr(id);
              cds_pictures.Filtered := true;
              try
                cds_pictures.Edit;
                cds_pictures.FieldByName('memo').Value :=
                  frmSelectOPD.mm_memo.Lines.Text;
                cds_pictures.FieldByName('CompanyCode').AsString :=
                  frmSelectOPD.e_hospital_cd.Text;
                cds_pictures.FieldByName('LocalHN').AsString := frmSelectOPD.eHn.Text;
                cds_pictures.FieldByName('TypeId').AsString :=
                  frmSelectOPD.eTypeId.Text;

                //art add
                cds_pictures.FieldByName('RequestType').AsString := frmSelectOPD.e_Reqtype.Text;
                cds_pictures.FieldByName('RequestNumber').AsString := frmSelectOPD.e_labno.Text;
                cds_pictures.FieldByName('RequestAdditional').AsString := frmSelectOPD.e_labAdditional.Text;
                //end art add

                cds_CheckTypeId.Locate('TypeId', frmSelectOPD.eTypeId.Text, []);
                if cds_CheckTypeId.FieldByName('status').AsString <> 'T' then
                begin
                  cds_pictures.FieldByName('VisitNumber').AsString :=
                    frmSelectOPD.seVisitNumber.Text;
                  cds_pictures.FieldByName('VisitDate').AsDateTime :=
                    frmSelectOPD.deVisitDate.Date;
                  cds_pictures.FieldByName('AssignNumber').AsString :=
                    frmSelectOPD.seAssignNumber.Text;
                  cds_pictures.FieldByName('AssignDate').AsDateTime :=
                    frmSelectOPD.deAssignDate.Date;
                end
                else
                begin
                  cds_pictures.FieldByName('VisitNumber').AsInteger := 0;
                  cds_pictures.FieldByName('VisitDate').Clear;
                  cds_pictures.FieldByName('AssignNumber').AsInteger := 0;
                  cds_pictures.FieldByName('AssignDate').Clear;
                end;
                cds_pictures.Post;
              finally

              end;
            finally

            end;
          end;
        finally
          cds_pictures.Filtered := false;
          cds_pictures.Filter := '';
          cds_pictures.Locate('Id', idxx, []);
          cds_pictures.EnableControls;
        end;
      end;
    end;
  finally
    frmSelectOPD.free;
  end;
end;

procedure TfrmOPDCardScanPicture.SaveAll;
var
  Delta: TClientDataSet;
  ms: TMemoryStream;
begin
  if cds_pictures.State <> dsBrowse then
  begin
    cds_pictures.Post;
  end;
  { cds_pictures.DisableControls;
    cds_pictures.Filter := 'PB_STATUS=''INSERT''';
    cds_pictures.Filtered := true; }
  { try
    ms := TMemoryStream.Create;
    ms.Position := 0;
    TBlobField(cds_pictures.FieldByName('AR_IMAGE')).SaveToStream(ms);
    ms.Position := 0;
    dmPicture.SetImageInsurance(user.pb_cmp_cd, HN, ARCODE, ms, cds_pictures.FieldByName('AR_IMAGE_FILE').AsString);

    finally

    end; }
  SetDB;
  GetDB;
  cds_pictures.Filtered := false;
  Nevigator := spnt_None;
end;

procedure TfrmOPDCardScanPicture.SetARCode(const Value: string);
begin
  FARCode := Value;
end;

procedure TfrmOPDCardScanPicture.SetARName(const Value: string);
begin
  FARName := Value;
end;

procedure TfrmOPDCardScanPicture.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TfrmOPDCardScanPicture.SetDB;
var
  ms: TMemoryStream;
begin
  { cds_pictures.DisableControls;
    cds_pictures.Filter := 'PB_STATUS=''INSERT''';
    cds_pictures.Filtered := true;
    try
    ms := TMemoryStream.Create;
    ms.Position := 0;
    TBlobField(cds_pictures.FieldByName('AR_IMAGE')).SaveToStream(ms);
    ms.Position := 0;
    dmPicture.SetImageInsurance(user.pb_cmp_cd, HN, ARCODE, ms, cds_pictures.FieldByName('AR_IMAGE_FILE').AsString);
    cds_insert.CommandText := 'insert into FNM_AR_IMAGE(PB_CMP_CD, OP_HN, OP_AR_CD, AR_MEMO, '+
    'AR_IMAGE_FILE, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
    QtdStr(user.pb_cmp_cd)+QtdStr(HN)+QtdStr(ARCODE)+
    QtdStr(cds_pictures.FieldByName('AR_MEMO').AsString)+
    QtdStr(cds_pictures.FieldByName('AR_IMAGE_FILE').AsString)+
    QtdStr(User.pb_user_cd)+
    QtdStr(User.pb_user_cd)+
    QtdStr(User.pb_user_cd, ');');
    cds_insert.Execute;
    finally
    ms.Clear;
    ms.Free;
    cds_pictures.Filtered := false;
    cds_pictures.EnableControls;
    end; }
end;

procedure TfrmOPDCardScanPicture.SetDefaultTypeId(const Value: Integer);
begin
  FDefaultTypeId := Value;
end;

procedure TfrmOPDCardScanPicture.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TfrmOPDCardScanPicture.SetIsDisableControl(const Value: Boolean);
begin
  FIsDisableControl := Value;
end;

procedure TfrmOPDCardScanPicture.SetLHN(const Value: string);
begin
  FLHN := Value;
end;

procedure TfrmOPDCardScanPicture.SetNevigator
  (const Value: TSavePatientNevigator);
begin
  FNevigator := Value;
  case Value of
    spnt_None:
      begin
        // cds_pictures.Cancel;
        // dbmo_memo.Enabled := false;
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
        // dbmo_memo.Enabled := false;
      end;
    spnt_Add:
      begin
        // dbmo_memo.Enabled := false;
        b_scan.Enabled := false;
        b_open_file.Enabled := false;
        b_add.Enabled := false;
        b_edit.Enabled := false;
        b_del.Enabled := false;
        b_cancel.Enabled := true;
        b_save.Enabled := true;
        b_open_file.Enabled := true;
        b_scan.Enabled := true;
        g_ar_picture.Enabled := false;
        // dbmo_memo.Enabled := true;
        cds_pictures.Insert;
      end;
    spnt_Edit:
      begin
        // dbmo_memo.Enabled := false;
        b_scan.Enabled := false;
        b_open_file.Enabled := false;
        b_add.Enabled := false;
        b_edit.Enabled := false;
        b_del.Enabled := false;
        b_cancel.Enabled := true;
        b_save.Enabled := true;
        b_open_file.Enabled := false;
        b_scan.Enabled := true;
        g_ar_picture.Enabled := false;
        // dbmo_memo.Enabled := true;
        cds_pictures.Edit;
      end;
    spnt_Del:
      begin
        { dbmo_memo.Enabled := false;
          b_scan.Enabled := false;
          b_open_file.Enabled := false;
          b_add.Enabled := False; }
        // cds_pictures.Delete;
        // b_edit.Enabled := not cds_pictures.IsEmpty;
        // cds_pictures.ApplyUpdates(-1);
        { b_del.Enabled := false;
          b_cancel.Enabled := false;
          b_save.Enabled := true; }

      end;
  end;

end;

procedure TfrmOPDCardScanPicture.SetPatientInfo
  (const Value: TPatientInformation);
begin
  FPatientInfo := Value;
end;

procedure TfrmOPDCardScanPicture.SetPTNAME(const Value: string);
begin
  FPTNAME := Value;
end;

procedure TfrmOPDCardScanPicture.Setroworder(const Value: Integer);
begin
  froworder := Value;
end;

procedure TfrmOPDCardScanPicture.seZoomPropertiesChange(Sender: TObject);
begin
  try
    isbShow.ZoomPercent := TcxSpinEdit(Sender).Value;
    if (isbShow.ZoomPercent >= 0) and (isbShow.ZoomPercent <= 100) then
    begin
      spZoom100.OnClick := nil;
      spZoom100.Down := true;
      spZoom100.OnClick := spZoom100Click;
    end;
    if (isbShow.ZoomPercent > 100) and (isbShow.ZoomPercent <= 200) then
    begin
      spZoom200.OnClick := nil;
      spZoom200.Down := true;
      spZoom200.OnClick := spZoom100Click;
    end;
    if (isbShow.ZoomPercent > 200) and (isbShow.ZoomPercent <= 300) then
    begin
      spZoom300.OnClick := nil;
      spZoom300.Down := true;
      spZoom300.OnClick := spZoom100Click;
    end;
    if (isbShow.ZoomPercent > 300) and (isbShow.ZoomPercent <= 400) then
    begin
      spZoom400.OnClick := nil;
      spZoom400.Down := true;
      spZoom400.OnClick := spZoom100Click;
    end;
  except

  end;
end;

procedure TfrmOPDCardScanPicture.se_ZoomPropertiesChange(Sender: TObject);
begin
  isbShow.ZoomPercent := se_Zoom.Value;
end;

procedure TfrmOPDCardScanPicture.FormCreate(Sender: TObject);
var
  Image: TBitmap;
begin
  Scanner.Threshold := 255;
  cds_pictures.Close;
  cds_pictures.CreateDataSet;
  cds_pictures.Open;
  acSaveAll.Enabled := cds_pictures.RecordCount > 0;
  roworder := 1;
  FUndoGraphic := TDibGraphic.Create;
  Image := TBitmap.Create;
  cxImageList1.GetBitmap(0, Image);
  bChangeView.Glyph := Image;
  Image.free;
end;

procedure TfrmOPDCardScanPicture.cbFeedModePropertiesChange(Sender: TObject);
begin
  if not TcxCheckBox(Sender).Checked then
  begin
    PatientInfo.CompanyCode := '';
    PatientInfo.HospitalNumber := '';
    PatientInfo.HospitalLocalNumber := '';
    PatientInfo.TypeId := 0;
    PatientInfo.VisitNumber := 0;
    PatientInfo.AssignNumber := 0;
    PatientInfo.VisitDate := StrToDate('30/12/1899');
    PatientInfo.AssignDate := StrToDate('30/12/1899');
  end;
end;

procedure TfrmOPDCardScanPicture.cbTypeIdDefaultPropertiesChange
  (Sender: TObject);
begin
  DefaultTypeId := cbTypeIdDefault.ItemIndex;
end;

procedure TfrmOPDCardScanPicture.cds_picturesAfterDelete(DataSet: TDataSet);
var
  B: TBookmark;
  i, J: Integer;
begin
  B := DataSet.GetBookmark;
  DataSet.DisableControls;
  isbShow.Visible := false;
  DataSet.First;
  try
    J := 1;
    while not DataSet.Eof do
    begin
      DataSet.Edit;
      DataSet.FieldByName('roworder').AsInteger := J;
      DataSet.Post;
      DataSet.Next;
      inc(J);
    end;
  finally
    roworder := J;
    DataSet.EnableControls;
    //cds_pictures.DisableControls;
    DataSet.GotoBookmark(B);
    isbShow.Visible := true;
  end;
  UpdateState;
end;

procedure TfrmOPDCardScanPicture.cds_picturesAfterScroll(DataSet: TDataSet);
var
  S: TMemoryStream;
  jpg: TJPEGImage;
begin
  { if cds_pictures.Picture.Graphic=nil then
    begin
    exit;
    end; }

  // TBlobField(DataSet.FieldByName('image'))

  if DataSet.IsEmpty then
    Exit;

  if IsDisableControl then
    Exit;

  try

    S := TMemoryStream.Create;
    // frmShowImage := TfrmShowImage.Create(application);
    TBlobField(DataSet.FieldByName('image')).SaveToStream(S);
    // frmShowImage.ARMemo := cds_pictures.FieldByName('AR_MEMO').AsString;
    S.Position := 0;
    // jpg := TJPEGImage.Create;
    // jpg.LoadFromStream(s);
    // frmShowImage.im_id.Picture.Assign(jpg);
    if S.size > 0 then
      isbShow.LoadFromStream(S, 1);
  finally
    S.free;
  end;
  { try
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
    begin
    AdvPicture1.Picture. := cds_pictures.FieldByName('Image').AsVariant;
    end; }
end;

procedure TfrmOPDCardScanPicture.cds_picturesBeforeDelete(DataSet: TDataSet);
begin
  //cds_pictures.DisableControls;
end;

procedure TfrmOPDCardScanPicture.cxDBImage1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  // ScrollBox1MouseWheel(ScrollBox1, )
  // ScrollBox1.VertScrollBar.
end;

procedure TfrmOPDCardScanPicture.EditRepositoryVisitActivePropertiesChange
  (Sender: TObject);
begin
  // TcxCheckBoxProperties(TcxGridDBCardViewRow(Sender).RepositoryItem.Properties)
  // TcxCheckBoxProperties(TcxGridDBCardViewRow(Sender).RepositoryItem.Properties).
end;

procedure TfrmOPDCardScanPicture.SpeedButton1Click(Sender: TObject);
begin
  case TSpeedButton(Sender).Tag of
    1:
      isbShow.ZoomMode := zmFitToPage;
    2:
      isbShow.ZoomMode := zmFitWidth;
    3:
      isbShow.ZoomMode := zmFitHeight;
    4:
      isbShow.ZoomMode := zmOriginalSize;
    // 5: isb1.ZoomMode := zmOriginalSize;
  end;
end;

procedure TfrmOPDCardScanPicture.SpeedButton2Click(Sender: TObject);
begin
  isbShow.ZoomMode := TZoomMode.zmFitToPage;
end;

procedure TfrmOPDCardScanPicture.SpeedButton4Click(Sender: TObject);
begin
  Rotate(TComponent(Sender).Tag);
end;

procedure TfrmOPDCardScanPicture.SpeedButton5Click(Sender: TObject);
begin
  isbShow.ZoomMode := TZoomMode.zmFullPage;
end;

procedure TfrmOPDCardScanPicture.SpeedButton6Click(Sender: TObject);
begin
  isbShow.ZoomMode := TZoomMode.zmOriginalSize;
end;

procedure TfrmOPDCardScanPicture.spZoom100Click(Sender: TObject);
begin
  isbShow.ZoomPercent := TComponent(Sender).Tag;
  seZoom.Value := isbShow.ZoomPercent;
end;

procedure TfrmOPDCardScanPicture.UpdateState;
begin
  RzLEDDisplay1.Caption := inttostr(cds_pictures.RecordCount);
end;

procedure TfrmOPDCardScanPicture.UpdateStatus;
begin
  RzLEDDisplay1.Caption := inttostr(cds_pictures.RecordCount);
  acSaveAll.Enabled := cds_pictures.RecordCount > 0;
end;

procedure TfrmOPDCardScanPicture.Rotate(r: Integer);
var
  Transform: TRotateTransform;
  S: TMemoryStream;
begin
  FUndoGraphic.Assign(isbShow.Graphic);
  Transform := TRotateTransform.Create;
  try
    Transform.OnProgress := Self.OnProgress;
    Transform.Angle := r;
    Transform.ApplyOnDest(FUndoGraphic, isbShow.Graphic);
    S := TMemoryStream.Create;
    S.Position := 0;
    isbShow.Graphic.SaveToStream(S);
    S.Position := 0;
    cds_pictures.Edit;
    TBlobField(cds_pictures.FieldByName('Image')).LoadFromStream(S);
    cds_pictures.Post;
  finally
    S.free;
    Transform.free;
  end;
  isbShow.Redraw(true);
end;

end.
