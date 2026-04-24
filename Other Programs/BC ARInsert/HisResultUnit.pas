unit HisResultUnit;

interface

type
THisResult = class
  private
    FPB_CMP_CD: string;
    Ffn_doc_type: string;
    FIO_STS: string;
    Fcb_sts: string;
    FFN_PAID: Double;
    Ffn_doc_no: string;
    Fbc_cd: string;
    Fbc_cd1: string;
    procedure Setbc_cd(const Value: string);
    procedure Setcb_sts(const Value: string);
    procedure Setfn_doc_no(const Value: string);
    procedure Setfn_doc_type(const Value: string);
    procedure SetFN_PAID(const Value: Double);
    procedure SetIO_STS(const Value: string);
    procedure SetPB_CMP_CD(const Value: string);
    procedure Setbc_cd1(const Value: string);
  public
    property PB_CMP_CD: string read FPB_CMP_CD write SetPB_CMP_CD;
    property fn_doc_no: string read Ffn_doc_no write Setfn_doc_no;
    property fn_doc_type: string read Ffn_doc_type write Setfn_doc_type;
    property IO_STS: string read FIO_STS write SetIO_STS;
    property bc_cd: string read Fbc_cd write Setbc_cd;
    property cb_sts: string read Fcb_sts write Setcb_sts;
    property FN_PAID: Double read FFN_PAID write SetFN_PAID;
    property bc_cd1: string read Fbc_cd1 write Setbc_cd1;
end;

implementation

{ THisResult }

procedure THisResult.Setbc_cd(const Value: string);
begin
  Fbc_cd := Value;
end;

procedure THisResult.Setbc_cd1(const Value: string);
begin
  Fbc_cd1 := Value;
end;

procedure THisResult.Setcb_sts(const Value: string);
begin
  Fcb_sts := Value;
end;

procedure THisResult.Setfn_doc_no(const Value: string);
begin
  Ffn_doc_no := Value;
end;

procedure THisResult.Setfn_doc_type(const Value: string);
begin
  Ffn_doc_type := Value;
end;

procedure THisResult.SetFN_PAID(const Value: Double);
begin
  FFN_PAID := Value;
end;

procedure THisResult.SetIO_STS(const Value: string);
begin
  FIO_STS := Value;
end;

procedure THisResult.SetPB_CMP_CD(const Value: string);
begin
  FPB_CMP_CD := Value;
end;

end.
