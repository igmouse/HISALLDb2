unit AuthUnit;

interface
type
  TDataA = record
    AccessToken: string;
  end;
  TDataAs = array of TDataA;
  TAuthA = record
    ResultCode: string;
    ResultReason: string;
    ResultNow: string;
    ResultData: TDataAs;
  end;

implementation

end.
