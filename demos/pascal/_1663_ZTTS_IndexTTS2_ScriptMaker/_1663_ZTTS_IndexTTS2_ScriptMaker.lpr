program _1663_ZTTS_IndexTTS2_ScriptMaker;
{ _1663_ZTTS_IndexTTS2_ScriptMaker - zTTS-IndexTTS2 ScriptMaker (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSScriptMaker.Form;

var
  ZTTSScriptMakerForm: TZTTSScriptMakerForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'IndexTTS2 Emotion Studio - Mood Script Maker';
  Application.CreateForm(TZTTSScriptMakerForm, ZTTSScriptMakerForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.