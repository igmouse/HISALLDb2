unit AgeCalculation;

interface

uses
  SysUtils, DateUtils;

type
  TAgeInfo = record
    Years: Integer;
    Months: Integer;
    Days: Integer;
    TotalDays: Integer;
    TotalMonths: Integer;
  end;

// ฟังก์ชันหาอายุแบบต่างๆ
function CalculateAge(const BirthDate: TDateTime): Integer; overload;
function CalculateAge(const BirthDate, CurrentDate: TDateTime): Integer; overload;
function CalculateAgeInDays(const BirthDate: TDateTime): Integer; overload;
function CalculateAgeInDays(const BirthDate, CurrentDate: TDateTime): Integer; overload;
function CalculateAgeInMonths(const BirthDate: TDateTime): Integer; overload;
function CalculateAgeInMonths(const BirthDate, CurrentDate: TDateTime): Integer; overload;
function CalculateDetailedAge(const BirthDate: TDateTime): TAgeInfo; overload;
function CalculateDetailedAge(const BirthDate, CurrentDate: TDateTime): TAgeInfo; overload;
function GetAgeString(const BirthDate: TDateTime): string; overload;
function GetAgeString(const BirthDate, CurrentDate: TDateTime): string; overload;
function IsLeapYear(const Year: Integer): Boolean;
function DaysInMonth(const Month, Year: Integer): Integer;

implementation

// คำนวณอายุเป็นปี (ใช้วันที่ปัจจุบัน)
function CalculateAge(const BirthDate: TDateTime): Integer;
begin
  Result := CalculateAge(BirthDate, Now);
end;

// คำนวณอายุเป็นปี (กำหนดวันที่เปรียบเทียบ)
function CalculateAge(const BirthDate, CurrentDate: TDateTime): Integer;
var
  BirthYear, BirthMonth, BirthDay: Word;
  CurrentYear, CurrentMonth, CurrentDay: Word;
begin
  DecodeDate(BirthDate, BirthYear, BirthMonth, BirthDay);
  DecodeDate(CurrentDate, CurrentYear, CurrentMonth, CurrentDay);

  Result := CurrentYear - BirthYear;

  // ตรวจสอบว่าวันเกิดผ่านไปแล้วหรือยัง
  if (CurrentMonth < BirthMonth) or
     ((CurrentMonth = BirthMonth) and (CurrentDay < BirthDay)) then
    Dec(Result);
end;

// คำนวณอายุเป็นวัน (ใช้วันที่ปัจจุบัน)
function CalculateAgeInDays(const BirthDate: TDateTime): Integer;
begin
  Result := CalculateAgeInDays(BirthDate, Now);
end;

// คำนวณอายุเป็นวัน (กำหนดวันที่เปรียบเทียบ)
function CalculateAgeInDays(const BirthDate, CurrentDate: TDateTime): Integer;
begin
  Result := Trunc(CurrentDate) - Trunc(BirthDate);
end;

// คำนวณอายุเป็นเดือน (ใช้วันที่ปัจจุบัน)
function CalculateAgeInMonths(const BirthDate: TDateTime): Integer;
begin
  Result := CalculateAgeInMonths(BirthDate, Now);
end;

// คำนวณอายุเป็นเดือน (กำหนดวันที่เปรียบเทียบ)
function CalculateAgeInMonths(const BirthDate, CurrentDate: TDateTime): Integer;
var
  BirthYear, BirthMonth, BirthDay: Word;
  CurrentYear, CurrentMonth, CurrentDay: Word;
begin
  DecodeDate(BirthDate, BirthYear, BirthMonth, BirthDay);
  DecodeDate(CurrentDate, CurrentYear, CurrentMonth, CurrentDay);

  Result := ((CurrentYear - BirthYear) * 12) + (CurrentMonth - BirthMonth);

  // ถ้าวันยังไม่ถึงให้ลบ 1 เดือน
  if CurrentDay < BirthDay then
    Dec(Result);
end;

// คำนวณอายุแบบละเอียด (ปี เดือน วัน)
function CalculateDetailedAge(const BirthDate: TDateTime): TAgeInfo;
begin
  Result := CalculateDetailedAge(BirthDate, Now);
end;

// คำนวณอายุแบบละเอียด (ปี เดือน วัน) - กำหนดวันที่เปรียบเทียบ
function CalculateDetailedAge(const BirthDate, CurrentDate: TDateTime): TAgeInfo;
var
  BirthYear, BirthMonth, BirthDay: Word;
  CurrentYear, CurrentMonth, CurrentDay: Word;
  TempDate: TDateTime;
