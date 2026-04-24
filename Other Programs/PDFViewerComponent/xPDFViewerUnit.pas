unit xPDFViewerUnit;

interface

uses
  SysUtils, Classes, ViewItemUnit, VisitDateUnit, WPViewPDF3, ModelUnit,
  Generics.Collections, Menus, cxButtons, WaittingProgressUnit, Forms,
  WPDF_ViewCommands, Windows, UtilsUnit;

type
  TxPDFViewer = class(TComponent)
  private
    { Private declarations }
    FMenuSelectDates: TPopupMenu;
    FPdfView: TWPViewPDF;
    FSelectedIndex: TViewItem;
    FProfile: TProfile;
    FButtonViewer: TButtonViewer;
    FViewItems: TList<TViewItem>;
    FStatus: TStatus;
    FDoctorCode: string;
    procedure SetMenuSelectDates(const Value: TPopupMenu);
    procedure SetPdfView(const Value: TWPViewPDF);
    procedure SetSelectedIndex(const Value: TViewItem);
    procedure SetProfile(const Value: TProfile);
    procedure SetButtonViewer(const Value: TButtonViewer);
    procedure SetViewItems(const Value: TList<TViewItem>);
    procedure SetStatus(const Value: TStatus);
    procedure First(Sender: TObject);
    procedure Prev(Sender: TObject);
    procedure Next(Sender: TObject);
    procedure Last(Sender: TObject);
    procedure PageCount(Sender: TObject);
    procedure Company_GHN_NotifyActivate(Sender: TObject);
    procedure PdfViewViewerMessage(Sender: TObject; var ID: Integer;
      Param: Integer);
    procedure SetDoctorCode(const Value: string);
  protected
    { Protected declarations }
    property ViewItems: TList<TViewItem>read FViewItems write SetViewItems;
    function FindViewItem(ViewItem: Integer): Integer;
    procedure SelectMenu(PopupMenu: TPopupMenu);
    function CheckButton: boolean;
    procedure buttonFirst(Button: TcxButton);
    procedure buttonPrev(Button: TcxButton);
    procedure buttonNext(Button: TcxButton);
    procedure buttonLast(Button: TcxButton);
    function GetLHN(GHN: string): string;
    function GetShowPatientInformation(LHN: string): string;
    function CheckButtonStatus: boolean;
  public
    { Public declarations }
    procedure SelectViewItem(ViewItem: Integer);
    procedure SelectViewItemByDate(AViewItem: Integer; ADate: TDateTime);
    constructor Create(AOwner: TComponent); override;
    Destructor Destroy; override;
    property SelectedIndex
      : TViewItem read FSelectedIndex write SetSelectedIndex;
    procedure NotifyPDFChange(APDF: TMemoryStream; ActiveDate: TDateTime;
      First, Prov, Next, Last: boolean; MaxCount: Integer);
    procedure Clear;
    function GetGHN(LHN: string): string;
  published
    { Published declarations }
    property MenuSelectDates: TPopupMenu read FMenuSelectDates write
      SetMenuSelectDates;
    property PdfView: TWPViewPDF read FPdfView write SetPdfView;
    property Profile: TProfile read FProfile write SetProfile;
    property ButtonViewer: TButtonViewer read FButtonViewer write
      SetButtonViewer;
    property Status: TStatus read FStatus write SetStatus;
    property DoctorCode: string read FDoctorCode write SetDoctorCode;
    //property DoctorCode: string read FDoctorCode write SetDoctorCode;
  end;

procedure Register;

implementation

uses xButtonViewerUnit;

procedure Register;
begin
  RegisterComponents('HISKHS', [TxPDFViewer, TxButtonViewer]);
end;

{ TxPDFViewer }

function TxPDFViewer.GetLHN(GHN: string): string;
var
  LocalHospitalNumber: TLocalHospitalNumber;
  url: string;
begin
  url := Profile.URI + 'GetNewLocalHospitalnumberByHospitalNumber?companyCode=' +
    Profile.CompanyCode + '&hospitalNumber=' + GHN;
  LocalHospitalNumber := TUtil.GetServiceToObject<TLocalHospitalNumber>(url);
  result := LocalHospitalNumber.LHospitalNumber;
end;

function TxPDFViewer.GetGHN(LHN: string): string;
var
  GlobalHospitalNumber: TGlobalHospitalNumber;
  url: string;
begin
  url := Profile.URI + 'GetNewHospitalnumberByLocalHospitalnumber?companyCode=' +
    Profile.CompanyCode + '&localHospitalNumber=' + LHN;
  GlobalHospitalNumber := TUtil.GetServiceToObject<TGlobalHospitalNumber>(url);
  result := GlobalHospitalNumber.GHospitalNumber;
