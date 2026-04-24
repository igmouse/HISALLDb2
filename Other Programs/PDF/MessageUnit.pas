unit MessageUnit;

interface
uses Messages;

const
  WM_ACTIVE_WINDOW = WM_USER+500;
  WM_HN_INFORMATION = WM_USER+501;

type
  TWMHNInformation = packed record
    Msg: Cardinal;
    P1 : integer;
    P2 : integer;
    P3 : integer;
  end;

  TWMActiveWindow = packed record
    Msg: Cardinal;
    P1 : integer;
    P2 : integer;
    P3 : integer;
  end;

implementation

end.