begin
  DecodeDate(BirthDate, BirthYear, BirthMonth, BirthDay);
  DecodeDate(CurrentDate, CurrentYear, CurrentMonth, CurrentDay);

  // คำนวณปี
  Result.Years := CurrentYear - BirthYear;

  // คำนวณเดือน
  Result.Months := CurrentMonth - BirthMonth;

  // คำนวณวัน
  Result.Days := CurrentDay - BirthDay;

  // ปรับค่าถ้าวันติดลบ
  if Result.Days < 0 then
  begin
    Dec(Result.Months);
    // หาจำนวนวันในเดือนก่อนหน้า
    if CurrentMonth = 1 then
      Result.Days := Result.Days + DaysInMonth(12, CurrentYear - 1)
    else
      Result.Days := Result.Days + DaysInMonth(CurrentMonth - 1, CurrentYear);
  end;

  // ปรับค่าถ้าเดือนติดลบ
  if Result.Months < 0 then
  begin
    Dec(Result.Years);
    Result.Months := Result.Months + 12;
  end;

  // คำนวณค่ารวม
  Result.TotalDays := CalculateAgeInDays(BirthDate, CurrentDate);
  Result.TotalMonths := CalculateAgeInMonths(BirthDate, CurrentDate);
end;

// แปลงอายุเป็น string แบบอ่านง่าย
function GetAgeString(const BirthDate: TDateTime): string;
begin
  Result := GetAgeString(BirthDate, Now);
end;

// แปลงอายุเป็น string แบบอ่านง่าย - กำหนดวันที่เปรียบเทียบ
function GetAgeString(const BirthDate, CurrentDate: TDateTime): string;
var
  AgeInfo: TAgeInfo;
begin
  AgeInfo := CalculateDetailedAge(BirthDate, CurrentDate);

  Result := '';

  if AgeInfo.Years > 0 then
    Result := Result + IntToStr(AgeInfo.Years) + ' ปี ';

  if AgeInfo.Months > 0 then
    Result := Result + IntToStr(AgeInfo.Months) + ' เดือน ';

  if AgeInfo.Days > 0 then
    Result := Result + IntToStr(AgeInfo.Days) + ' วัน';

  Result := Trim(Result);
end;

// ตรวจสอบปีอธิกสุรทิน
function IsLeapYear(const Year: Integer): Boolean;
begin
  Result := (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0));
end;

// หาจำนวนวันในเดือน
function DaysInMonth(const Month, Year: Integer): Integer;
begin
  case Month of
    1, 3, 5, 7, 8, 10, 12: Result := 31;
    4, 6, 9, 11: Result := 30;
    2: if IsLeapYear(Year) then Result := 29 else Result := 28;
  else
    Result := 0;
  end;
end;

end.

//// ===== ตัวอย่างการใช้งาน =====
//
//// ใน Form หรือ Unit อื่น
//procedure TForm1.Button1Click(Sender: TObject);
//var
//  BirthDate: TDateTime;
//  Age: Integer;
//  AgeInfo: TAgeInfo;
//  AgeStr: string;
//begin
//  // กำหนดวันเกิด
//  BirthDate := EncodeDate(1990, 5, 15); // 15 พ.ค. 1990
//
//  // วิธีที่ 1: หาอายุเป็นปี
//  Age := CalculateAge(BirthDate);
//  ShowMessage('อายุ: ' + IntToStr(Age) + ' ปี');
//
//  // วิธีที่ 2: หาอายุแบบละเอียด
//  AgeInfo := CalculateDetailedAge(BirthDate);
//  ShowMessage(Format('อายุ: %d ปี %d เดือน %d วัน',
//    [AgeInfo.Years, AgeInfo.Months, AgeInfo.Days]));
//
//  // วิธีที่ 3: หาอายุเป็น string
//  AgeStr := GetAgeString(BirthDate);
//  ShowMessage('อายุ: ' + AgeStr);
//
//  // วิธีที่ 4: หาอายุเป็นวัน
//  ShowMessage('อายุรวม: ' + IntToStr(CalculateAgeInDays(BirthDate)) + ' วัน');
//
//  // วิธีที่ 5: หาอายุเป็นเดือน
//  ShowMessage('อายุรวม: ' + IntToStr(CalculateAgeInMonths(BirthDate)) + ' เดือน');
//end;
//
//// ตัวอย่างการใช้กับ DatePicker
//procedure TForm1.DateTimePicker1Change(Sender: TObject);
//var
//  AgeStr: string;
//begin
//  if DateTimePicker1.Date < Now then
//  begin
//    AgeStr := GetAgeString(DateTimePicker1.Date);
//    Label1.Caption := 'อายุ: ' + AgeStr;
//  end
//  else
//    Label1.Caption := 'วันที่ไม่ถูกต้อง';
//end;
//
//// ตัวอย่างการคำนวณอายุในวันที่กำหนด
//procedure TForm1.Button2Click(Sender: TObject);
//var
//  BirthDate, SpecificDate: TDateTime;
//  Age: Integer;
//begin
//  BirthDate := EncodeDate(1985, 12, 25);  // วันเกิด
//  SpecificDate := EncodeDate(2020, 1, 1); // วันที่ต้องการคำนวณ
//
//  Age := CalculateAge(BirthDate, SpecificDate);
//  ShowMessage(Format('อายุ ณ วันที่ %s คือ %d ปี',
//    [DateToStr(SpecificDate), Age]));
//end;
