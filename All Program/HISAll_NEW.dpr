program HISAll_NEW;

{$R *.dres}

uses
  Forms,
  midaslib,
  IniFiles,
  SysUtils,
  Classes,
  Windows,
  DBClient,
  Dialogs,
  Variants,
  DB,
  ObjBrkr,
  Controls,
  cxGraphics,
  cxLookAndFeels,
  cxLabel,
  cxLookAndFeelPainters,
  cxRadioGroup,
  MainUnit in 'MainUnit.pas' {MainFrm},
  dmMasterUnit in 'dmMasterUnit.pas' {dm_master: TDataModule},
  LoginUnit in 'LoginUnit.pas' {LoginFrm},
  dmRegUnit in '..\Registeration\dmRegUnit.pas' {dm_reg: TDataModule},
  MasterRegUnit in '..\Master Registeration\MasterRegUnit.pas' {MasterRegFrm},
  MasterFrameUnit in '..\Master Registeration\MasterFrameUnit.pas' {MasterFrame: TFrame},
  MasterRegTypeUnit in '..\Master Registeration\MasterRegTypeUnit.pas' {MasterTypeFrame: TFrame},
  AR_MASUnit in '..\Master Registeration\AR_MASUnit.pas' {ARMASFrame: TFrame},
  MasterARUnit in '..\Master Registeration\MasterARUnit.pas' {MasterARFrame: TFrame},
  LogoutProcessUnit in 'LogoutProcessUnit.pas' {LogoutprocessFrm},
  MasterDepartFrameUnit in '..\Master Registeration\MasterDepartFrameUnit.pas' {MasterDepartFrame: TFrame},
  MasterFraUnit in '..\Master Registeration\MasterFraUnit.pas' {MasterTypeFra: TFrame},
  MasterPFXFraUnit in '..\Master Registeration\MasterPFXFraUnit.pas' {MasterPFXFra: TFrame},
  MasterStreetUnit in '..\Master Registeration\MasterStreetUnit.pas' {MasterStreetFra: TFrame},
  MasterNationUnit in '..\Master Registeration\MasterNationUnit.pas' {MasterNationFra: TFrame},
  MasterOccuUnit in '..\Master Registeration\MasterOccuUnit.pas' {MasterOccuFra: TFrame},
  MasterARFraUnit in '..\Master Registeration\MasterARFraUnit.pas' {MasterARFra: TFrame},
  MasterRightUnit in '..\Master Registeration\MasterRightUnit.pas' {MasterRightFra: TFrame},
  MasterDepartUnit in '..\Master Registeration\MasterDepartUnit.pas' {MasterDepartFra: TFrame},
  MasterRectUnit in '..\Master Registeration\MasterRectUnit.pas' {MasterRectFra: TFrame},
  MasterCreedUnit in '..\Master Registeration\MasterCreedUnit.pas' {MasterCreedFra: TFrame},
  TranferedUnit in '..\Registeration\Frames\TranferedUnit.pas' {TranferedFra: TFrame},
  SetHNUnit in '..\Registeration\SetHNUnit.pas' {SetHNFrm},
  MasterFMNCodeUnit in '..\Master Registeration\MasterFMNCodeUnit.pas' {MasterFMNCodeFra: TFrame},
  MasterDISCTypeUnit in '..\Master Registeration\MasterDISCTypeUnit.pas' {MasterDISCTypeFra: TFrame},
  MasterExpendGrp1Unit in '..\Master Registeration\MasterExpendGrp1Unit.pas' {MasterExpendgrp1Fra: TFrame},
  MasterExpendGrp2Unit in '..\Master Registeration\MasterExpendGrp2Unit.pas' {MasterExpendgrp2Fra: TFrame},
  MasterExpendGrp3Unit in '..\Master Registeration\MasterExpendGrp3Unit.pas' {MasterExpendGrp3Fra: TFrame},
  MasterTranferUnit in '..\Master Registeration\MasterTranferUnit.pas' {MasterTranferFra: TFrame},
  MasterFNMUnit in '..\Master Registeration\MasterFNMUnit.pas' {MasterFNMFrm},
  MasterDocTypeUnit in '..\Master Registeration\MasterDocTypeUnit.pas' {MasterDocTypeFra: TFrame},
  DailyOPDUnit in '..\Finance OPD\DailyOPDUnit.pas' {DailyOPDFrm},
  FinOPDUnit in '..\Finance OPD\FinOPDUnit.pas' {FinOPDFra: TFrame},
  DMFinOPDUnit in '..\Finance OPD\DMFinOPDUnit.pas' {dm_finopd: TDataModule},
  DoctorFeeUnit in '..\Finance OPD\DoctorFeeUnit.pas' {DoctorFeeFrm},
  OPDKeepFrmUnit in '..\Finance OPD\OPDKeepFrmUnit.pas' {FNOPDKeepFrm},
  ChangeOPDCard in '..\Change OPD\ChangeOPDCard.pas' {ChangeOPDCardFrm},
  FinOrderRigthUnit in '..\Finance OPD\FinOrderRigthUnit.pas' {FinOrderRigthFrm},
  CashUnit in '..\Finance OPD\CashUnit.pas' {CashFra: TFrame},
  ShowCashIPDUnit in '..\Finance IPD\ShowCashIPDUnit.pas' {ShowIPDCashFrm},
  DocumentFNOPDUnit in '..\Finance OPD\DocumentFNOPDUnit.pas' {DocumentFNOPDFrm},
  DailyIPDUnit in '..\Finance IPD\DailyIPDUnit.pas' {DailyIPDFrm},
  DMFinIPDUnit in '..\Finance IPD\DMFinIPDUnit.pas' {dm_finipd: TDataModule},
  FinIPDUnit in '..\Finance IPD\FinIPDUnit.pas' {FinIPDFra: TFrame},
  IPDKeepFrmUnit in '..\Finance IPD\IPDKeepFrmUnit.pas' {FNIPDKeepFrm},
  FinIPDOrderRigthUnit in '..\Finance IPD\FinIPDOrderRigthUnit.pas' {FinIPDOrderRigthFrm},
  DocumentFNIPDUnit in '..\Finance IPD\DocumentFNIPDUnit.pas' {DocumentFNIPDFrm},
  ShowCashUnit in '..\Finance OPD\ShowCashUnit.pas' {ShowCashFrm},
  RegDailyUnit in '..\Registeration\Forms\RegDailyUnit.pas' {RegDailyFrm},
  OldPTReferUnit in '..\Registeration\Forms\OldPTReferUnit.pas' {OldPTReferFrm},
  SendToUnit in '..\Registeration\Forms\SendToUnit.pas' {SendToFrm},
  ConfirmUnit in '..\Registeration\Forms\ConfirmUnit.pas' {ConfirmFrm},
  CheckLogonUnit in 'CheckLogonUnit.pas',
  FrmORUnit in '..\Finance Check\Frames\FrmORUnit.pas' {fraFinanceChack: TFrame},
  SpUnit in 'SpUnit.pas' {SpFrm},
  frmRightUnit in '..\Finance OPD\frmRightUnit.pas' {frmRight},
  dmPrintUnit in '..\Print Report\dmPrintUnit.pas' {dm_prinserver: TDataModule},
  OPDDiscountUnit in '..\Finance OPD\OPDDiscountUnit.pas' {FrmOPDDiscount},
  frmFINInvoiceUnit in '..\Reports\frmFINInvoiceUnit.pas' {frmFINInvoice},
  fraOPDReportUnit in '..\Reports\fraOPDReportUnit.pas' {fraOPDReport: TFrame},
  FraRegListUnit in '..\Registeration\Frames\FraRegListUnit.pas' {FraRegList: TFrame},
  FraRegICD910Unit in '..\Registeration\Frames\FraRegICD910Unit.pas' {FraRegICD910: TFrame},
  frmFINOPDDocUnit in '..\Reports\frmFINOPDDocUnit.pas' {frmFINOPDDoc},
  FrmCheckInUnit in '..\Reports\FrmCheckInUnit.pas' {FrmCheckIn},
  DepositValueUnit in 'DepositValueUnit.pas' {FrmDeposit},
  frmIPDRightUnit in '..\Finance IPD\frmIPDRightUnit.pas' {frmIPDRight},
  DocDateUnit in '..\Finance OPD\DocDateUnit.pas' {frmDocDate},
  GetICD910Unit in '..\ICD9-10\GetICD910Unit.pas' {GetICD910Frm},
  PrtCreditCardUnit in '..\Print Report\PrtCreditCardUnit.pas' {frmCreditCard},
  ExtraUnit in '..\Finance\HISExtra\ExtraUnit.pas' {frmExtra},
  PasswordUnit in '..\Login\PasswordUnit.pas' {frmLogin},
  MessageUnit in '..\Messages\MessageUnit.pas' {frmMessage},
  SelectUnit in '..\Selects\SelectUnit.pas' {frmSelect},
  fraRegIPDUnit in '..\Registeration\Frames\fraRegIPDUnit.pas' {fraRegIPD: TFrame},
  SendMsgFrm in '..\MemoDlg.dll\SendMsgFrm.pas' {frmSendMsg},
  PrtTotalIPDUnit in '..\Print Report\PrtTotalIPDUnit.pas' {frmPrtTotal},
  frmDocUnit in '..\Change Doctor\frmDocUnit.pas' {frmDoc},
  frmChangeRightUnit in '..\Change Right\frmChangeRightUnit.pas' {frmChangeRigth},
  AppointmentShowMsgUnit in '..\Appointment\AppointmentShowMsgUnit.pas' {frmAppointmentShowmsg},
  FinCheckMainUnit in '..\Finance Check\Forms\FinCheckMainUnit.pas' {FrmFinCheckMain},
  CheckDMUnit in '..\Finance Check\DM\CheckDMUnit.pas' {dm_check: TDataModule},
  DocumentFNEXTRAUnit in '..\Finance\HISExtra\DocumentFNEXTRAUnit.pas' {DocumentFNEXTRAFrm},
  SearchHNExtraUnit in '..\Finance\HISExtra\SearchHNExtraUnit.pas' {frmSearchHNExtra},
  ICD109OPDUnit in '..\ICD9-10\ICD109OPDUnit.pas' {FrmICD109OPD},
  ICD109IPDUnit in '..\ICD9-10\ICD109IPDUnit.pas' {FrmICD109IPD},
  ARInfomationUnit in '..\Marketing\ARInfomationUnit.pas' {frmARInfomation},
  Contract in '..\Marketing\Contract.pas' {ContractFrm},
  DepositUnit in '..\Finance\HISDeposit\DepositUnit.pas' {DepositFrm},
  frmDepositReportUnit in '..\Reports\frmDepositReportUnit.pas' {frmDepositReport},
  fraRegReportUnit in '..\Reports\fraRegReportUnit.pas' {fraRegReport: TFrame},
  frmRegReportUnit in '..\Reports\frmRegReportUnit.pas' {fraReport: TFrame},
  frmRegNewUnit in '..\Reports\frmRegNewUnit.pas' {frmRegNew},
  frmXRegNewUnit in '..\Reports\frmXRegNewUnit.pas' {frmRegNew2},
  MessageWaitingUnit in '..\Message\MessageWaitingUnit.pas' {frmMessageWaiting},
  AboutUnit in 'AboutUnit.pas' {FrmAbout},
  frmFINCheckUnit in '..\Reports\frmFINCheckUnit.pas' {frmFINCheck},
  PrtArrearsUnit in '..\Print Report\PrtArrearsUnit.pas' {FrmArrears},
  fraCardUnit in '..\Registeration\Frames\fraCardUnit.pas' {fraCard: TFrame},
  frmRegOPDUnit in '..\Reports\frmRegOPDUnit.pas' {frmRegOPD},
  SearchICD910Unit in '..\ICD9-10\SearchICD910Unit.pas' {FrmSearchICQ109},
  frmToptenUnit in '..\Reports\frmToptenUnit.pas' {frmTopten},
  PrtManegerUnit in '..\Print Report\PrtManegerUnit.pas' {ManegerFrm},
  CopyPasteUnit in '..\Register\CopyPasteUnit.pas' {FrmCopyPaste},
  UserLoginUnit in '..\UserLogin\UserLoginUnit.pas' {FrmUserLogin},
  frmSpeedtimeUnit in '..\Reports\frmSpeedtimeUnit.pas' {frmSpeedTime},
  frmFinanceCategoryRptUnit in '..\Reports\frmFinanceCategoryRptUnit.pas' {frmFinanceCategoryRpt},
  PayoutUnit in '..\Finance\HISDepositPayOut\PayoutUnit.pas' {frmPayout},
  DepositPayOutUnit in '..\Finance\HISDepositPayOut\DepositPayOutUnit.pas' {frmDepositPayout},
  PrtFinstatusUnit in '..\Print Report\PrtFinstatusUnit.pas' {frmFinstatus},
  DepositAPUnit in '..\Finance\HISDeposit\DepositAPUnit.pas' {frmDepositDD},
  DepositListUnit in '..\Finance\HISDeposit\DepositListUnit.pas' {frmDepositList},
  SearchHNUnit in '..\Selects\SearchHNUnit.pas' {frmSearchHN},
  ShowCashPayoutUnit in '..\Finance OPD\ShowCashPayoutUnit.pas' {frmPayoutPaid},
  CommonDll in '..\KHS Common\CommonDll.pas',
  CommonDllClient in '..\KHS Common\CommonDllClient.pas',
  CommonKHS in '..\KHS Common\CommonKHS.pas',
  CommonRegUnit in '..\KHS Common\CommonRegUnit.pas',
  ConstantKHSUnit in '..\KHS Common\ConstantKHSUnit.pas',
  CommonDllStaticUnit in '..\KHS Common\CommonDllStaticUnit.pas',
  DisposeUnit in '..\Dispose\DisposeUnit.pas',
  ReturnDepositUnit in '..\Finance\HISDeposit\ReturnDepositUnit.pas' {frmReturnDeposit},
  RegRepertUnit in '..\Registeration\Forms\RegRepertUnit.pas' {frmRegRepert},
  SelectIPDDateUnit in '..\Finance IPD\SelectIPDDateUnit.pas' {frmIPDSearchDate},
  PrtCardDepositUnit in '..\Print Report\PrtCardDepositUnit.pas' {frmCardDeposit},
  MasterARConditionUnit in '..\Master Registeration\MasterARConditionUnit.pas' {MasterARConditionFra: TFrame},
  frmListDocnoUnit in '..\Reports\frmListDocnoUnit.pas' {frmListDocno},
  frmExtraAccountUnit in '..\Finance\HISExtraAccount\frmExtraAccountUnit.pas' {frmExtraAcc},
  DocumentFNEXTRAAccUnit in '..\Finance\HISExtraAccount\DocumentFNEXTRAAccUnit.pas' {DocumentFNEXTRAFrmAcc},
  SearchHNExtraAccUnit in '..\Finance\HISExtraAccount\SearchHNExtraAccUnit.pas' {frmSearchHNExtraAcc},
  SHNExtraAccUnit in '..\Finance\HISExtraAccount\SHNExtraAccUnit.pas' {frmSerachExtra},
  DocumentFAEXTRAAccOPDUnit in '..\Finance\HISExtraAccount\DocumentFAEXTRAAccOPDUnit.pas' {frmDocumentFAEXTRAAccOPD},
  CaptureUnit in '..\Captures\CaptureUnit.pas' {frmCapture},
  SearchRegDailyUnit in '..\Registeration\Frames\SearchRegDailyUnit.pas' {SearchOldFram: TFrame},
  NewHNUnit in '..\Registeration\Frames\NewHNUnit.pas' {NewHNFrame: TFrame},
  frmClaimUnit in '..\Reports\frmClaimUnit.pas' {frmCliam},
  frmWardUnit in '..\Reports\frmWardUnit.pas' {frmWard},
  SelectServerUnit in '..\Select Server\SelectServerUnit.pas' {frmSelectServer},
  frmALLFINUnit in '..\Reports\frmALLFINUnit.pas' {frmALLFIN},
  FraHNSODetailUnit in '..\Reports\FraHNSODetailUnit.pas' {fraNHSODetail},
  frmPasswordUnit in '..\Password\frmPasswordUnit.pas' {frmPassword},
  MasterSummaryHospitalUnit in 'MasterSummaryHospitalUnit.pas' {MasterSummaryHospital: TFrame},
  PrtCheckFinnanceOPDUnit in '..\Print Report\PrtCheckFinnanceOPDUnit.pas' {PrtCheckFinnanceOPD},
  fraMasterDefPayUnit in '..\Master Registeration\fraMasterDefPayUnit.pas' {MasterDefPay: TFrame},
  frmFinanceSummaryOPDByAccountingReceivableCodeUnit in '..\Finance OPD\frmFinanceSummaryOPDByAccountingReceivableCodeUnit.pas' {frmFinanceSummaryOPDByAccountingReceivableCode},
  FinanceSummaryByARcodeSelectedUnit in '..\Finance\HISFinanceSummaryByARcodeSelected\FinanceSummaryByARcodeSelectedUnit.pas' {FinanceSummaryByARcodeSelected},
  frmShowDetailUnit in '..\Finance\HISFinanceSummaryByARcodeSelected\frmShowDetailUnit.pas' {frmShowDetail},
  DocumentARSelectedUnit in '..\Finance OPD\DocumentARSelectedUnit.pas' {frmDocumentARSelected},
  frmWard1Unit in '..\Reports\frmWard1Unit.pas' {frmWard1},
  PictureUnit in 'PictureUnit.pas',
  ImageRegService in 'ImageRegService.pas',
  ImageService in 'ImageService.pas',
  frmShowImageUnit in '..\Registeration\frmShowImageUnit.pas' {frmShowImage},
  SmoothJPG in 'SmoothJPG.pas',
  MasterExpendOpReferUnit in '..\Master Registeration\MasterExpendOpReferUnit.pas' {MasterExpendOpRefer: TFrame},
  MasterExpendSSDataUnit in '..\Master Registeration\MasterExpendSSDataUnit.pas' {MasterExpendSSData: TFrame},
  frmAutoFinanceUnit in '..\Finance OPD\frmAutoFinanceUnit.pas' {frmAutoFinance},
  frmAddAutoFinanceUnit in '..\Finance OPD\frmAddAutoFinanceUnit.pas' {frmAddAutoFinance},
  AutoFinanceUnit in '..\Finance OPD\AutoFinanceUnit.pas',
  frmAutoFinanceShowUnit in '..\Finance OPD\frmAutoFinanceShowUnit.pas' {frmAutoFinanceShow},
  FrmDisplayProgressUnit in '..\Finance OPD\FrmDisplayProgressUnit.pas' {FrmDisplayProgress},
  frmSelectPicturePrintUnit in 'frmSelectPicturePrintUnit.pas' {frmSelectPicturePrint},
  HISSummaryByARcodeSelectedUnit in '..\OPD\HISSummaryByARcodeSelected\HISSummaryByARcodeSelectedUnit.pas' {frmHISSummaryByARcodeSelected},
  PrtObsoleteConditionUnit in '..\Print Report\PrtObsoleteConditionUnit.pas' {FrmPrtObsoleteCondition},
  PrtSelectANUnit in '..\Print Report\PrtSelectANUnit.pas' {frmPrtSelectAN},
  PrtSelectRegNewOldUnit in '..\Print Report\PrtSelectRegNewOldUnit.pas' {frmPrtSelectRegNewOld},
  DataModule1 in 'DataModule1.pas',
  frmPrtInsertToSpreadBookUnit in '..\Reports\frmPrtInsertToSpreadBookUnit.pas' {frmPrtInsertToSpreadBook},
  MasterPayTypeUnit in '..\Master Registeration\MasterPayTypeUnit.pas' {FraMasterPayType: TFrame},
  frmLoadPatientUnit in '..\Registeration\Forms\frmLoadPatientUnit.pas' {frmLoadPatient},
  frmGetSummaryReportUnit in '..\Registeration\Forms\frmGetSummaryReportUnit.pas' {frmGetSummaryReport},
  WPatientUnit in '..\Registeration\Forms\WPatientUnit.pas',
  MessageBoxUnit in '..\Registeration\Forms\MessageBoxUnit.pas' {frmMessageBox},
  PrefixUpdateUnit in '..\Registeration\PrefixUpdateUnit.pas',
  frmPPItemizedUnit in '..\Registeration\frmPPItemizedUnit.pas' {frmPPItemized},
  frameBreastCancerFilterUnit in '..\Registeration\Frames\frameBreastCancerFilterUnit.pas' {frameBreastCancerFilter: TFrame},
  frameCompensationDespressionUnit in '..\Registeration\Frames\frameCompensationDespressionUnit.pas' {frameCompensationDespression: TFrame},
  frameDentalUnit in '..\Registeration\Frames\frameDentalUnit.pas' {frameDental: TFrame},
  framePracticeBirthUnit in '..\Registeration\Frames\framePracticeBirthUnit.pas' {framePracticeBirth: TFrame},
  CommonKHS2 in '..\KHS Common\CommonKHS2.pas',
  frmRiskFilterUnit in 'frmRiskFilterUnit.pas' {frmRiskFilter},
  frmPracticeBirthUnit in 'frmPracticeBirthUnit.pas' {frmPracticeBirth},
  frmDentalUnit in 'frmDentalUnit.pas' {frmDental},
  frmBreastCancerFilterUnit in 'frmBreastCancerFilterUnit.pas' {frmBreastCancerFilter},
  frmCompensationDespressionUnit in 'frmCompensationDespressionUnit.pas' {frmCompensationDespression},
  frmSelectCompensationDespressionUnit in 'frmSelectCompensationDespressionUnit.pas' {frmSelectCompensationDespression},
  frmEvaluationUnit in 'frmEvaluationUnit.pas' {frmEvaluation},
  CommonKHS3Unit in 'CommonKHS3Unit.pas',
  ProgressBarUnit in '..\Registeration\ProgressBarUnit.pas' {frmProgressBar},
  frmReaderForPPItemizedUnit in 'frmReaderForPPItemizedUnit.pas' {frmReaderForPPItemized},
  frmOPDCardScanPictureUnit in '..\Scanbarcode\frmOPDCardScanPictureUnit.pas' {frmOPDCardScanPicture},
  frmIPDCardScanPictureUnit in '..\Scanbarcode\frmIPDCardScanPictureUnit.pas' {frmIPDCardScanPicture},
  ZBar in '..\Scanbarcode\ZBar.pas',
  magick_wand in '..\Scanbarcode\wand\magick_wand.pas',
  ImageMagick in '..\Scanbarcode\magick\ImageMagick.pas',
  ScanBarcode in '..\Scanbarcode\ScanBarcode.pas',
  PrtObsoleteConditionCheckRigthUnit in '..\Print Report\PrtObsoleteConditionCheckRigthUnit.pas' {FrmPrtObsoleteConditionCheckRigth},
  frmPrtFINIPDSummaryUnit in '..\Reports\frmPrtFINIPDSummaryUnit.pas' {frmPrtFINIPDSummary},
  frmProgressUnit in 'frmProgressUnit.pas' {frmProgress},
  MasterChangeItemUnit in '..\Master Registeration\MasterChangeItemUnit.pas' {MasterChangeItemFra: TFrame},
  DataTypeIdUnit in '..\Scanbarcode\DataTypeIdUnit.pas',
  PatientInformationUnit in '..\Scanbarcode\PatientInformationUnit.pas',
  frmScanInformationUnit in '..\Scanbarcode\frmScanInformationUnit.pas' {frmScanInformation},
  frmOPDPTUnit in 'frmOPDPTUnit.pas' {frmOPDPT},
  SelectIPDUnit in '..\Scanbarcode\SelectIPDUnit.pas' {frmSelectIPD},
  DllPDFViewerUnit in 'DllPDFViewerUnit.pas',
  MD_Events in '..\SmartCard\MD_Events.pas',
  MD_PCSC in '..\SmartCard\MD_PCSC.pas',
  MD_PCSCDef in '..\SmartCard\MD_PCSCDef.pas',
  MD_PCSCRaw in '..\SmartCard\MD_PCSCRaw.pas',
  MD_Tools in '..\SmartCard\MD_Tools.pas',
  PersonalUnit in '..\SmartCard\PersonalUnit.pas',
  AssignUnit in '..\Models\AssignUnit.pas',
  frmDrugExceptUnit in '..\Finance OPD\frmDrugExceptUnit.pas' {frmDrugExcept},
  frmDrugExceptMonthUnit in '..\Finance OPD\frmDrugExceptMonthUnit.pas' {frmDrugExecptMonth},
  frmRegIPDICD10Unit in '..\Registeration\Forms\frmRegIPDICD10Unit.pas' {frmRegIPDICD10},
  EmployeeDTOUnit in 'EmployeeDTOUnit.pas',
  AppWebServiceUnit in 'AppWebServiceUnit.pas',
  MasterARBCTranfromUnit in '..\Master Registeration\MasterARBCTranfromUnit.pas' {MasterARBCTranfromFra: TFrame},
  frmSaleUnit in 'frmSaleUnit.pas' {frmSale},
  frmIcd10MonthUnit in 'frmIcd10MonthUnit.pas' {frmIcd10Month},
  MasterExpendCIPNUnit in 'MasterExpendCIPNUnit.pas' {MasterExpendCIPN: TFrame},
  frmSummaryReport26Unit in '..\Reports\frmSummaryReport26Unit.pas' {frmSummaryReport26},
  frmSummaryReport36Unit in '..\Reports\frmSummaryReport36Unit.pas' {frmSummaryReport36},
  frmDoctorExceptUnit in 'frmDoctorExceptUnit.pas' {frmDoctorExcept},
  frmCheckScanUnit in 'frmCheckScanUnit.pas' {frmCheckScan},
  FrmPrintDiffOPD2DRUGUnit in '..\Registeration\Forms\FrmPrintDiffOPD2DRUGUnit.pas' {FrmPrintDiffOPD2DRUG},
  frmReprintUnit in '..\Reports\frmReprintUnit.pas' {frmReprint},
  xPictureToServerUnit in '..\..\HISDoctor Project\PictureToService Component\xPictureToServerUnit.pas',
  frmIPDandOPDUnit in '..\Reports\frmIPDandOPDUnit.pas' {FrmIPDAndOPDReport},
  FrmIcd10Top10ByYearUnit in '..\Reports\FrmIcd10Top10ByYearUnit.pas' {FrmIcd10Top10ByYear},
  FrmSummaryReport30Unit in 'FrmSummaryReport30Unit.pas' {FrmSummaryReport30},
  ItemListCheckUnit in '..\Finance OPD\ItemListCheckUnit.pas' {FrmFinanceItemListCheck},
  FinanceModelUnit in '..\Finance OPD\Models\FinanceModelUnit.pas',
  frmFinanceReport33 in 'frmFinanceReport33.pas' {FrmFinanceReport331},
  frmAuthenticateUnit in '..\Registeration\frmAuthenticateUnit.pas' {AuthenticateFrm},
  UCWSTokenP11 in '..\Registeration\UCWSTokenP11.pas',
  CheckSSOUnit in '..\Registeration\CheckSSOUnit.pas' {FrmCheckSSO},
  FrmCommentUnit in '..\Registeration\FrmCommentUnit.pas' {FrmComment},
  frmRegAsgnRigthUnit in '..\Registeration\Forms\frmRegAsgnRigthUnit.pas' {frmRegAsgnRigt},
  frmRegListRigthUnit in '..\Registeration\Forms\frmRegListRigthUnit.pas' {frmRegListRigth},
  SelectOPDUnit in '..\Scanbarcode\SelectOPDUnit.pas' {frmSelectOPD},
  frmFinanceReport34 in 'frmFinanceReport34.pas' {FrmFinanceReport341},
  FrmFinanceReport35 in 'FrmFinanceReport35.pas' {FrmFinanceReport351},
  PrintQRCodeIPDUnit in 'PrintQRCodeIPDUnit.pas' {FPrintQRCodeIPD},
  ORChangeSequenceUnit in '..\Finance IPD\ORChangeSequenceUnit.pas' {ORChangeSequenceFrm},
  frmLogMessageUnit in '..\Registeration\Forms\frmLogMessageUnit.pas' {frmLogMessage},
  frmApptReptDrugUnit in '..\Registeration\Forms\frmApptReptDrugUnit.pas' {frmApptReptDrug},
  ChangTypeTranfer in 'ChangTypeTranfer.pas' {FrmChangTypeTranfer},
  UTTesseract in '..\Registeration\UTTesseract.pas',
  ARInsureMaster in '..\Registeration\ARInsureMaster.pas' {FrmARInsureMaster},
  frmARBelowHNUnit in '..\Registeration\Forms\frmARBelowHNUnit.pas' {frmARBelowHN},
  frmARPictureUnit in '..\AR\frmARPictureUnit.pas' {frmARPicture},
  PrtFinNotClose in '..\Print Report\PrtFinNotClose.pas' {FrmFinNotClose},
  PrtReport40 in '..\Print Report\PrtReport40.pas' {FrmPrtReport40},
  PrtReport39 in '..\Print Report\PrtReport39.pas' {FrmPrtReport39},
  PrtFinipdCheckSTS in '..\Print Report\PrtFinipdCheckSTS.pas' {FrmPrtFinipdCheckSTS},
  PrtReport41 in '..\Print Report\PrtReport41.pas' {FrmPrtReport41},
  FinanceCancelUnit in '..\Finance\FinanceCancelUnit.pas' {FrmFinanceCancel},
  FinanceModel in '..\Finance\FinanceModel.pas',
  frmReceptDatetimeUnit in '..\Finance IPD\frmReceptDatetimeUnit.pas' {FrmReceptDateTime},
  FrmReceptUnit in '..\Finance OPD\FrmReceptUnit.pas' {FrmReceptOut},
  AuthUnit in '..\Finance OPD\Models\AuthUnit.pas',
  frmDocumentCancelUnit in '..\Finance OPD\frmDocumentCancelUnit.pas' {FrmDocumentCancel},
  FrmDocumentReportUnit in '..\Finance OPD\FrmDocumentReportUnit.pas' {FrmDocumentReport},
  FrmDocumentPayUnit in '..\Finance IPD\FrmDocumentPayUnit.pas' {FrmDocumentPay},
  frameAuthenUnit in '..\Registeration\Frames\frameAuthenUnit.pas' {FrameAuthor: TFrame},
  frmTimeFinanceUnit in '..\Reports\frmTimeFinanceUnit.pas' {FrmTimeFinance},
  AgeCalculation in 'AgeCalculation.pas',
  UpdateFinanceXlsxUnit in '..\Finance OPD\UpdateFinanceXlsxUnit.pas' {UpdateFinanceXlsxFrm};