end;

function TxPDFViewer.GetShowPatientInformation(LHN: string)
  : string;
var
  Patient: TPatient;
  url: string;
begin
  url := Profile.URI + 'GetNewPatientInfomationByLocalHospitalnumber?companyCode=' +
    Profile.CompanyCode + '&localHospitalNumber=' + LHN;
  Patient := TUtil.GetServiceToObject<TPatient>(url);
  result := Patient.PatientInfo;
end;

{procedure TxPDFViewer.GetLocalHNByHN(GHN: string);
var
  LocalHN: string;
begin
  LocalHN := GetLHN(CompanyCode, GHN);
  GetShowPatientInformation(CompanyCode, LocalHN);

end;}

procedure TxPDFViewer.buttonFirst(Button: TcxButton);
begin
  Button.OnClick := First;
end;

procedure TxPDFViewer.buttonLast(Button: TcxButton);
begin
  Button.OnClick := Last;
end;

procedure TxPDFViewer.buttonNext(Button: TcxButton);
begin
  Button.OnClick := Next;
end;

procedure TxPDFViewer.buttonPrev(Button: TcxButton);
begin
  Button.OnClick := Prev;
end;

function TxPDFViewer.CheckButton: boolean;
begin
  result := true;
  if ((ButtonViewer.FirstButton = nil) or (ButtonViewer.PreviousButton = nil)
      or (ButtonViewer.NextButton = nil) or (ButtonViewer.LastButton = nil))
    then
  begin
    result := false;
  end;
end;

function TxPDFViewer.CheckButtonStatus: boolean;
begin

end;

procedure TxPDFViewer.Clear;
begin
  ViewItems.Clear;
  PdfView.Clear;
end;

procedure TxPDFViewer.Company_GHN_NotifyActivate(Sender: TObject);
var
  Profile: TProfile;
begin
  Profile := TProfile(Sender);
  if (trim(Profile.URI)='') or (trim(Profile.GHN)='') then
    exit;
  Profile.LocalHospitalNumber := GetLHN(Profile.GHN);
  Profile.Information := GetShowPatientInformation(Profile.LocalHospitalNumber);
end;

constructor TxPDFViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Profile := TProfile.Create;
  ButtonViewer := TButtonViewer.Create;
  Status := TStatus.Create;
  ViewItems := TList<TViewItem>.Create;
  ButtonViewer.OnFirstActivate := buttonFirst;
  ButtonViewer.OnProvActivate := buttonPrev;
  ButtonViewer.OnNextActivate := buttonNext;
  ButtonViewer.OnLastActivate := buttonLast;
  Profile.OnPageCountActivate := PageCount;
  Profile.OnNotifyActivate := Company_GHN_NotifyActivate;
  frmWaitingProgress := TfrmWaitingProgress.Create(nil);
end;

destructor TxPDFViewer.Destroy;
begin
  ViewItems.Free;
  Profile.Free;
  ButtonViewer.Free;
  Status.Free;
  ButtonViewer.OnFirstActivate := nil;
  ButtonViewer.OnProvActivate := nil;
  ButtonViewer.OnNextActivate := nil;
  ButtonViewer.OnLastActivate := nil;
  // frmWaitingProgress.Parent := nil;
  frmWaitingProgress.Free;
  inherited;
end;

function TxPDFViewer.FindViewItem(ViewItem: Integer): Integer;
var
  Item: TViewItem;
  i: Integer;
begin
  result := -1;
  i := 1;
  for Item in ViewItems do
  begin
    if Item.ItemIndex = ViewItem then
    begin
      result := i;
      exit;
    end;
    inc(i);
  end;
end;

procedure TxPDFViewer.First(Sender: TObject);
begin
  SelectedIndex.First;
end;

procedure TxPDFViewer.Last(Sender: TObject);
begin
  SelectedIndex.Last;
end;

procedure TxPDFViewer.Next(Sender: TObject);
begin
  SelectedIndex.Next;
end;

procedure TxPDFViewer.PageCount(Sender: TObject);
begin
  Clear;
end;

procedure TxPDFViewer.PdfViewViewerMessage(Sender: TObject; var ID: Integer;
  Param: Integer);
var
  P: TPoint;
