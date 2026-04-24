{*******************************************************************************

  TTesseract for Delphi version 1.0 (09/01/2012)

  Copyright 2012 David Esperalta <davidesperalta@gmail.com>

  Licensed under the Apache License, Version 2.0 (the "License");
  you may not use this file except in compliance with the License.
  You may obtain a copy of the License at

  http://www.apache.org/licenses/LICENSE-2.0

  Unless required by applicable law or agreed to in writing, software
  distributed under the License is distributed on an "AS IS" BASIS,
  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
  See the License for the specific language governing permissions and
  limitations under the License.

  ==== ABSTRACT ====

  The TTesseract class is designed to work togheter with the latest
  version (tested on version 3.01) of the Tesseract OCR engine.

  You can found more information and download at:
  http://code.google.com/p/tesseract-ocr/

  TTesseract as been tested on Delphi 2007 and XE2 over Windows 7 and 8.
  
  All the TTesseract deployment files are included along TTesseract,
  this mean the "tesseract.dll" and the files under the "tessdata" dir.

  Not all files included by default in the "tessdata" directory are
  need by TTesseract. In fact the only needed file is "eng.traineddata".

  The "osd.traineddata" file is only needed if you use it when run
  Tesseract (see bellow) with TTesseractPageSegMode = tpsmAutomaticWithOSD

  The other language files are not needed to be deployed if you not
  use them specifically when run Tesseract (see bellow).

  So the absolutely needed files are: "tesseract.dll" and "eng.traineddata",
  this last one in a directory mandatory named "tessdata".

  ==== HOW TTESSERACT RUN ====

  TTesseract use the latest Tesseract portable binary for Windows. Yes; the
  "tesseract.dll" is an executable file renamed as a DLL. And since this
  executable are compiled statically, must run on all Windows systems.

  So TTesseract deal with this program commandline to get the desired
  results, abstracting you of certain low level tasks.

  When use TTesseract you can get advised when certain events ocurr,
  set several page segmentation modes, choose the trained language
  and use additional options.

  Due to the nature of TTesseract some limitations exists, but basically
  you can use the Tesseract OCR in an easy way and getting good results.

  For example, currently, TTesseract only inform of errors with and
  erro code, that corresponde with the Tesseract program exit code.

  However TTesseract is designed to minimize possible "human errors".

  If you have some comment or suggestion don't hesitate to contact with
  me using this email address: davidesperalta@gmail.com

  ==== WHY NOT THREADED? ====

  I design this class firstly to be use in one of my projects. This is
  a DLL (plugin) for a program host, and, for some reason, I cannot
  use a threaded way to achive the desired results.

  In fact the threaded (using TJvCreateProcess) work fine on a Delphi
  application, but not on my referred project. Because this I decided
  to write a non threaded version and stop here.

  However, even when the process is not in a thread, it's executed in
  a way that allow the application GUI to process the messages.

*******************************************************************************}

unit UTTesseract;

interface

uses
  Classes, SysUtils;

type
  ETesseractException = Exception;
  ETesseractArgsException = ETesseractException;

type
  TOnTaskEnd = procedure( sender : TObject; text : string ) of object;
  TOnTaskError = procedure( sender : TObject; errorCode : cardinal ) of object;

  {
   PAGE SEGMENTATION command lines possible values:

   0 = Orientation and script detection (OSD) only.
   1 = Automatic page segmentation with OSD.
   2 = Automatic page segmentation, but no OSD, or OCR
   3 = Fully automatic page segmentation, but no OSD. (Default)
   4 = Assume a single column of text of variable sizes.
   5 = Assume a single uniform block of vertically aligned text.
   6 = Assume a single uniform block of text.
   7 = Treat the image as a single text line.
   8 = Treat the image as a single word.
   9 = Treat the image as a single word in a circle.
   10 = Treat the image as a single character.
  }
type
  TTesseractPageSegMode =
  (
    tpsmOrientationDetection = 0,
    tpsmAutomaticWithOSD = 1, // May require the "osd.traineddata" file if use
    tpsmAutomaticWithNoOSD = 2,
    tpsmFullyAutomaticWithNoOSD = 3, // Default
    tpsmSingleColumnTextVariableSizes = 4,
    tpsmSingleUniformBlockVerticallyAlignedText = 5,
    tpsmSingleUniformBlockText = 6,
    tpsmSingleTextLine = 7,
    tpsmSingleWord = 8,
    tpsmSingleWordInCircle = 9,
    tpsmSingleCharacter = 10
  );
  