//SimpleHttpApiClient in 'SimpleHttpApiClient.pas';

var
  //cmp_str: string;
  Exit_Program: boolean;
  F_Main, F_PARAMS, StrLogin: string;
  ImageFile: string;
  PP: OleVariant;
  LParams: TParams;
  LParam: TParam;
  LStr: TStringList;
  iCount: integer;
  iString: String;
  XParams: OleVariant;
  ServerItem: TServerItem;
  ServerList: TStringList;
  ServerPort: TStringList;
  iix, ix: integer;
  MainServer, MainPort, TempServer, TempPort: string;
  iExit: TModalResult;

label
  loop;

{$R *.res}

begin
  Application.Initialize;
//  Application.MainFormOnTaskbar := True;
  SpFrm := TSpFrm.Create(nil);
  SpFrm.Show;
  SpFrm.Update;
  Exit_Program := false;
  Path := ExtractFilePath(ParamStr(0));
  XMLPath := path+'Databases\';
  Config := Path+ConfigFile;
  if not FileExists(Config) then
    exit;
  Application.CreateForm(Tdm_master, dm_master);
  //Application.CreateForm(TUpdateFinanceXlsxFrm, UpdateFinanceXlsxFrm);
  //Application.CreateForm(TTFrmTimeFinance, TFrmTimeFinance);
  //Application.CreateForm(TFrmDocumentPay, FrmDocumentPay);
  //Application.CreateForm(TFrmDocumentReport, FrmDocumentReport);
  //Application.CreateForm(TFrmDocumentCancel, FrmDocumentCancel);
  //Application.CreateForm(TFrmReceptOut, FrmReceptOut);
  //Application.CreateForm(TFrmReceptDateTime, FrmReceptDateTime);
  //Application.CreateForm(TFrmFinanceCancel, FrmFinanceCancel);
  //  Application.CreateForm(TFChangTypeTranfer, FChangTypeTranfer);
  //  Application.CreateForm(TfrmApptReptDrug, frmApptReptDrug);
  //  Application.CreateForm(TfrmLogMessage, frmLogMessage);
  //  Application.CreateForm(TORChangeSequenceFrm, ORChangeSequenceFrm);
  //  Application.CreateForm(TFPrintQRCodeIPD, FPrintQRCodeIPD);
  //  Application.CreateForm(TFrmFinanceReport341, FrmFinanceReport341);
