unit splash;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType,
  SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type

  { TSplashForm }

  TSplashForm = class(TForm)
    Image1: TImage;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    Memo1: TMemo;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
  private
  public
  end;

implementation

{$R *.lfm}

{ TSplashForm }

procedure TSplashForm.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  CloseAction := caFree;
end;

end.
