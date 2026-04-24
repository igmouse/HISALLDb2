unit frmVideoCaptureUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DSPack, ExtCtrls, cxPC, cxControls, Menus,
  cxLookAndFeelPainters, StdCtrls, cxButtons, DirectShow9, DSUtil, CommonKHS,
  cxGraphics, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkSide, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinDarkRoom,
  dxSkinFoggy, dxSkinSeven, dxSkinSharp, DSUtils;

type
  TfrmVideoCapture = class(TForm)
    VideoWindow: TVideoWindow;
    Filter: TFilter;
    FilterGraph: TFilterGraph;
    SampleGrabber: TSampleGrabber;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Panel4: TPanel;
    img1: TImage;
    Panel1: TPanel;
    img4: TImage;
    Panel2: TPanel;
    img2: TImage;
    Panel3: TPanel;
    img3: TImage;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    pp_device: TPopupMenu;
    b_capture: TcxButton;
    b_clear: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure b_captureClick(Sender: TObject);
    procedure b_clearClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure img1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Img: array [0..3] of TImage;
    FSelect: integer;
    procedure ClearPic;
    procedure OnSelectDevice(sender: TObject);
  end;

var
  frmVideoCapture: TfrmVideoCapture;
  SysDev: TSysDevEnum;

implementation

{$R *.dfm}

procedure TfrmVideoCapture.FormCreate(Sender: TObject);
var
  i: integer;
  Device: TMenuItem;
begin
  FSelect := 0;
  SysDev:= TSysDevEnum.Create(CLSID_VideoInputDeviceCategory);
  if SysDev.CountFilters > 0 then
  begin
    for i := 0 to SysDev.CountFilters - 1 do
    begin
      Device := TMenuItem.Create(pp_device);
      Device.Caption := SysDev.Filters[i].FriendlyName;
      Device.Tag := i;
      Device.OnClick := OnSelectDevice;
      pp_device.Items.Add(Device);
    end;
  end;
  Img[0] := Img1;
  Img[1] := Img2;
  Img[2] := Img3;
  Img[3] := Img4;
end;

procedure TfrmVideoCapture.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  //if SysDev.CountFilters <= 0 then
  begin
    SysDev.Free;
    FilterGraph.ClearGraph;
    FilterGraph.Active := false;
  end;
end;

procedure TfrmVideoCapture.b_captureClick(Sender: TObject);
var
  i: integer;
begin
  i := 0;
  while i<=3 do
  begin
    if img[i].Picture.Bitmap.Empty then
    begin
      SampleGrabber.GetBitmap(img[i].Picture.Bitmap);
      Label1.Caption := 'ภาพที่ '+inttostr(i+1);
      Label2.Caption := 'เลือกภาพที่ '+inttostr(i+1);
      FSelect := i+1;
      exit;
    end;
    inc(i);
  end;
  if i>=4 then
  begin
    ClearPic;
  end;
end;

procedure TfrmVideoCapture.ClearPic;
begin
  {img[0].Picture.Bitmap.Dormant;
  img[1].Picture.Bitmap.Dormant;
  img[2].Picture.Bitmap.Dormant;
  img[3].Picture.Bitmap.Dormant;
  img[0].Picture.Bitmap.FreeImage;
  img[1].Picture.Bitmap.FreeImage;
  img[2].Picture.Bitmap.FreeImage;
  img[3].Picture.Bitmap.FreeImage;}
  img[0].Picture.Bitmap.ReleaseHandle;
  img[1].Picture.Bitmap.ReleaseHandle;
  img[2].Picture.Bitmap.ReleaseHandle;
  img[3].Picture.Bitmap.ReleaseHandle;
  img[0].Stretch := false;
  img[1].Stretch := false;
  img[2].Stretch := false;
  img[3].Stretch := false;

  img[0].Stretch := true;
  img[1].Stretch := true;
  img[2].Stretch := true;
  img[3].Stretch := true;
  FSelect:=0;
  Label1.Caption := 'ภาพที่ -';
  Label2.Caption := 'เลือกภาพที่ -';
  //img1.Picture.Bitmap.Dormant;
  //img2.Picture.Bitmap.FreeImage;
  //img3.Picture.Bitmap.FreeImage;
  //img4.Picture.Bitmap.FreeImage;
end;

procedure TfrmVideoCapture.OnSelectDevice(sender: TObject);
begin
  FilterGraph.ClearGraph;
  FilterGraph.Active := false;
  Filter.BaseFilter.Moniker := SysDev.GetMoniker(TMenuItem(Sender).tag);
  FilterGraph.Active := true;
  with FilterGraph as ICaptureGraphBuilder2 do
    RenderStream(@PIN_CATEGORY_PREVIEW, nil, Filter as IBaseFilter, SampleGrabber as IBaseFilter, VideoWindow as IbaseFilter);
  FilterGraph.Play;
end;

procedure TfrmVideoCapture.b_clearClick(Sender: TObject);
begin
  ClearPic;
end;

procedure TfrmVideoCapture.FormShow(Sender: TObject);
var
  i: integer;
begin
  //if SysDev.CountFilters <= 0 then
  if DefaultHN.capture<>'' then
  begin
    for i:=0 to pp_device.Items.Count-1 do
    begin
      if LowerCase(pp_device.Items.Items[i].Caption)=LowerCase(DefaultHN.capture) then
      begin
        OnSelectDevice(pp_device.Items.Items[i]);
      end;
    end;
  end
  else
  begin
    OnSelectDevice(pp_device.Items.Items[0]);
  end;
end;

procedure TfrmVideoCapture.b_okClick(Sender: TObject);
begin
  if FSelect=0 then
  begin
    MessageDlg('ไม่ได้เลือกภาพหรือยังไม่ได้ Capture', mtError, [mbOK], 0);
    exit;
  end;
  ModalResult := id_ok;
end;

procedure TfrmVideoCapture.img1Click(Sender: TObject);
begin
  if TImage(Sender).Picture.Bitmap.Empty then
  begin
    exit;
  end;
  FSelect := TImage(Sender).Tag; 
  Label2.Caption := 'เลือกภาพที่ '+inttostr(TImage(Sender).Tag);
end;

end.