//  Application.CreateForm(TFrmFinanceReport351, FrmFinanceReport351);
  //  Application.CreateForm(TfrmRegListRigth, frmRegListRigth);
  //  Application.CreateForm(TfrmRegAsgnRigth, frmRegAsgnRigth);
  //  Application.CreateForm(TFrmComment, FrmComment);
  //  Application.CreateForm(TFrmCheckSSO, FrmCheckSSO);
  //Application.CreateForm(TTFrmFinanceReport33, TFrmFinanceReport33);
  //Application.CreateForm(TFrmFinanceItemListCheck, FrmFinanceItemListCheck);
  with dm_master do
  begin
    try
      F := TIniFile.Create(Config);
      F_Main := F.ReadString('SERVER', 'MAIN_HISALL', '');
      socket_conn.ServerName := F.ReadString(F_Main, 'ServerName', 'AppRegServ.Data');
      DataBase.Driver := F.ReadString(F_Main, 'Driver', '');
      DefaultHN.Default_user := F.ReadInteger(F_Main, 'DEFUALT_USER', 0);
      DefaultHN.xusername := F.ReadString(F_Main, 'USER', '');
      DefaultHN.xpassword := F.ReadString(F_Main, 'PASSWORD', '');
      DefaultSkin.Skin := F.ReadString('SKIN', 'SKIN', 'DarkSide');
      LoadBanlance := F.ReadString('SERVER', 'ENABLE_LOADBALANCE', 'FALSE');

      DefaultDepartment.URI := F.ReadString('DefaultDepartment', 'URI', '');
      DefaultDepartment.REG := F.ReadString('DefaultDepartment', 'REG', '');
      DefaultDepartment.FINOPD := F.ReadString('DefaultDepartment', 'FINOPD', '');
      DefaultDepartment.FINIPD := F.ReadString('DefaultDepartment', 'FINIPD', '');

      //update app auto
      HISAll_autoupdate := F.ReadString('AppAutoUpdate', 'HISAll_NEW', '');

      if UpperCase(LoadBanlance)='TRUE' then
      begin
        socket_conn.ObjectBroker := sob_balance;
        sob_balance.LoadBalanced := true;
        sob_balance.Servers.Clear;
        try
          ServerList := TStringList.Create;
          ServerPort := TStringList.Create;
          F.ReadSection('LOADBALANCE_SERVER', ServerList);
          F.ReadSection('LOADBALANCE_PORT', ServerPort);
          for iix := 0 to ServerList.Count-1 do
          begin
            if F.ReadString('LOADBALANCE_SERVER', ServerList[iix], '')<>'' then
            begin
              ServerItem := TServerItem(sob_balance.Servers.Add);
              ServerItem.ComputerName := F.ReadString('LOADBALANCE_SERVER', ServerList[iix], '');
              ServerItem.Port := F.ReadInteger('LOADBALANCE_PORT', ServerPort[iix], 5555);
            end;
          end;
        finally
          ServerList.Free;
          ServerPort.Free;
        end;
      end
      else
      begin
        socket_conn.Host := F.ReadString(F_Main, 'SERVER', '');
        socket_conn.Port := F.ReadInteger(F_Main, 'Port', 5555);
        MainServer := F.ReadString(F_Main, 'SERVER', '')+':'+F.ReadString(F_Main, 'Port', '5555');
      end;

      try
        socket_conn.Open;
      except
        MessageDlg('ไม่สามารถติดตอกับฐานข้อมูลได้ กรุณาติดต่อผู้ดูแลระบบ', mtError, [mbOK], 0);
        //dm_master.Free;
        //F.Free;
        Exit_Program := true;
      end;
      if Exit_Program then
      begin