begin
  if PdfView.PageCount = 0 then
    exit;
  if PdfView.PageCount >= SelectedIndex.SelectedVisitDate.MaxCount then
    exit;
  if ID = 104 then
    if Param = PdfView.PageCount - 1 then
    begin
      if frmWaitingProgress <> nil then
      begin
        P := PdfView.ClientToScreen(Point(0, 0));
        // frmWaitingProgress.Parent := PdfView;
        frmWaitingProgress.Left := P.X + ((PdfView.Width div 2) -
            (frmWaitingProgress.Width div 2));
        frmWaitingProgress.Top := P.Y + ((PdfView.Height div 2) -
            (frmWaitingProgress.Height div 2));
        // frmWaitingProgress.
        frmWaitingProgress.Show;
        Application.ProcessMessages;
      end;
      try
        SelectedIndex.SelectedVisitDate.PDFVisitDate;
        if PdfView.PageCount > 0 then
        begin
          if SelectedIndex.SelectedVisitDate.MsPdf.Size = 0 then
          begin
            PdfView.Plus.SaveToStream(SelectedIndex.SelectedVisitDate.MsPdf);
          end
          else
          begin
            // SelectedIndex.SelectedVisitDate.MsPdf.Position := 0;
            // PdfView.Clear;
            // PdfView.LoadFromStream(SelectedIndex.SelectedVisitDate.MsPdf);
            // PdfView.Plus.SaveToFile('c:\temp\1.pdf');

            PdfView.LoadFromStream(SelectedIndex.SelectedVisitDate.MsPdf);
            PdfView.Plus.SetSecurityPFlags(0);
            PdfView.CommandEx(COMPDF_SetSecurityFlags, 0);
            PdfView.SecurityOptions := [];
            // SelectedIndex.SelectedVisitDate.MsPdf.Clear;
            PdfView.Plus.SaveToStream(SelectedIndex.SelectedVisitDate.MsPdf);
          end;
          if Status.MaxPageCount <> nil then
          begin
            Status.MaxPageCount.Caption := FormatCurr('#,##0',
              SelectedIndex.SelectedVisitDate.MaxCount);
          end;
        end;
      finally
        if frmWaitingProgress <> nil then
        begin
          frmWaitingProgress.Hide;
          PdfView.SetFocus;
          // frmWaitingProgress.Parent := nil;
          Application.ProcessMessages;
        end;
      end;
    end;
end;

procedure TxPDFViewer.NotifyPDFChange(APDF: TMemoryStream;
  ActiveDate: TDateTime; First, Prov, Next, Last: boolean;
  MaxCount: Integer);
begin
  if APDF = nil then
  begin
    Status.SelectDateTime.Caption := '--- No data ---';
    if CheckButton then
    begin
      ButtonViewer.FirstButton.Enabled := false;
      ButtonViewer.PreviousButton.Enabled := false;
      ButtonViewer.NextButton.Enabled := false;
      ButtonViewer.LastButton.Enabled := false;
    end;
    if Status.MaxPageCount <> nil then
      Status.MaxPageCount.Caption := 'No data';
    PdfView.Clear;
    exit;
  end;
  if APDF.Size = 0 then
  begin
    Status.SelectDateTime.Caption := '--- No data ---';
    if CheckButton then
    begin
      ButtonViewer.FirstButton.Enabled := false;
      ButtonViewer.PreviousButton.Enabled := false;
      ButtonViewer.NextButton.Enabled := false;
      ButtonViewer.LastButton.Enabled := false;
    end;
    if Status.MaxPageCount <> nil then
      Status.MaxPageCount.Caption := 'No data';
    PdfView.Clear;
    exit;
  end;

  // APDF.Position := 0;
  APDF.Position := 0;
  PdfView.Clear;
  PdfView.LoadFromStream(APDF);
  if ActiveDate <= StrToDate('01/01/1900') then
  begin
    Status.SelectDateTime.Caption := '--- Scrolling ---';
    if CheckButton then
    begin
      ButtonViewer.FirstButton.Enabled := false;
      ButtonViewer.PreviousButton.Enabled := false;
      ButtonViewer.NextButton.Enabled := false;
      ButtonViewer.LastButton.Enabled := false;
    end;
    if Status.MaxPageCount <> nil then
      Status.MaxPageCount.Caption := FormatCurr('#,##0', MaxCount);
    exit;
  end
  else
  begin
    Status.SelectDateTime.Caption := FormatDateTime('dd/mm/yyyy', ActiveDate);
  end;
  if Status.MaxPageCount <> nil then
    Status.MaxPageCount.Caption := FormatCurr('#,##0', MaxCount);
  if CheckButton then
  begin
    ButtonViewer.FirstButton.Enabled := First;
    ButtonViewer.PreviousButton.Enabled := Prov;
    ButtonViewer.NextButton.Enabled := Next;
    ButtonViewer.LastButton.Enabled := Last;
  end;
end;

procedure TxPDFViewer.Prev(Sender: TObject);
begin
  SelectedIndex.Prev;
end;