type
  TTesseractPriorityClass =
   ( tpcNormal, tpcIdle, tpcHigh, tpcRealTime );

type
  TTesseract = class( TObject )
  private
    FCancelTask : boolean;
    FTaskIsRunning : boolean;
    FTemporalFilePath : string;
    FTesseractDllPath : string;
    FTesseractDataDirPath : string;
  private
    FOnTaskEnd : TOnTaskEnd;
    FOnTaskError : TOnTaskError;
    FOnTaskCancel : TNotifyEvent;
    FOnTaskProgress : TNotifyEvent;
  private
    procedure CleanTemporalFiles();
    function GetTemporalFilePath() : string;
    function ProcessTerminate( exitCode : cardinal ) : string;
    function ExecAndWait( const commandLine : string;
     const cmdShow : integer; priorityClass : cardinal ) : longword;
  public
    constructor Create( tesseractDllPath, tessDataDirPath : string );
    destructor Destroy(); override;
  public
    procedure CancelTask();
    function RunTesseract( inputFilePath : string; pageSetMode :
     TTesseractPageSegMode = tpsmFullyAutomaticWithNoOSD; tesseractLang :
      string = ''; configFilePath : string = ''; priorityClass :
       TTesseractPriorityClass = tpcNormal ) : string;
  public
    property TaskIsRunning : boolean read FTaskIsRunning write FTaskIsRunning;
    property TesseractDllPath : string read FTesseractDllPath write FTesseractDllPath;
    property TesseractDataDirPath : string read FTesseractDataDirPath write FTesseractDataDirPath;
  public
    property OnTaskEnd : TOnTaskEnd read FOnTaskEnd write FOnTaskEnd;
    property OnTaskError : TOnTaskError read FOnTaskError write FOnTaskError;
    property OnTaskCancel : TNotifyEvent read FOnTaskCancel write FOnTaskCancel;
    property OnTaskProgress : TNotifyEvent read FOnTaskProgress write FOnTaskProgress;
  end;

implementation

uses
  Windows, Forms, ShlObj;

{ TTesseract }

const
  // These ones are determined by Tesseract
  DEFAULT_TESSERACT_LANG_CODE = 'eng';
  TESSERACT_OUTPUT_FILE_EXTENSION = '.txt';
  TESSERACT_TESSDATA_DIR_NAME = 'tessdata';
  TESSERACT_LANG_FILE_SUFFIX = '.traineddata';
  TESSERACT_TESSDATA_ENVIR_VAR_NAME = 'TESSDATA_PREFIX';

resourcestring
  rsInvalidInputPathFormat = 'Invalid input path: "%s"';
  rsInvalidLangFilePathFormat = 'Invalid language file: "%s"';
  rsTesseractCommandLineFormat = '"%s" "%s" "%s" -l %s -psm %d %s';
  rsUnsupportedImageTypeFormat = 'Unsupported input image type: "%s"';
  rsInvalidTesseractDllPathFormat = 'Invalid tesseract DLL path: "%s"';
  rsCannotSetEnvirVariableFormat = 'Cannot set "%s" envir variable: "%s"';
  rsInvalidTesseractDataDirPathFormat = 'Invalid tesseract data dir path: "%s"';
  rsInvalidConfigurationPathFormat = 'Invalid tesseract config file path: "%s"';

constructor TTesseract.Create( tesseractDllPath, tessDataDirPath : string );
begin
  inherited Create();
  FCancelTask := false;
  FTaskIsRunning := false;
  FTemporalFilePath := GetTemporalFilePath();
  // We assert the needed file and dir later, not here
  FTesseractDllPath := tesseractDllPath;
  FTesseractDataDirPath := IncludeTrailingPathDelimiter( tessDataDirPath );
end;

destructor TTesseract.Destroy();
begin
  CleanTemporalFiles();
  SetEnvironmentVariable
  (
    TESSERACT_TESSDATA_ENVIR_VAR_NAME,
    nil
  );
  inherited Destroy();
end;

function TTesseract.RunTesseract( inputFilePath : string; pageSetMode :
 TTesseractPageSegMode = tpsmFullyAutomaticWithNoOSD; tesseractLang :
  string = ''; configFilePath : string = ''; priorityClass :
   TTesseractPriorityClass = tpcNormal ) : string;
