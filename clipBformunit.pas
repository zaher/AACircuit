unit clipBformunit;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages,
  Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TClipboardForm = class(TForm)
    ClipboardMemo: TMemo;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    loadDialog: TOpenDialog;
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ClipboardForm: TClipboardForm;

implementation

{$R *.lfm}

procedure TClipboardForm.FormShow(Sender: TObject);
var
  x: Word;
begin
  if LoadDialog.Execute then
  begin
    ClipboardForm.ClipboardMemo.Lines.LoadFromFile(LoadDialog.filename);
    // Auf maximal 100 Zeilen kürzen
    if ClipboardForm.ClipboardMemo.Lines.Count > 100 then
      for x := 100 to ClipboardForm.ClipboardMemo.Lines.Count do
        ClipboardForm.ClipboardMemo.Lines.Delete(100);
  end
  else
    modalresult := mrNo;
end;

procedure TClipboardForm.BitBtn3Click(Sender: TObject);
begin
  modalresult := mrNo;
end;

procedure TClipboardForm.BitBtn2Click(Sender: TObject);
begin
  modalresult := mrYes;
end;

end.