procedure TxPDFViewer.SelectMenu(PopupMenu: TPopupMenu);
begin
  if MenuSelectDates <> nil then
  begin
    MenuSelectDates := PopupMenu;
  end;
  if Status.SelectDateTime <> nil then
  begin
    Status.SelectDateTime.PopupMenu := PopupMenu;
  end;
end;

procedure TxPDFViewer.SelectViewItem(ViewItem: Integer);
var
  i: Integer;
begin
  i := FindViewItem(ViewItem);
  if i = -1 then
  begin
    SelectedIndex := TViewItem.Create(ViewItem, Profile.URI,
      Profile.CompanyCode, Profile.GHN, Profile.PageCount);
    ViewItems.Add(SelectedIndex);
    SelectedIndex.OnPDFPoint := NotifyPDFChange;
    SelectedIndex.FirstSelect;
  end
  else
  begin
    ViewItems.Items[i - 1];
    SelectedIndex.SelectedPage := PdfView.Page;
    SelectedIndex := ViewItems.Items[i - 1];
    if not Assigned(SelectedIndex.SelectedVisitDate.MsPdf) then
    begin
      Status.SelectDateTime.Caption := '--- No data ---';
      ButtonViewer.FirstButton.Enabled := false;
      ButtonViewer.PreviousButton.Enabled := false;
      ButtonViewer.NextButton.Enabled := false;
      ButtonViewer.LastButton.Enabled := false;
      PdfView.Clear;
    end
    else
    begin
      // SelectedIndex.FirstSelect;
      // SelectedIndex.SelectDate(SelectedIndex.SelectedDate);
      SelectedIndex.SelectDateSec(SelectedIndex.SelectedDate);

    end;
    PdfView.Page := SelectedIndex.SelectedPage;
    // PdfView.Clear;
    // PdfView.LoadFromStream(SelectedIndex.SelectedVisitDate.MsPdf);
  end;
  SelectMenu(SelectedIndex.VisitMenu);
end;

procedure TxPDFViewer.SelectViewItemByDate(AViewItem: Integer;
  ADate: TDateTime);
var
  i: Integer;
begin
  i := FindViewItem(AViewItem);
  if i = -1 then
  begin
    SelectedIndex := TViewItem.Create(AViewItem, Profile.URI,
      Profile.CompanyCode, Profile.GHN, Profile.PageCount);
    ViewItems.Add(SelectedIndex);
    SelectedIndex.OnPDFPoint := NotifyPDFChange;
    SelectedIndex.SelectDateSec(ADate);
  end
  else
  begin
    ViewItems.Items[i - 1];
    SelectedIndex.SelectedPage := PdfView.Page;
    SelectedIndex := ViewItems.Items[i - 1];
    if not Assigned(SelectedIndex.SelectedVisitDate.MsPdf) then
    begin
      Status.SelectDateTime.Caption := '--- No data ---';
      ButtonViewer.FirstButton.Enabled := false;
      ButtonViewer.PreviousButton.Enabled := false;
      ButtonViewer.NextButton.Enabled := false;
      ButtonViewer.LastButton.Enabled := false;
      PdfView.Clear;
    end
    else
    begin
      SelectedIndex.SelectDateSec(ADate);
    end;
    PdfView.Page := SelectedIndex.SelectedPage;
  end;
  SelectMenu(SelectedIndex.VisitMenu);
end;

procedure TxPDFViewer.SetButtonViewer(const Value: TButtonViewer);
begin
  FButtonViewer := Value;
end;

procedure TxPDFViewer.SetDoctorCode(const Value: string);
begin
  FDoctorCode := Value;
end;

procedure TxPDFViewer.SetViewItems(const Value: TList<TViewItem>);
begin
  FViewItems := Value;
end;

procedure TxPDFViewer.SetMenuSelectDates(const Value: TPopupMenu);
begin
  FMenuSelectDates := Value;
end;

procedure TxPDFViewer.SetPdfView(const Value: TWPViewPDF);
var
  P: TPoint;
begin
  FPdfView := Value;
  FPdfView.OnViewerMessage := PdfViewViewerMessage;
  if frmWaitingProgress <> nil then
  begin
    P := PdfView.ClientToScreen(Point(0, 0));
    frmWaitingProgress.Top := P.X + (frmWaitingProgress.Width div 2);
    frmWaitingProgress.Left := P.Y + (frmWaitingProgress.Height div 2);
  end;
end;

procedure TxPDFViewer.SetProfile(const Value: TProfile);
begin
  FProfile := Value;
end;

procedure TxPDFViewer.SetSelectedIndex(const Value: TViewItem);
begin
  FSelectedIndex := Value;
end;

procedure TxPDFViewer.SetStatus(const Value: TStatus);
begin
  FStatus := Value;
end;

end.