var
  commandLine,
  langFilePath : string;
  pClass : cardinal;
begin
  if FTaskIsRunning then
    Exit;

  if tesseractLang = EmptyStr then
    tesseractLang := DEFAULT_TESSERACT_LANG_CODE;

  // The "tesseract.dll" must exists
  if not FileExists( FTesseractDllPath )  then
  begin
    raise ETesseractArgsException.CreateFmt
    (
      rsInvalidTesseractDllPathFormat,
      [ FTesseractDllPath ]
    );
  end;

  // The "tessdata" directory must exists
  if not DirectoryExists( FTesseractDataDirPath +
   TESSERACT_TESSDATA_DIR_NAME )  then
  begin
    raise ETesseractArgsException.CreateFmt
    (
      rsInvalidTesseractDataDirPathFormat,
      [ FTesseractDataDirPath + TESSERACT_TESSDATA_DIR_NAME ]
    );
  end;

  // To tell Tesseract where to locate the "tessdata" directory
  if not SetEnvironmentVariable( TESSERACT_TESSDATA_ENVIR_VAR_NAME,
   PChar( FTesseractDataDirPath ) ) then
  begin
    raise ETesseractException.CreateFmt
    (
      rsCannotSetEnvirVariableFormat,
      [
        TESSERACT_TESSDATA_ENVIR_VAR_NAME,
        SysErrorMessage( GetLastError() )
      ]
    );
  end;

  // For human errors... try to avoid critical errors
  langFilePath := IncludeTrailingPathDelimiter
  (
    FTesseractDataDirPath + TESSERACT_TESSDATA_DIR_NAME
  );
  langFilePath := langFilePath + tesseractLang + TESSERACT_LANG_FILE_SUFFIX;
  if not FileExists( langFilePath ) then
  begin
    raise ETesseractArgsException.CreateFmt
    (
      rsInvalidLangFilePathFormat,
      [ langFilePath ]
    );
  end;

  // For human errors... try to avoid critical errors
  if not FileExists( inputFilePath ) then
  begin
    raise ETesseractArgsException.CreateFmt
    (
      rsInvalidInputPathFormat,
      [ inputFilePath ]
    );
  end;

  // For human errors... try to avoid critical errors
  if ( LowerCase( ExtractFileExt( inputFilePath ) ) <> '.bmp' )
   and ( LowerCase( ExtractFileExt( inputFilePath ) ) <> '.jpg' )
    and ( LowerCase( ExtractFileExt( inputFilePath ) ) <> '.png' )
     and ( LowerCase( ExtractFileExt( inputFilePath ) ) <> '.gif' )
      and ( LowerCase( ExtractFileExt( inputFilePath ) ) <> '.tiff' ) then
  begin
    raise ETesseractArgsException.CreateFmt
    (
      rsUnsupportedImageTypeFormat,
      [ inputFilePath ]
    );
  end;

  // For human errors... try to avoid critical errors
  if ( configFilePath <> EmptyStr )
   and not FileExists( configFilePath )  then
  begin
    raise ETesseractArgsException.CreateFmt
    (
      rsInvalidConfigurationPathFormat,
      [ configFilePath ]
    );
  end;

  commandLine := Format
  (
    rsTesseractCommandLineFormat,
    [
      FTesseractDllPath,
      inputFilePath,
      FTemporalFilePath,
      tesseractLang,
      Ord( pageSetMode ),
      configFilePath
    ]
  );

  FCancelTask := false;
  FTaskIsRunning := true;

  case priorityClass of
    tpcIdle : pClass := IDLE_PRIORITY_CLASS;
    tpcHigh : pClass := HIGH_PRIORITY_CLASS;
    tpcNormal : pClass := NORMAL_PRIORITY_CLASS;
    tpcRealTime : pClass := REALTIME_PRIORITY_CLASS;
  else
    pClass := NORMAL_PRIORITY_CLASS;
  end;
  
  result := ProcessTerminate
  (
    ExecAndWait
    (
      commandLine,
      SW_HIDE,
      pClass
    )
  );
  
  CleanTemporalFiles();
end;

procedure TTesseract.CancelTask();
begin
  if FTaskIsRunning then
    FCancelTask := true;
end;

function TTesseract.ProcessTerminate( exitCode : cardinal ) : string;
var
  text : string;
  output : TStrings;