loop:
        Exit_Program := false;
        if frmSelectServer=nil then
        begin
          frmSelectServer := TfrmSelectServer.Create(Application);
          for ix := 1 to 4 do
          begin
            TempServer := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER'+inttostr(ix), '');
            TempPort := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT'+inttostr(ix), '');
            if trim(TempServer)<>'' then
            begin
              TcxRadioButton(frmSelectServer.FindChildControl('rbServer'+inttostr(ix))).Caption := TempServer+':'+TempPort;
              TcxRadioButton(frmSelectServer.FindChildControl('rbServer'+inttostr(ix))).Enabled := true;
              if MainServer=(TempServer+':'+TempPort) then
              begin
                TcxRadioButton(frmSelectServer.FindChildControl('rbServer'+inttostr(ix))).Checked := true;
              end;
            end
            else
            begin
              TcxRadioButton(frmSelectServer.FindChildControl('rbServer'+inttostr(ix))).Enabled := false;
            end;
          end;
        end;
        try
          iExit := frmSelectServer.ShowModal;
          if iExit=id_ok then
          begin
            try
              ServerList := TStringList.Create;
              ServerList.Delimiter := ':';
              if frmSelectServer.rbServer1.Checked then
              begin
                ServerList.DelimitedText := frmSelectServer.rbServer1.Caption;
              end;
              if frmSelectServer.rbServer1.Checked then
              begin
                ServerList.DelimitedText := frmSelectServer.rbServer1.Caption;
              end;
              if frmSelectServer.rbServer2.Checked then
              begin
                ServerList.DelimitedText := frmSelectServer.rbServer2.Caption;
              end;
              if frmSelectServer.rbServer3.Checked then
              begin
                ServerList.DelimitedText := frmSelectServer.rbServer3.Caption;
              end;
              if frmSelectServer.rbServer4.Checked then
              begin
                ServerList.DelimitedText := frmSelectServer.rbServer4.Caption;
              end;
              socket_conn.Host := ServerList[0];
              socket_conn.Port := strtoint(ServerList[1]);
            finally
              ServerList.Free;
            end;
            socket_conn.Open;
          end
          else
          begin
            dm_master.Free;
            F.Free;
            frmSelectServer.Free;
            exit;
          end;
        except
          MessageDlg('ไม่สามารถติดตอกับฐานข้อมูลได้ กรุณาติดต่อผู้ดูแลระบบ', mtError, [mbOK], 0);
          Exit_Program := true;
        end;
        if Exit_Program then
        begin
          goto loop;
        end;
        frmSelectServer.Free;
      end;
      DefaultHN.Hospital := F.ReadString(F_Main, 'DefHospital', '');

      SpFrm.Free;
      pp := LoginUser(F.ReadString(F_Main, 'lable_depart', ''),
         F.ReadString(F_Main, 'lable_hospital', ''),
         F.ReadString(F_Main, 'lable_user', ''),
         F.ReadString(F_Main, 'lable_password', ''),
         Path+'Images\'+F.ReadString(F_Main, 'image', ''),
         DefaultHN.xusername,
         DefaultHN.xpassword,
         DefaultHN.Default_user);

      {PP := LoginUser(F.ReadString(F_Main, 'lable_depart', ''),
         F.ReadString(F_Main, 'lable_hospital', ''),
         F.ReadString(F_Main, 'lable_user', ''),
         F.ReadString(F_Main, 'lable_password', ''),
         Path+'Images\'+F.ReadString(F_Main, 'image', ''),
         DefaultHN.xusername,
         DefaultHN.xpassword,
         DefaultHN.Default_user);}
      //ShowMessage('CHANA1');
      if VarIsEmpty(PP) then
      begin
        Exit_Program := true;
        Exit;
      end;
      User.pb_cmp_cd := VarToStr(PP[0]);
      User.pb_cmp_des := VarToStr(PP[1]);
      User.pb_cmp_des_e := VarToStr(PP[2]);

      User.pb_user_cd := VarToStr(PP[3]);
      User.pb_user_pwd := VarToStr(PP[4]);
      User.pb_user_des := VarToStr(PP[5]);
      User.pb_user_des_e := VarToStr(PP[6]);

      User.pb_emp_cd := VarToStr(PP[7]);
      User.pb_emp_cmp_cd := VarToStr(PP[8]);

      User.dft_cmp_cd := VarToStr(PP[9]);
      User.dft_dep_cd := VarToStr(PP[10]);
      User.pb_dep_cd := User.dft_dep_cd;
      User.pb_dep_des := VarToStr(PP[11]);

      User.user_type := VarToStr(PP[12]);

      user.scm_acc[0] := PP[13];
      user.scm_acc[1] := PP[14];
      user.scm_acc[2] := PP[15];
      user.scm_acc[3] := PP[16];

      TimeInterval := F.ReadInteger(F_Main, 'TimerInterval', 10000);
      F_REPORT_PATH := F.ReadString(F_Main, 'REPORTS_PATH', 'REPORTS\');
      Serverreg := F.ReadString(F_Main, 'ServerReqCard', '127.0.0.1');
      DefaultHN.PFX := F.ReadString('DEFAULT_HN', 'PFX', 'MR.');
      DefaultHN.NAME := F.ReadString('DEFAULT_HN', 'NAME', 'ไม่ทราบชื่อ');
      DefaultHN.SNAME := F.ReadString('DEFAULT_HN', 'SNAME', 'ไม่ทราบนามสกุล');
      DefaultHN.RELI := F.ReadString('DEFAULT_HN', 'RELI', 'พธ');
      DefaultHN.NATION := F.ReadString('DEFAULT_HN', 'NATION', 'ท01');
      DefaultHN.RACE := F.ReadString('DEFAULT_HN', 'RACE', 'ท01');
      DefaultHN.OCCP := F.ReadString('DEFAULT_HN', 'OCCP', 'มข');
      DefaultHN.Address := F.ReadString('DEFAULT_HN', 'Address', '1');
      DefaultHN.rigth := F.ReadString('DEFAULT_HN', 'rigth', '1');
      DefaultHN.street := F.ReadString('DEFAULT_HN', 'street', 'พระราม4');
      DefaultHN.ctry := F.ReadString('DEFAULT_HN', 'ctry', 'ท01');
      DefaultHN.prov := F.ReadString('DEFAULT_HN', 'prov', 'กท');
      DefaultHN.ampr := F.ReadString('DEFAULT_HN', 'ampr', 'คก');
      DefaultHN.dist := F.ReadString('DEFAULT_HN', 'dist', 'คก');
      DefaultHN.doctor := F.ReadString('DEFAULT_HN', 'doctor', 'NODOC');
      DefaultHN.post := F.ReadString('DEFAULT_HN', 'post', '10110');
      DefaultHN.Alert := F.ReadString('DEFAULT_HN', 'alert', 'http://172.16.16.150/NotificationApi/api/WardToPhar');
      //DefaultHN.cancel_type := F.ReadString('DEFAULT_HN', 'cancel_type', 'F');
      DefaultHN.AR_CD := F.ReadString('DEFAULT_HN', 'AR_CD', '');
      DefaultHN.FN_PAY_CD := F.ReadString('DEFAULT_HN', 'FN_PAY_CD', '2');
      DefaultHN.DefaultFinance := F.ReadString('DEFAULT_HN', 'DefaultFinance', 'Y');
      DefaultHN.Subdepartment_RequestCard := F.ReadString('DEFAULT_HN', 'Supdepartment_RequestCard', 'REG1');
      DefaultHN.Department_RequestCard := F.ReadString('DEFAULT_HN', 'Department_RequestCard', '352');
      DefaultHN.ppitemized_printcount := F.ReadInteger('DEFAULT_HN', 'ppitemized_printcount', 2);
      DefaultHN.Sale := F.ReadString('DEFAULT_HN', 'Sale', 'N');
      DefaultHN.PrintDepartment := F.ReadString('DEFAULT_HN', 'PrintDepartment', '');
      DefaultHN.GeneratorPreview := F.ReadBool('DEFAULT_HN', 'GeneratorPreview', true);
      DefaultHN.AccountUser := F.ReadBool('DEFAULT_HN', 'ACCOUNT_USER', false);
      //DefaultHN.CARD_DEP_CD := F.ReadString('DEFAULT_HN', 'CARD_DEP_CD', '4801');

      DefaultGEN.GEN_HN_CALL := F.ReadString('DEFAULT_GEN', 'GEN_HN_CALL', 'HN');
      DefaultGEN.GEN_HN_LOCAL_CALL := F.ReadString('DEFAULT_GEN', 'GEN_HN_LOCAL_CALL', 'HN_KHS');
      DefaultGEN.GEN_DOC_FN_RECEIVE_CALL := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_RECEIVE_CALL', 'FN_RECEIVE');
      DefaultGEN.GEN_DOC_FN_INVT_CALL := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_INVT_CALL', 'FN_INVT');
      DefaultGEN.GEN_DOC_FN_EXPENSES_CALL := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_EXPENSES_CALL', 'FN_EXPENSES');
      DefaultGEN.GEN_DOC_FN_EXTRA_CALL := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_EXTRA_CALL', 'FN_EXTRA');
      DefaultGEN.GEN_DOC_FN_RETURN_CALL := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_RETURN_CALL', 'FN_RETURN');
      DefaultGEN.GEN_DOC_FN_PAYOUT_CALL := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_PAYOUT_CALL', 'FN_PAYOUT');
      DefaultPRT.BUSINESSUNIT := F.ReadString('DEFAULT_VAR', 'BUSINESSUNIT', '');
      DefaultPRT.PRINT_COUPON := F.ReadString('DEFAULT_VAR', 'PRINT_COUPON', '');
      DefaultPRT.CHK_SSO_DATA_LIST := F.ReadString('DEFAULT_VAR', 'CHECK_SSO_DATA_LIST', '');

      kntout.KTB := F.ReadString('KNT_OUT', 'KTB', '0');

      DefaultPRT.PRT_REG_CARD := F.ReadString('DEFAULT_PRT', 'PRT_REG_CARD', '');
      DefaultPRT.PRT_REG := F.ReadString('DEFAULT_PRT', 'PRT_REG', '');
      DefaultPRT.PRT_OPD_FN_RECEIVE := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_RECEIVE', '');
      DefaultPRT.PRT_OPD_FN_EXPENSES := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_EXPENSES', '');
      DefaultPRT.PRT_OPD_FN_EXTRA := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_EXTRA', '');
      DefaultPRT.PRT_OPD_FN_INVT := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_INVT', '');
      DefaultPRT.PRT_IPD_FN_RECEIVE := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_RECEIVE', '');
      DefaultPRT.PRT_IPD_FN_EXPENSES := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_EXPENSES', '');
      DefaultPRT.PRT_IPD_FN_EXTRA := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_EXTRA', '');
      DefaultPRT.PRT_IPD_FN_INVT := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_INVT', '');
      DefaultPRT.PRT_SHOP := F.ReadString('DEFAULT_PRT', 'PRT_SHOP', '');
      DefaultPRT.PRT_OPD_ASSIGN := F.ReadString('DEFAULT_PRT', 'PRT_OPD_ASSIGN', 'T')='T';
      DefaultPRT.PRT_OPD_EVALUATION := F.ReadString('DEFAULT_PRT', 'PRT_OPD_EVALUATION', 'T')='T';
      DefaultPRT.PRT_OPD_EVALUATION1 := F.ReadString('DEFAULT_PRT', 'PRT_OPD_EVALUATION1', 'T')='T';
      DefaultPRT.PRT_OPD_CONSENT := F.ReadString('DEFAULT_PRT', 'PRT_OPD_CONSENT', 'T')='T';
      DefaultPRT.PRT_OPD_EDUCATE := F.ReadString('DEFAULT_PRT', 'PRT_OPD_EDUCATE', 'T')='T';
      DefaultPRT.PRT_OPD_KIDNEY := F.ReadString('DEFAULT_PRT', 'PRT_OPD_KIDNEY', 'T')='T';
      DefaultPRT.PRT_KIDNEY_DEPART := F.ReadString('DEFAULT_PRT', 'PRT_KIDNEY_DEPART', '346');  // ไตเทียม
      DefaultPRT.PRT_PHYSICAL_DEPART := F.ReadString('DEFAULT_PRT', 'PRT_PHYSICAL_DEPART', '316');
      DefaultPRT.PRT_DENTAL_DEPART := F.ReadString('DEFAULT_PRT', 'PRT_DELTAL_DEPART', '317');
      DefaultPRT.PRT_OPD_DEPART := F.ReadString('DEFAULT_PRT', 'PRT_OPD_DEPART', '332');
      DefaultPRT.PRT_PCU_DEPART := F.ReadString('DEFAULT_PRT', 'PRT_PCU_DEPART', '850');
      DefaultPRT.PRT_ER_DEPART := F.ReadString('DEFAULT_PRT', 'PRT_ER_DEPART', '333');
      DefaultPRT.PRT_CASH_DEPART := F.ReadString('DEFAULT_PRT', 'PRT_CASH_DEPART', '330');

      INCLUDE_VAT := F.ReadFloat('VAT', 'VAT', 0.07);

      DefaultGEN.GEN_HN := F.ReadString('DEFAULT_GEN', 'GEN_HN', 'YYYYNNNNNN');
      DefaultGEN.GEN_HN_LOCAL := F.ReadString('DEFAULT_GEN', 'GEN_HN_LOCAL', 'YYYYNNNNNN');
      DefaultGEN.GEN_DOC_FN_RECEIVE := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_RECEIVE', 'YYYYNNNNNN');
      DefaultGEN.GEN_DOC_FN_INVT := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_INVT', 'YYYYNNNNNN');
      DefaultGEN.GEN_DOC_FN_EXPENSES := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_EXPENSES', 'YYYYNNNNNN');
      DefaultGEN.GEN_DOC_FN_EXTRA := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_EXTRA', 'YYYYNNNNNN');
      DefaultGEN.GEN_DOC_FN_RETURN := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_RETURN', 'YYYYNNNNNN');
      DefaultGEN.GEN_DOC_FN_PAYOUT := F.ReadString('DEFAULT_GEN', 'GEN_DOC_FN_PAYOUT', 'YYYYNNNNNN');

      REG_DEP := F.ReadString('DEFAULT_TRN', 'REP_DEP', '02');
      DEFAULT_DEP := F.ReadString('DEFAULT_TRN', 'DEFAULT_DEP', '03');
      DEFAULT_DOC := F.ReadString('DEFAULT_TRN', 'DEFAULT_DOC', 'NODOC');

      defaultCapture.path := F.ReadString('CAPTUREHN', 'PATH', '');

      ImageRegURL.defWSDL := F.ReadString('ImageRegURL', 'defWSDL', '');
      ImageRegURL.defURL := F.ReadString('ImageRegURL', 'defURL', '');
      ImageRegURL.defSvc := F.ReadString('ImageRegURL', 'defSvc', '');
      ImageRegURL.defPrt := F.ReadString('ImageRegURL', 'defPrt', '');
      ImageRegURL.Enable := F.ReadBool('ImageRegURL', 'Enable', false);

      ImageOPDURL.Enable := F.ReadBool('ImageOPDURL', 'Enable', false);
      ImageOPDURL.ImageURL := F.ReadString('ImageOPDURL', 'ImageURL', '');
      ImageOPDURL.ImageURI := F.ReadString('ImageOPDURL', 'ImageURI', '');
      ImageOPDURL.ImageURIOLD := F.ReadString('ImageOPDURLOLD', 'ImageURIOLD', 'http://172.16.18.106/DocumentService-old/api/Document/');
      ImageOPDURL.UrlReport := F.ReadString('ImageOPDURL', 'UrlReport', 'https://report.kluaynamthai.co.th/ReportViewer?');

      FinanceXPDURL.URL := F.ReadString('FinanceXPDURL', 'URI', 'http://172.16.16.82:6015/api/');

      DefaultVAR.Q_PHARACTIVE := F.ReadString('Default_VAR', 'Q_PHARACTIVE', '')='Y';
      DefaultVAR.Q_PHARDEPART := F.ReadString('Default_VAR', 'Q_PHARDEPART', '');
      DefaultVAR.Q_PHARCOUNTER := F.ReadString('Default_VAR', 'Q_PHARCOUNTER', '');

      DefaultVAR.CLINIC_PRANA := F.ReadString('Default_VAR', 'CLINIC_PRANA', '');

      DefaultVAR.FOR_NURSE_STATION := F.ReadString('Default_VAR', 'FOR_NURSE_STATION', '');
      DefaultVAR.PRINT_OPD_CARD_X := F.ReadString('Default_VAR', 'PRINT_OPD_CARD_X', '');

      DefaultVAR.FOR_CLINIC := F.ReadString('Default_VAR', 'FOR_CLINIC', '');
      DefaultVAR.KNT3_DISABLERIGTH := F.ReadString('Default_VAR', 'KNT3_DISABLERIGTH', '');


      DefaultVAR.SENT_TO_DEP := F.ReadString('Default_VAR', 'SENT_TO_DEP', '');

      DefaultVAR.PRINT_TO_FASTTRACK_DEP := F.ReadString('Default_VAR', 'PRINT_TO_FASTTRACK_DEP', '');

      //check sso items
      DefaultVAR.CHK_SSO_ITEMS := F.ReadString('Default_VAR', 'CHK_SSO_ITEMS', '');
      DefaultVAR.CHK_SSO_ITEMS_URL := F.ReadString('Default_VAR', 'CHK_SSO_ITEMS_URL', '');

      //SENT_002_API_URL
      DefaultVAR.SENT_HISTOBC_API_URL := F.ReadString('Default_VAR', 'SENT_HISTOBC_API_URL', '');
      DefaultVAR.SENT_HISTOBC_CANCEL_API_URL := F.ReadString('Default_VAR', 'SENT_HISTOBC_CANCEL_API_URL', '');


      {DefaultNurse.Nurse_accept_c := F.ReadString('DEFAULT_NURSE', 'Nurse_accept_c', '');
      DefaultNurse.Nurse_accept_r := F.ReadString('DEFAULT_NURSE', 'Nurse_accept_r', '');
      DefaultNurse.Nurse_accept_s := F.ReadString('DEFAULT_NURSE', 'Nurse_accept_s', '');
      DefaultNurse.Nurse_accept_u := F.ReadString('DEFAULT_NURSE', 'Nurse_accept_u', '');

      DefaultNurse.Nurse_cd_c := F.ReadString('DEFAULT_NURSE', 'Nurse_cd_c', '');
      DefaultNurse.Nurse_cd_r := F.ReadString('DEFAULT_NURSE', 'Nurse_cd_r', '');
      DefaultNurse.Nurse_cd_s := F.ReadString('DEFAULT_NURSE', 'Nurse_cd_s', '');
      DefaultNurse.Nurse_cd_u := F.ReadString('DEFAULT_NURSE', 'Nurse_cd_u', '');

      DefaultNurse.Nurse_Price_c := F.ReadFloat('DEFAULT_NURSE', 'Nurse_Price_c', 0);
      DefaultNurse.Nurse_Price_r := F.ReadFloat('DEFAULT_NURSE', 'Nurse_Price_r', 0);
      DefaultNurse.Nurse_Price_s := F.ReadFloat('DEFAULT_NURSE', 'Nurse_Price_s', 0);
      DefaultNurse.Nurse_Price_u := F.ReadFloat('DEFAULT_NURSE', 'Nurse_Price_u', 0);}

      DefaultJCI.DefaultJCI := F.ReadBool('DefaultJCI', 'DefaultJCI', false);

      DefaultNurse.Hospital_cd := F.ReadString('DEFAULT_NURSE', 'Hospital_cd', '0');
      DefaultNurse.Hospital_price := F.ReadFloat('DEFAULT_NURSE', 'Hospital_Price', 0);
    finally
      if Exit_Program then
      begin
        dm_master.Free;
      end;
      F.Free;
    end;
  end;
  if not Exit_Program then
  begin
    Application.Title := 'Hospital Imformation System';
    with dm_master do
    begin
      try
        GetDatabase;
      except
        socket_conn.Close;
        Application.Terminate;
        exit;
      end;
    end;
    Application.ProcessMessages;
    Application.CreateForm(TMainFrm, MainFrm);
    FrmCheckSSO := TFrmCheckSSO.Create(application);
    FrmCheckSSO.Show;
    FrmCheckSSO.Hide;
    //FrmCheckSSO := Application.CreateForm(TFrmCheckSSO, FrmCheckSSO);
    Application.ProcessMessages;
    Application.Run;
  end;

end.
