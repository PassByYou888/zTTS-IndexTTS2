program _1635_ZTTS_IndexTTS2_Studio;
{ _1635_ZTTS_IndexTTS2_Studio - zTTS-IndexTTS2 Voice Studio (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSStudio.Form;

var
  ZTTSStudioForm: TZTTSStudioForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'zTTS-IndexTTS2 Voice Studio';
  Application.CreateForm(TZTTSStudioForm, ZTTSStudioForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.