begin
  result := EmptyStr;
  FTaskIsRunning := false;

  if exitCode = 0 then
  begin
    text := EmptyStr;

    // Note that Tesseract append an extension to the original output file name
    if not FCancelTask
     and FileExists( FTemporalFilePath + TESSERACT_OUTPUT_FILE_EXTENSION ) then
    begin
      output := TStringList.Create();
      try
        output.LoadFromFile
        (
          FTemporalFilePath + TESSERACT_OUTPUT_FILE_EXTENSION
        );
        
        text := UTF8Decode( output.Text );
      finally
        output.Free();
      end;
    end;

    result := text;
  end
  else
  begin
    // Here  you can do something more. For example,
	// the exit error code = 3 mean an invalid input image;
	// so is possible to add a new "errorMsg" on FOnTaskError?
	
    if Assigned( FOnTaskError ) then
      FOnTaskError( Self, exitCode );
  end;

  if Assigned( FOnTaskEnd ) then
    FOnTaskEnd( self, text );

  CleanTemporalFiles();
end;

{
  Originally writen by Pat Ritchey at:
  http://www.swissdelphicenter.ch/en/showcode.php?id=93
}
function TTesseract.ExecAndWait( const commandLine :
 string; const cmdShow : integer; priorityClass : cardinal ) : longword;
var
  startupInfo : TStartupInfo;
  processInfo : TProcessInformation;
  zCurDir : array[ 0 .. 255 ] of char;
  zAppName : array[ 0 .. 512 ] of char;
begin
  StrPCopy( zCurDir, GetCurrentDir() );
  StrPCopy( zAppName, commandLine );
  
  FillChar( startupInfo, SizeOf( startupInfo ), #0 );
  startupInfo.cb          := SizeOf( startupInfo );
  startupInfo.dwFlags     := STARTF_USESHOWWINDOW;
  startupInfo.wShowWindow := cmdShow;

  if not CreateProcess
  (
    nil, // Application name
    zAppName, // pointer to command line string
    nil, // pointer to process security attributes
    nil, // pointer to thread security attributes
    false, // handle inheritance flag
    CREATE_NEW_CONSOLE or // creation flags
    priorityClass,
    nil, //pointer to new environment block
    nil, // pointer to current directory name
    startupInfo, // pointer to startupInfo
    processInfo // pointer to PROCESS_INF
  )
  then
  begin
    result := WAIT_FAILED;
  end
  else
  begin
    while WaitForSingleObject( processInfo.hProcess, 0 ) = WAIT_TIMEOUT do
    begin
      if FCancelTask then
      begin
        TerminateProcess( processInfo.hProcess, 0 );
        
        if Assigned( FOnTaskCancel ) then
          FOnTaskCancel( Self );
      end
      else
      begin
        if Assigned( FOnTaskProgress ) then
          FOnTaskProgress( Self );
      end;

      Sleep( 50 );
      Application.ProcessMessages();
    end;

    WaitForSingleObject( processInfo.hProcess, INFINITE );
    GetExitCodeProcess( processInfo.hProcess, result );
    CloseHandle( processInfo.hProcess );
    CloseHandle( processInfo.hThread );
  end;
end;

procedure TTesseract.CleanTemporalFiles();
begin
  if FileExists( FTemporalFilePath ) then
    DeleteFile( PChar( FTemporalFilePath ) );

  if FileExists( FTemporalFilePath + TESSERACT_OUTPUT_FILE_EXTENSION ) then
    DeleteFile( PChar( FTemporalFilePath + TESSERACT_OUTPUT_FILE_EXTENSION ) );
end;

function TTesseract.GetTemporalFilePath() : string;
const
  TEMP_DIR_NAME = 'Temp';
var
  tempFileName, tempFileDir : string;
  tempPath : array[ 0 .. MAX_PATH ] of char;
begin
  result := EmptyStr;

// We look for this directory: [Users]\AppData\Local\Temp\
  ShGetSpecialFolderPath( 0, tempPath, CSIDL_LOCAL_APPDATA, false );
  GetTempFileName( tempPath, '~', 0, tempPath );

  tempFileDir := IncludeTrailingPathDelimiter
  (
    ExtractFilePath( tempPath ) + TEMP_DIR_NAME
  );
  tempFileName := ExtractFileName( tempPath );

  result := tempFileDir + tempFileName;
end;

end.