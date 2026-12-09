unit scanmemo;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages,
  Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TScanResultForm = class(TForm)
    LB: TListBox;
    procedure LBClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ScanResultForm: TScanResultForm;

implementation

{$R *.lfm}

procedure TScanResultForm.LBClick(Sender: TObject);
begin
  modalresult := mrOk;
end;

procedure TScanResultForm.FormShow(Sender: TObject);
begin
  lb.ItemIndex := -1;
end;

end.
