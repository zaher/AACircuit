program AAcircuit1;

uses
  Forms,
  Interfaces,
  main in 'main.pas' {mainForm},
  component in 'component.pas' {SymbolEditorForm},
  scanmemo in 'scanmemo.pas' {ScanResultForm},
  command in 'command.pas' {commandF},
  clipBformunit in 'clipBformunit.pas' {ClipboardForm},
  selection in 'selection.pas' {SelectForm},
  splash in 'splash.pas' {SplashForm},
  magline in 'magline.pas' {MagLineForm},
  ImportASC in 'ImportASC.pas';

begin
  Application.Initialize;
  Application.Title := 'AACircuit 1.28.7 beta';
  //Application.HelpFile := 'AACIRCUIT.HLP'; //not work in win8
  Application.CreateForm(TmainForm, mainForm);
  Application.CreateForm(TSymbolEditorForm, SymbolEditorForm);
  Application.CreateForm(TScanResultForm, ScanResultForm);
  Application.CreateForm(TcommandF, commandF);
  Application.CreateForm(TClipboardForm, ClipboardForm);
  Application.CreateForm(TSelectForm, SelectForm);
  Application.CreateForm(TSplashForm, SplashForm);
  Application.CreateForm(TMagLineForm, MagLineForm);
  Application.Run;
end.
