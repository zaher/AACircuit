unit main;

{$MODE Delphi}

interface


uses
  LCLIntf, LCLType, LMessages,
  Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  Clipbrd, //clipBformunit,
  ExtCtrls, INIFiles, Buttons, Math, Menus, ComCtrls, Printers,
  PrintersDlgs;

function LoadASC(const filename: String): Boolean;

type

  { TmainForm }

  TmainForm = class(TForm)
    loadDialog: TOpenDialog;
    SaveDialog1: TSaveDialog;
    MainMenu1: TMainMenu;
    DF1: TMenuItem;
    Edit1: TMenuItem;
    Info1: TMenuItem;
    New1: TMenuItem;
    N1: TMenuItem;
    Open1: TMenuItem;
    SaveAs1: TMenuItem;
    N2: TMenuItem;
    Exit1: TMenuItem;
    EditSymbolLibrary1: TMenuItem;
    ReloadSymbolLibrary1: TMenuItem;
    SBar: TStatusBar;
    N5: TMenuItem;
    UnDo1: TMenuItem;
    N6: TMenuItem;
    N6a: TMenuItem;
    Redraw1: TMenuItem;
    N8: TMenuItem;
    OpenCircuit1: TMenuItem;
    SaveCircuitAs1: TMenuItem;
    SaveAAC: TSaveDialog;
    openaac: TOpenDialog;
    N9: TMenuItem;
    Language1: TMenuItem;
    Symbol1: TMenuItem;
    Rotate90Right1: TMenuItem;
    FlipSymbolVertical1: TMenuItem;
    PrintDialog1: TPrintDialog;
    N7: TMenuItem;
    Print1: TMenuItem;
    Blink: TTimer;
    Clipboard1: TMenuItem;
    CopyWholeDrawingToClipboard1: TMenuItem;
    N3: TMenuItem;
    ASCIILoadFileAndPaste1: TMenuItem;
    CopyClipboardToDrawing1: TMenuItem;
    N4: TMenuItem;
    CommandsExpertsonly1: TMenuItem;
    PrinterSetup1: TMenuItem;
    SelectFont1: TMenuItem;
    FontDialog1: TFontDialog;
    openASC: TOpenDialog;
    N10: TMenuItem;
    ImportASCtoLTSpice1: TMenuItem;
    AutoLineConfig1: TMenuItem;
    Help1: TMenuItem;
    licenceandcredits1: TMenuItem;
    aboutAACircuit1: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    visitHomepage1: TMenuItem;
    SB: TScrollBox;
    PaintBox1: TPaintBox;
    Panel1: TPanel;
    SpeedButton8: TSpeedButton;
    SpeedButton1: TSpeedButton;
    lb1: TSpeedButton;
    lb2: TSpeedButton;
    lb3: TSpeedButton;
    InsertRowB: TSpeedButton;
    InsertColB: TSpeedButton;
    moveB: TSpeedButton;
    lb4: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    DeleteRowB: TSpeedButton;
    DeleteColB: TSpeedButton;
    selectB: TSpeedButton;
    ListBox1: TListBox;
    Panel2: TPanel;
    CharButton1: TButton;
    CharButton2: TButton;
    CharButton3: TButton;
    CharButton4: TButton;
    CharButton5: TButton;
    CharButton6: TButton;
    CharButton7: TButton;
    CharButton8: TButton;
    CharButton9: TButton;
    CharButton11: TButton;
    CharButton12: TButton;
    CharButton10: TButton;
    editModeB: TBitBtn;
    TextmodeB: TBitBtn;
    textedit: TEdit;
    Panel3: TPanel;
    e1: TSpeedButton;
    e2: TSpeedButton;
    e3: TSpeedButton;
    e4: TSpeedButton;
    Label2: TLabel;
    Label1: TLabel;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton11: TSpeedButton;
    Label3: TLabel;
    BClip: TBitBtn;
    pasteclipB: TBitBtn;
    loadpasteB: TBitBtn;
    size1: TMenuItem;
    size2: TMenuItem;
    size4: TMenuItem;
    size3: TMenuItem;
    procedure PaintBox1MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure comploadClick(Sender: TObject);
    procedure PaintBox1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure ListBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CopytoClipClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bcompClick(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure TempCharButtonClick(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure SaveAs1Click(Sender: TObject);
    procedure New1Click(Sender: TObject);
    procedure Open1Click(Sender: TObject);
    procedure srClick(Sender: TObject);
    procedure ssClick(Sender: TObject);
    procedure lb1Click(Sender: TObject);
    procedure InsertRowBClick(Sender: TObject);
    procedure InsertColBClick(Sender: TObject);
    procedure DeleteRowBClick(Sender: TObject);
    procedure DeleteColBClick(Sender: TObject);
    procedure UnDo1Click(Sender: TObject);
    procedure Redraw1Click(Sender: TObject);
    procedure SaveCircuitAs1Click(Sender: TObject);
    procedure OpenCircuit1Click(Sender: TObject);
    procedure moveBClick(Sender: TObject);
    procedure SpeedButton7Click(Sender: TObject);
    procedure SpeedButton8Click(Sender: TObject);
    procedure PaintBox1Paint(Sender: TObject);
    procedure e1Click(Sender: TObject);
    procedure languageclick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Print1Click(Sender: TObject);
    procedure BlinkTimer(Sender: TObject);
    procedure editModeBClick(Sender: TObject);
    procedure TextmodeBClick(Sender: TObject);
    procedure pasteclipBClick(Sender: TObject);
    procedure CommandsExpertsonly1Click(Sender: TObject);
    procedure PrinterSetup1Click(Sender: TObject);
    procedure selectBClick(Sender: TObject);
    procedure ImportASCtoLTSpice1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ListBox1KeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton11Click(Sender: TObject);
    procedure AutoLineConfig1Click(Sender: TObject);
    procedure Help1Click(Sender: TObject);
    procedure licenceandcredits1Click(Sender: TObject);
    procedure visitHomepage1Click(Sender: TObject);
    procedure size1Click(Sender: TObject);
    procedure size2Click(Sender: TObject);
    procedure size4Click(Sender: TObject);
    procedure size3Click(Sender: TObject);
    procedure SelectFontClick(Sender: TObject);
  private
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
  public
  end;

type
  Tselectbox = record
    Top: Byte;
    Left: Byte;
    Right: Byte;
    Bottom: Byte;
    rect_coord: Boolean;
    targetX: Byte;
    targetY: Byte;
    target_coord: Boolean;
    transparent: Boolean;
    mode: Byte;  //1=move, 2=copy 3=delete;
  end;

  TText_edit = record
    x, y, left: Byte;
    blink: Boolean;
    Text: shortstring;
    coherent: Boolean;
  end;

  TIdata = record
    field: array[0..9] of Byte;
    s_dir: Shortint;  //0=horizontal 1=vertikal
    s_char: Byte;
  end;

  TPPoint = record
    X: Shortint;
    Y: Shortint;
    XM: Shortint;
    YM: Shortint;
  end;
  PPickpoint = ^TPickpoint;
  TPickPoint = array[0..3] of TPPoint;

var
  IData: array[0..19] of TIData; //ILine(magline) Data
  IDataItemIndex: Byte;
  PickPointList: TList;
  PickPoints: PPickpoint;
  mainForm: TmainForm;
  Text_Editor: TText_edit;
  matrix: array[0..199, 0..69] of Byte; // prevent out-of-bounds for ILine
  Comp: array[1..60, 1..4, 0..8, 0..5] of Byte;
  tempcomp: array[0..8, 0..5] of Byte;
  tempchar: Byte;
  mouseX, mouseY: Byte;
  showori, showcomp, extentx, extenty: Byte;
  NLine, firstPoint1, secondPoint1, charmode, textmode, compmode, movemode, rectmode, rectFirstPoint, Iline, DLine, editmode, pastemode, selectmode: Boolean;
  linex1, linex2, liney1, liney2, rectx, recty: Byte;
  tempText: String;
  insertCol, insertROW, deleteCOL, deleteROW: Boolean;
  mouseXSave, mouseYSave, eraser, language, normalLineChar: Byte;
  edited, FirstImport, mirrored: Boolean;
  selectbox: Tselectbox;
  MatrixX, MatrixY: Byte;

const
  IDataMAXItems = 20; // max 20 entries, see also array above
  AdvCursor1 = 1;
  AdvCursor2 = 2;
  AdvCursor3 = 3;
  compx = 9;
  compy = 6;
  version = 'v1.29.1 beta 06/11/17';

implementation

uses
  component, scanmemo, command, selection, splash,
  magline, ImportASC;

{$R *.lfm}
{$R cursors.RES}

function GetUserDataDir: String;
var
  DirPath: String;
begin
  {$IFDEF WIN32}
  DirPath := GetEnvironmentVariable('APPDATA') + '\AACircuit';
  {$ELSE}
  DirPath := GetEnvironmentVariable('HOME') + '/.config/AACircuit';
  {$ENDIF}
  if not DirectoryExists(DirPath) then
    MkDir(DirPath);
  Result := IncludeTrailingPathDelimiter(DirPath);
end;

procedure SaveFontToIni(const FontName: String);
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(GetUserDataDir + 'settings.ini');
  try
    Ini.WriteString('Font', 'Name', FontName);
  finally
    Ini.Free;
  end;
end;

procedure LoadFontFromIni(var FontName: String);
var
  Ini: TIniFile;
begin
  FontName := '';
  Ini := TIniFile.Create(GetUserDataDir + 'settings.ini');
  try
    FontName := Ini.ReadString('Font', 'Name', 'Courier');
  finally
    Ini.Free;
  end;
end;

procedure gridrasterRECT(x1, y1, x2, y2: Integer);
var
  x, y: Byte;
begin
  if x1 < 0 then
    x1 := 0;
  if y1 < 0 then
    y1 := 0;
  Inc(x2);
  Inc(y2);
  if x2 > MatrixX then
    x2 := MatrixX;
  if y2 > MatrixY then
    y2 := MatrixY;
  MainForm.paintbox1.Canvas.pen.Color := $E0E0E0;  // grid clwhite
  for x := x1 to x2 do     // vertical lines
  begin
    MainForm.paintbox1.Canvas.MoveTo(x * extentx, y1 * extenty);
    MainForm.paintbox1.Canvas.LineTo(x * extentx, y2 * extenty);
  end;
  for y := y1 to y2 do     // horizontal lines
  begin
    MainForm.paintbox1.Canvas.MoveTo(x1 * extentx, y * extenty);
    MainForm.paintbox1.Canvas.LineTo(x2 * extentx, y * extenty);
  end;
  // redraw black borders
  MainForm.Paintbox1.Canvas.pen.Color := clblack;
  if x1 = 0 then
  begin
    MainForm.Paintbox1.Canvas.MoveTo(0, y1 * extenty);
    MainForm.Paintbox1.Canvas.LineTo(0, (y2 + 1) * extenty);
  end;
  if y1 = 0 then
  begin
    MainForm.Paintbox1.Canvas.MoveTo(x1 * extentx, 0);
    MainForm.Paintbox1.Canvas.LineTo((x2 + 1) * extentx, 0);
  end;
  if x2 >= MatrixX then
  begin
    MainForm.Paintbox1.Canvas.MoveTo(MatrixX * extentx + 1, y1 * extenty);
    MainForm.Paintbox1.Canvas.LineTo(MatrixX * extentx + 1, (y2 + 1) * extenty);
  end;
  if y2 >= MatrixY then
  begin
    MainForm.Paintbox1.Canvas.MoveTo(x1 * extentx, MatrixY * extenty + 1);
    MainForm.Paintbox1.Canvas.LineTo((x2 + 1) * extentx, MatrixY * extenty + 1);
  end;
end;

procedure gridraster;
begin
  gridrasterrect(0, 0, matrixX - 1, matrixY - 1);
end;

procedure MatrixRectRefresh(x1, y1, x2, y2: Smallint);
var
  x, y, temp: Byte;
begin
  if x1 < 0 then
    x1 := 0;
  if x1 >= MatrixX then
    x1 := MatrixX - 1;
  if y1 < 0 then
    y1 := 0;
  if y1 >= MatrixY then
    y1 := MatrixY - 1;
  if x2 < 0 then
    x2 := 0;
  if x2 >= MatrixX then
    x2 := MatrixX - 1;
  if y2 < 0 then
    y2 := 0;
  if y2 >= MatrixY then
    y2 := MatrixY - 1;
  if x1 > x2 then
  begin
    temp := x1;
    x1 := x2;
    x2 := temp;
  end;
  if y1 > y2 then
  begin
    temp := y1;
    y1 := y2;
    y2 := temp;
  end;
  //  MainForm.paintbox1.Canvas.FillRect(Rect(x1*extentx+1,y1*extenty+1,(x2+1)*extentx-1,(y2+1)*extenty-1)) ;
  for x := x1 to x2 do
    for y := y1 to y2 do
    begin
      if matrix[x, y] > 0 then
        temp := matrix[x, y]
      else
        temp := 32;
      MainForm.paintbox1.Canvas.FillRect(x * extentx, y * extenty, (x + 1) * extentx, (y + 1) * extenty);
      MainForm.paintbox1.Canvas.TextOut(x * extentx, y * extenty, chr(temp));
    end;
  gridrasterRect(x1, y1, x2, y2);

end;

procedure MatrixRefresh;
begin
  MatrixRectRefresh(0, 0, matrixx - 1, matrixy - 1);
end;

procedure mboxrefresh;
// overwrite box as created by rect or select
begin
  MatrixRectRefresh(rectx, recty, mouseXSave, recty);
  MatrixRectRefresh(rectx, mouseYSave, mouseXSave, mouseYSave);
  MatrixRectRefresh(rectx, recty, rectx, mouseYSave);
  MatrixRectRefresh(mouseXSave, recty, mouseXSave, mouseYSave);
end;

procedure PlaceEditorText;
begin
  if Text_Editor.coherent then
  begin  // a text was entered
    if length(Text_Editor.Text) = 1 then  // single character
      commandF.memo2.Lines.Add('char:' + IntToStr(Ord(Text_Editor.Text[1])) + ',' + IntToStr(Text_Editor.Left) + ',' + IntToStr(Text_Editor.Y));
    if length(Text_Editor.Text) > 1 then  // contiguous text
      commandF.memo2.Lines.Add('text:' + Text_Editor.Text + ',' + IntToStr(Text_Editor.left) + ',' + IntToStr(Text_Editor.y));
    Text_Editor.Text := '';
    Text_Editor.coherent := False;
  end;
end;

procedure modeChangeRefresh;
begin
  if compmode then
    MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave + compx, mouseYSave + compy);
  if (not firstPoint1) and (Iline or Dline or NLine) then
    MatrixRectRefresh(linex1, liney1, mouseX, mouseY);
  if (not rectFirstPoint) and (rectmode or selectmode) then
    mboxrefresh;
  if (InsertRow or deleteRow) then
    MatrixRectRefresh(0, mouseYSave, matrixX, mouseYSave + 1);
  if (InsertCol or deleteCol) then
    MatrixRectRefresh(mouseXSave, 0, mouseXSave + 1, MatrixY);
  if textmode then
    MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave + length(MainForm.textedit.Text), mouseYSave);
  if charmode then
    MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave, mouseYSave);
  if editmode then
    PlaceEditorText;
end;

procedure drawcursor;
begin
  Mainform.paintbox1.canvas.pen.color := clblue;
  MainForm.paintbox1.Canvas.Rectangle(Text_Editor.x * extentx, Text_Editor.Y * extentY, (Text_Editor.x + 1) * extentx, (Text_Editor.Y + 1) * extentY);
  Text_Editor.blink := True;
  MainForm.Blink.Enabled := True;
end;

procedure ResetALLModes;
begin
  if editmode then
    PlaceEditorText;
  insertCOL := False;
  insertROW := False;
  deleteCOL := False;
  deleteROW := False;
  charmode := False;
  textmode := False;
  compmode := False;
  movemode := False;
  NLine := False;
  firstPoint1 := False;
  secondPoint1 := False;
  rectmode := False;
  rectFirstPoint := False;
  ILine := False;
  DLine := False;
  Editmode := False;
  MainForm.blink.Enabled := False;
  Pastemode := False;
  selectmode := False;
  selectbox.rect_coord := False;
  selectbox.target_coord := False;
end;

function FindCompByName(Name: shortstring): Integer;
var
  item: Integer;
begin
  Result := -1;
  for item := 0 to MainForm.ListBox1.Items.Count - 1 do
    if POS(AnsiLowerCase(Name), AnsiLowerCase(MainForm.ListBox1.Items[item])) > 0 then
    begin
      Result := item + 1;
      break;
    end;
  if Result = -1 then
    ShowMessage('Couldn''t find ' + Name + ' in component list. Please edit the component.ini');
end;

procedure copyselectbox;
var
  x, y: Byte;
  temp: Byte;
  stringBuffer: String;
  ClipboardMemo: TStringList;
begin
  //showmessage('select left:'+inttostr(selectbox.left)+' top:'+inttostr(selectbox.top)+' right:'+inttostr(selectbox.right)+' bottom:'+inttostr(selectbox.bottom));
  ClipboardMemo := TStringList.Create;
  try
    for y := selectbox.Top to selectbox.Bottom do
    begin
      stringBuffer := '';
      for x := selectbox.Left to selectbox.Right do
      begin
        temp := matrix[x, y];
        if temp = 0 then
          temp := 32;
        stringBuffer := stringBuffer + chr(temp);
      end;
      ClipboardMemo.Add(stringBuffer);  //temp);
    end;
    //selectbox.filled:=True;
    //selectmode:=false;
    //pastemode:=True;
    //MainForm.PaintBox1MouseMove(MainForm,[],1,1);
  finally
    ClipboardMemo.Free;
  end;
end;

procedure getcompdata(const memoline: Shortstring; var memocomp, memoori, mx, my: Byte; var mirroredChar: Char);
var
  scan, lastscan: Byte;
  temp: Shortstring;
begin
  try
    scan := 6;
    memocomp := 0;
    while (memoline[scan] <> ',') and (scan <= length(memoline)) do
      Inc(scan);
    temp := copy(memoline, 6, scan - 6);
    if temp = '' then
      Temp := '0';
    memocomp := StrToInt(temp);
    Inc(scan);
    lastscan := scan;
    while (memoline[scan] <> ',') and (scan <= length(memoline)) do
      Inc(scan);
    temp := copy(memoline, lastscan, scan - lastscan);
    if temp = '' then
      Temp := '0';
    memoori := StrToInt(temp);
    Inc(scan);
    lastscan := scan;
    while (memoline[scan] <> ',') and (scan <= length(memoline)) do
      Inc(scan);
    temp := copy(memoline, lastscan, scan - lastscan);
    if temp = '' then
      Temp := '0';
    mx := StrToInt(temp);
    Inc(scan);
    lastscan := scan;
    while (memoline[scan] <> ',') and (scan <= length(memoline)) do
      Inc(scan);
    my := StrToInt(copy(memoline, lastscan, scan - lastscan));
    Inc(scan);
    lastscan := scan;
    while (memoline[scan] <> ',') and (scan <= length(memoline)) do
      Inc(scan);
    mirroredChar := memoline[lastscan];
  except
    on EConvertError do
      ShowMessage(memoline + ' is not a valid character command...');
  end;
end;


procedure getlinedata(const memoline: shortstring; var memocomp, mx, my, mx2, my2: Byte);
var
  scan, lastscan: Byte;
begin
  scan := 6;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  memocomp := StrToInt(copy(memoline, 6, scan - 6));
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  mx := StrToInt(copy(memoline, lastscan, scan - lastscan));
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  my := StrToInt(copy(memoline, lastscan, scan - lastscan));
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  mx2 := StrToInt(copy(memoline, lastscan, scan - lastscan));
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  my2 := StrToInt(copy(memoline, lastscan, scan - lastscan));
end;

procedure gettextdata(const memoline: shortstring; var mtext: shortstring; var mx, my: Byte);
var
  scan, lastscan: Byte;
  commacount: Byte;
  commaindex: array [0..20] of Byte;
  LinePuffer: shortstring;
begin
  commacount := 0;
  LinePuffer := memoline;
  //commaindex[0]:=POS(',',memoline);
  scan := 6;
  repeat
    while ((memoline[scan] <> ',') and (scan < length(memoline))) do
      Inc(scan);
    if memoline[scan] = ',' then
    begin
      if commacount < 20 then
        commaindex[commacount] := scan;
      Inc(scan);
      Inc(commacount);
    end;
  until scan = length(memoline);
  if commacount = 0 then
    scan := length(memoline)
  else
  if commacount > 2 then
    scan := commaindex[commacount - 2]
  else
    scan := commaindex[0];
  mtext := copy(memoline, 6, scan - 6);
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  mx := StrToInt(copy(memoline, lastscan, scan - lastscan));
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  my := StrToInt(copy(memoline, lastscan, scan - lastscan));
end;

procedure getchardata(const memoline: shortstring; var memocomp, mx, my: Byte);
var
  scan, lastscan: Byte;
begin
  scan := 6;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  memocomp := StrToInt(copy(memoline, 6, scan - 6));
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  mx := StrToInt(copy(memoline, lastscan, scan - lastscan));
  Inc(scan);
  lastscan := scan;
  while (memoline[scan] <> ',') and (scan <= length(memoline)) do
    Inc(scan);
  my := StrToInt(copy(memoline, lastscan, scan - lastscan));
end;

procedure DrawText(const Text: shortstring; const mx, my: Byte);
var
  Xchar: Byte;
begin
  if length(Text) > 0 then
    for xchar := 0 to length(Text) - 1 do
      if ((mx + xchar) < matrixx) then
        if not ((selectbox.transparent) and (Text[xChar + 1] = CHR(32))) then // if transparent, do not draw spaces
          MainForm.paintbox1.Canvas.TextOut((mx + Xchar) * extentx, my * extenty, Text[xChar + 1]);
end;

procedure DrawfromClipBMemo(ClipboardMemo: TStringList; const mx, my: Byte);
var
  lineIndex: Word;
begin
  if ClipboardMemo.Count > 0 then
    for lineIndex := 0 to ClipboardMemo.Count-1 do
    begin
      DrawText(ClipboardMemo[lineIndex], mx, my + lineIndex);
    end;
end;

procedure lrectangle(x1, y1, x2, y2: Byte; toArray: Boolean);
var
  mx, my, temp: Byte;
begin
  if x2 > MatrixX - 1 then
    x2 := MatrixX - 1;
  if y2 > MatrixY - 1 then
    y2 := MatrixY - 1;
  if x1 > x2 then
  begin
    temp := x2;
    x2 := x1;
    x1 := temp;
  end;
  if y1 > y2 then
  begin
    temp := y2;
    y2 := y1;
    y1 := temp;
  end;
  if (x2 > x1) and (y2 > y1) then
  begin
    for mx := x1 + 1 to x2 - 1 do
    begin
      MainForm.paintbox1.Canvas.TextOut(mx * extentx, y1 * extenty, '-');
      if toArray then
        matrix[mx, y1] := Ord('-');
    end;
    for mx := x1 + 1 to x2 - 1 do
    begin
      MainForm.paintbox1.Canvas.TextOut(mx * extentx, y2 * extenty, '-');
      if toArray then
        matrix[mx, y2] := Ord('-');
    end;
    for my := y1 + 1 to y2 - 1 do
    begin
      MainForm.paintbox1.Canvas.TextOut(x1 * extentx, my * extenty, '|');
      if toArray then
        matrix[x1, my] := Ord('|');
    end;
    for my := y1 + 1 to y2 - 1 do
    begin
      MainForm.paintbox1.Canvas.TextOut(x2 * extentx, my * extenty, '|');
      if toArray then
        matrix[x2, my] := Ord('|');
    end;
    MainForm.paintbox1.Canvas.TextOut(x1 * extentx, y1 * extenty, '.');
    MainForm.paintbox1.Canvas.TextOut(x1 * extentx, y2 * extenty, '''');
    MainForm.paintbox1.Canvas.TextOut(x2 * extentx, y2 * extenty, '''');
    MainForm.paintbox1.Canvas.TextOut(x2 * extentx, y1 * extenty, '.');
    if toArray then
      matrix[x1, y1] := Ord('.');
    if toArray then
      matrix[x1, y2] := Ord('''');
    if toArray then
      matrix[x2, y2] := Ord('''');
    if toArray then
      matrix[x2, y1] := Ord('.');
  end;
end;

procedure SimpleLinePaint(x1, y1, x2, y2: Byte; linetyp: Byte; const toArray: Boolean);
var
  dx, dy, xystart, xyend, xy: Integer;
  lchar: Char;
  startc, endc: Byte;
begin
  if y1 >= matrixY then
    y1 := MatrixY - 1;
  if y2 >= matrixY then
    y2 := MAtrixY - 1;
  if x1 >= matrixX then
    x1 := MatrixX - 1;
  if x2 >= matrixX then
    x2 := MatrixX - 1;
  dx := x2 - x1;
  dy := y2 - y1;
  if (abs(dy) >= abs(dx)) then
  begin // draw vertical line
    lchar := '|';
    if dy > 0 then
    begin
      xystart := y1;
      xyend := y2;
    end
    else
    begin
      xystart := y2;
      xyend := y1;
    end;
    for xy := xystart + 1 to xyend - 1 do
    begin
      MainForm.paintbox1.Canvas.TextOut(x1 * extentx, xy * extenty, lchar);
      if toArray then
        matrix[x1, xy] := Ord(lchar);
    end;
  end
  else
  begin // draw horizontal line
    lchar := '-';
    if dx > 0 then
    begin
      xystart := x1;
      xyend := x2;
    end
    else
    begin
      xystart := x2;
      xyend := x1;
    end;
    for xy := xystart + 1 to xyend - 1 do
    begin
      MainForm.paintbox1.Canvas.TextOut(xy * extentx, y1 * extenty, lchar);
      if toArray then
        matrix[xy, y1] := Ord(lchar);
    end;
  end;
  // draw start and end char
  if ((lineTyp = 39) and (lchar = '|')) then
  begin
    if dy > 0 then
    begin
      startc := Ord('.');
      endc := Ord('''');
    end
    else
    begin
      startc := Ord('''');
      endc := Ord('.');
    end;
  end
  else
  if lineTyp = 0 then   // normal line
  begin
    startc := Ord(lchar);
    endc := startc;
  end
  else // o or + as start end...
  begin
    startc := lineTyp;
    endc := lineTyp;
  end;
  MainForm.paintbox1.Canvas.TextOut(x1 * extentx, y1 * extenty, chr(startc));
  MainForm.paintbox1.Canvas.TextOut(x2 * extentx, y2 * extenty, chr(endc));
  if toArray then
  begin
    matrix[x1, y1] := startc;
    matrix[x2, y2] := endc;
  end;
end;

procedure DLinePaint(const x1, y1, x2, y2: Byte; const toArray: Boolean);
var
  x, y, xstart, xend: Integer;
  x1p, x2p, y1p, y2p, xp, yp, dxp, dyp, yp_mod: Integer;
  x_save, y_save, yp_sum, x_count: Integer;
  yp_section: Integer;
  ypos: Integer;
  temp: Byte;
  c: Char;
  m: Real;
  m_deg: Integer;
  senkrecht, waagerecht: Boolean;
begin
  x1p := x1 * extentX + extentX div 2;
  x2p := x2 * extentX + extentX div 2;
  y1p := y1 * extentY + ExtentY div 2;
  y2p := y2 * extentY + ExtentY div 2;
  dyp := y1p - y2p;
  dxp := x2p - x1p;
  senkrecht := (x1 = x2);  // vertical line
  waagerecht := (y1 = y2); // horizontal line
  m_deg := 0;
  m := 0;
  if not senkrecht then
  begin
    m := dyp / dxp;
    m_deg := round(arctan(m) * 180 / pi);
  end;
  if x2p > x1p then
  begin
    xstart := x1p;
    xend := x2p;
  end
  else
  begin
    xstart := x2p;
    xend := x1p;
  end;
  x_count := 0;
  yp_sum := 0;
  x_save := x2;
  y_save := y2;
  if (not senkrecht) then
    for xp := Xstart to Xend do
    begin
      yp := round(y1p - (xp - x1p) * m);
      y := yp div extentY;
      x := xp div ExtentX;
      if (x <> x_save) or (y <> y_save) then
      begin
        if x_count > 0 then
          yp_section := round(yp_sum / x_count)
        else
          yp_section := extentY div 2;

        if (x_count > 4) or (m_deg > 60) or (m_deg < -60) then
        begin
          case yp_section of
            1..4: c := '''';
            5..8: c := 'o';
            9..14: c := '.';
            else
              c := ' ';
          end;

          if c = 'o' then
            case m_deg of
              -90.. -70: c := '|';
              -69.. -35: c := '\';
              -34..34: c := '-';
              35..69: c := '/';
              70..90: c := '|';
            end;

          if c = '''' then
            case m_deg of
              -64.. -21: c := '`';
              -20..20: c := '''';
              21..64: c := ansichar($B4)//'´';
            end;

          if c = '.' then
            case m_deg of
              -20..20: c := '_';
              21..64: c := ',';
            end;

          MainForm.paintbox1.Canvas.TextOut(x_save * extentx, y_save * extenty, c);
          if toArray then
            matrix[x_save, y_save] := Ord(c);
        end;

        x_save := x;
        y_save := y;
        yp_sum := 0;
        x_count := 0;
      end;

      yp_sum := yp_sum + round((yp mod extentY) / extentY * 13);
      Inc(x_count);
    end
  else
    SimpleLinePaint(x1, y1, x2, y2, 0, toArray);

  gridraster;
end;

function checkILinematch(const search_dir: Shortint; const x, y, index: Byte; var direction, sechar: Byte): Boolean;
var
  ml_index, temp, d_cell: Byte;
  //match:boolean;
begin
  if (x < MatrixX - 1) and (y < MatrixY - 1) and (x > 0) and (y > 0) and not ((search_dir >= 0) and (search_dir <> IData[index].s_dir)) then
    // AND ((search_dir=-1) or (search_dir=IData[index].s_dir) ) Then

  begin
    Result := True;
    for ml_index := 0 to 8 do
    begin
      temp := IData[index].field[ml_index];
      if temp <> Ord('x') then
      begin
        d_cell := matrix[x - 1 + ml_index mod 3, y - 1 + ml_index div 3];
        if d_cell = 0 then
          d_cell := 32;
        if not (d_cell = temp) then
        begin
          Result := False;
          break;
        end;
      end;
    end;
    if Result = True then
    begin
      direction := IData[index].s_dir;
      sechar := IData[index].s_char;
    end;
  end
  else
    Result := False;
end;

procedure CornerLine(const dir, x1, y1, x2, y2: Byte; const toarray: Boolean);
var
  top, left, temp, startv, endv, corner_char: Byte;
  dy, dx: Shortint;
  p_char: Char;
  //dir 0=horizontal 1=vertikal 2=longest line first
begin
  dx := x2 - x1;
  dy := y2 - y1;
  top := 0;
  left := 0;
  if (dy >= 0) xor not (dir = 1) then
    corner_char := 39
  else
    corner_char := 46; //Corner character
  if dx > 0 then
  begin
    startv := x1;
    endv := x2;
  end
  else
  begin
    startv := x2;
    endv := x1;
  end;
  if dir = 0 then
  begin
    top := y1;
    left := x2;
  end;
  if dir = 1 then
  begin
    top := y2;
    left := x1;
  end;
  if abs(dx) > 1 then
    for temp := startv + 1 to endv - 1 do
    begin // draw horizontal line
      if matrix[temp, top] = 124 then
        p_char := ')'
      else
        p_char := '-';
      MainForm.paintbox1.Canvas.TextOut(temp * extentx, top * extenty, p_char);
      if toArray then
        matrix[temp, top] := Ord(p_char);
    end;
  if dy > 0 then
  begin
    startv := y1;
    endv := y2;
  end
  else
  begin
    startv := y2;
    endv := y1;
  end;
  if abs(dy) > 1 then
    for temp := startv + 1 to endv - 1 do
    begin // draw vertical line
      if matrix[left, temp] = 45 then
        p_char := ')'
      else
        p_char := '|';
      MainForm.paintbox1.Canvas.TextOut(left * extentx, temp * extenty, p_char);
      if toArray then
        matrix[left, temp] := Ord(p_char);
    end;
  // corner char
  if ((dir = 0) and (abs(dy) > 0)) or ((dir = 1) and (abs(dx) > 0)) then  // is there even a corner?
    // If (abs(dx)>0) Then  // is there even a corner?
  begin
    MainForm.paintbox1.Canvas.TextOut(left * extentx, top * extenty, chr(corner_char));
    if toArray then
      matrix[left, top] := corner_char;
  end;
end;

procedure ILinePaint2(const x1, y1, x2, y2: Byte; const toArray: Boolean);
var
  index, se_c, dir, temp: Byte;
  dx, dy, s_dir: Shortint;
begin
  s_dir := 0;
  dir := 0;
  se_c := 32;
  dx := x2 - x1;
  dy := y2 - y1;

  for index := 0 to IDataItemIndex - 1 do
    if checkILinematch(-1, x1, y1, index, dir, se_C) then
      //    If se_C<>32 Then
    begin
      MainForm.paintbox1.Canvas.TextOut(x1 * extentx, y1 * extenty, chr(se_c));
      if toArray then
        matrix[x1, y1] := se_c;
      break;
    end;

  if dir = 2 then  //longest line first
    if abs(dy) > abs(dx) then
      dir := 1
    else
      dir := 0;

  MainForm.SBar.Panels[5].Text := 'Start: D[' + IntToStr(index) + '] car:' + chr(se_c) + ' dir.' + IntToStr(dir);

  if (dir = 0) then
    if (abs(dy) > 0) then
      s_dir := 1
    else
      s_dir := 0;
  if (dir = 1) then
    if (abs(dx) > 0) then
      s_dir := 0
    else
      s_dir := 1;

  for index := 0 to IDataItemIndex - 1 do
    if checkILinematch(s_dir, x2, y2, index, temp, se_C) then
    begin
      MainForm.paintbox1.Canvas.TextOut(x2 * extentx, y2 * extenty, chr(se_c));
      if toArray then
        matrix[x2, y2] := se_c;
      break;
    end;
  MainForm.SBar.Panels[6].Text := 'End: D[' + IntToStr(index) + '] dir:' + IntToStr(s_dir) + ' char:' + chr(se_c);


  CornerLine(dir, x1, y1, x2, y2, toArray);
end;

procedure ILinepaint(const x1, y1, x2, y2: Byte; const toArray: Boolean);
var
  // old MagLine, still present for backwards compatibility
  mx, my, temp, xdiv, ydiv, eckx, ecky, SEcount: Byte;
  startC, endC, eckC: Char;
  startr: 1..2; // start direction 1=up/down  2=right/left
begin
  MainForm.SBar.Panels[5].Text := '';
  Startc := '#';
  Startr := 1;
  eckx := 0;
  ecky := 0;
  EndC := '#';
  Eckc := '%';
  SECount := 0;
  if x2 >= x1 then
    xdiv := x2 - x1
  else
    xdiv := x1 - x2;  //Diffenernz x
  if y2 >= y1 then
    ydiv := y2 - y1
  else
    ydiv := y1 - y2;  //Diffenernz y
  // nothing around it     // checked
  if (matrix[x1 - 1, y1] = 0) and (matrix[x1 + 1, y1] = 0) and (matrix[x1, y1 - 1] = 0) and (matrix[x1, y1 + 1] = 0) then
  begin
    if xdiv > ydiv then
      startr := 2
    else
      startr := 1;
    if startr = 1 then
      StartC := '|'
    else
      StartC := '-';
    MainForm.SBar.Panels[5].Text := 'S:all free';
    Inc(SECount);
  end;
  // o/u=| , l/r free
  if ((matrix[x1, y1 - 1] = Ord('|')) or (matrix[x1, y1 + 1] = Ord('|'))) and (matrix[x1 - 1, y1] = 0) and (matrix[x1 + 1, y1] = 0) then
  begin
    if ydiv > 0 then
    begin
      StartC := '|';
      Startr := 1;
    end;
    if (ydiv = 0) then
    begin
      startr := 2;
      if (matrix[x1, y1 - 1] = Ord('|')) then
        StartC := '''';
      if (matrix[x1, y1 + 1] = Ord('|')) then
        StartC := '.';
    end;
    MainForm.SBar.Panels[5].Text := 'S:o/u,l/r=0';
    Inc(SECount);
  end;
  // oben .
  if (matrix[x1, y1 - 1] = Ord('.')) {AND (matrix[x1,y1+1]=0)} and (matrix[x1 - 1, y1] = 0) and (matrix[x1 + 1, y1] = 0) then
  begin
    if ydiv > 0 then
    begin
      StartC := '|';
      Startr := 1;
    end;
    if (ydiv = 0) then
    begin
      startr := 2;
      StartC := '''';
    end;
    MainForm.SBar.Panels[5].Text := 'S:o.;l/r/u=0';
    Inc(SECount);
  end;
  // unten '
  if (matrix[x1, y1 + 1] = Ord('''')) {AND (matrix[x1,y1-1]=0)} and (matrix[x1 - 1, y1] = 0) and (matrix[x1 + 1, y1] = 0) then
  begin
    if ydiv > 0 then
    begin
      StartC := '|';
      Startr := 1;
    end;
    if (ydiv = 0) then
    begin
      startr := 2;
      StartC := '.';
    end;
    MainForm.SBar.Panels[5].Text := 'S:u'''';l/r/0=0';
    Inc(SECount);
  end;
  // oben -
  if (matrix[x1, y1 - 1] = Ord('-')) and (matrix[x1, y1 + 1] = 0) and (matrix[x1 - 1, y1] = 0) and (matrix[x1 + 1, y1] = 0) then
  begin
    if ydiv > 0 then
    begin
      StartC := '|';
      Startr := 1;
    end;
    if (ydiv = 0) then
    begin
      startr := 2;
      StartC := '-';
    end;
    MainForm.SBar.Panels[5].Text := 'S:o-;l/r/u=0';
    Inc(SECount);
  end;
  // unten -
  if (matrix[x1, y1 + 1] = Ord('-')) and (matrix[x1, y1 - 1] = 0) and (matrix[x1 - 1, y1] = 0) and (matrix[x1 + 1, y1] = 0) then
  begin
    if ydiv > 0 then
    begin
      StartC := '|';
      Startr := 1;
    end;
    if (ydiv = 0) then
    begin
      startr := 2;
      StartC := '-';
    end;
    MainForm.SBar.Panels[5].Text := 'S:u-;l/r/u=0';
    Inc(SECount);
  end;
  // l/r=- , o/u free
  if ((matrix[x1 - 1, y1] = Ord('-')) or (matrix[x1 + 1, y1] = Ord('-'))) and (matrix[x1, y1 - 1] = 0) and (matrix[x1, y1 + 1] = 0) then
  begin
    if xdiv > 0 then
    begin
      StartC := '-';
      Startr := 2;
    end;
    if (xdiv = 0) then
    begin
      startr := 1;
      if y2 > y1 then
        StartC := '.';
      if y2 < y1 then
        StartC := '''';
    end;
    MainForm.SBar.Panels[5].Text := 'S:l/r,o/u=0';
    Inc(SECount);
  end;
  // links und recht - , oben kein |
  if (matrix[x1 - 1, y1] = Ord('-')) and (matrix[x1 + 1, y1] = Ord('-'))
  {AND NOT (matrix[x1,y1-1]=ord('|'))} then
  begin
    Startc := 'o';
    startr := 1; // up/down
    MainForm.SBar.Panels[5].Text := 'left and right -, top no |';
    Inc(SECount);
  end;
  // top and bottom |, left no -
  if (matrix[x1, y1 - 1] = Ord('|')) and (matrix[x1, y1 + 1] = Ord('|'))
  {AND NOT (matrix[x1,y1-1]=ord('|'))} then
  begin
    Startc := 'o';
    startr := 2; // up/down
    MainForm.SBar.Panels[5].Text := 'top and bottom |, left no -';
    Inc(SECount);
  end;
  // left or right o
  if (matrix[x1 - 1, y1] = Ord('o')) or (matrix[x1 + 1, y1] = Ord('o')) then
  begin
    startr := 2;
    StartC := '-';
    MainForm.SBar.Panels[5].Text := 'S:lVr=o;';
    Inc(SECount);
  end;
  // top or bottom o
  if (matrix[x1, y1 - 1] = Ord('o')) or (matrix[x1, y1 + 1] = Ord('o')) then
  begin
    startr := 1;
    StartC := '|';
    MainForm.SBar.Panels[5].Text := 'S:oVu=o;';
    Inc(SECount);
  end;

  // End Char
  // nothing around it
  if (matrix[x2 - 1, y2] = 0) and (matrix[x2 + 1, y2] = 0) and (matrix[x2, y2 - 1] = 0) and (matrix[x2, y2 + 1] = 0) then
  begin
    if startr = 1 then  // start direction up/down
    begin
      if (x1 = x2) then
        EndC := '|'
      else
        EndC := '-';
    end;
    if startr = 2 then  // start direction left/right
    begin
      if (y1 = y2) then
        EndC := '-'
      else
        EndC := '|';
    end;
    MainForm.SBar.Panels[5].Text := MainForm.SBar.Panels[5].Text + 'E:all free';
    Inc(SECount);
  end;
  // from top or bottom
  if ((matrix[x2, y2 - 1] = Ord('|')) or (matrix[x2, y2 + 1] = Ord('|'))) {AND (matrix[x2-1,y2]=0) AND (matrix[x2+1,y2]=0)} then
  begin
    if StartR = 1 then
      if x1 = x2 then
        EndC := '|'
      else
        EndC := 'o';
    if startr = 2 then
      if (y1 = y2) then
        EndC := 'o'
      else
        EndC := '|';
    MainForm.SBar.Panels[5].Text := MainForm.SBar.Panels[5].Text + 'E:o/u';
    Inc(SECount);
  end;
  // from left or right
  if ((matrix[x2 - 1, y2] = Ord('-')) or (matrix[x2 + 1, y2] = Ord('-'))) and (matrix[x2, y2 - 1] = 0) and (matrix[x2, y2 + 1] = 0) then
  begin
    if StartR = 1 then
      if x1 = x2 then
      begin
        if y1 < y2 then
          EndC := '''';
        if y1 > y2 then
          Endc := '.';
      end
      else
        EndC := '-';
    if startr = 2 then
      if (y1 <> y2) then
      begin
        if y1 < y2 then
          EndC := '''';
        if y1 > y2 then
          Endc := '.';
      end
      else
        EndC := '-';
    Inc(SECount);
    MainForm.SBar.Panels[5].Text := MainForm.SBar.Panels[5].Text + 'END:l/r';
  end;
  // left AND right -
  if (matrix[x2 - 1, y2] = Ord('-')) and (matrix[x2 + 1, y2] = Ord('-')) then
  begin
    if ((StartR = 1) and (x1 = x2)) or ((StartR = 2) and (y1 <> y2)) then
      EndC := 'o';
    Inc(SECount);
  end;

  // generally, if EndC is still #
  if Endc = '#' then
  begin
    if StartR = 1 then
      if x1 = x2 then
        EndC := '|'
      else
        EndC := '-';
    if StartR = 2 then
      if (y1 <> y2) then
        EndC := '|'
      else
        EndC := '-';
  end;
  // generally, if StartC is still #
  if Startc = '#' then
  begin
    if StartR = 1 then
      StartC := '|';
    if StartR = 2 then
      StartC := '-';
  end;


  // draw line
  if (startr = 1) then
  begin
    mx := x1;
    if y2 > y1 then
      EckC := ''''
    else
      EckC := '.';
    if y2 > y1 then
      for my := y1 + 1 to y2 - 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '|');
        if toArray then
          matrix[mx, my] := Ord('|');
      end;
    if y1 > y2 then
      for my := y1 - 1 downto y2 + 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '|');
        if toArray then
          matrix[mx, my] := Ord('|');
      end;
    my := y2;
    if x2 > x1 then
      for mx := x1 + 1 to x2 - 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '-');
        if toArray then
          matrix[mx, my] := Ord('-');
      end;
    if x1 > x2 then
      for mx := x1 - 1 downto x2 + 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '-');
        if toArray then
          matrix[mx, my] := Ord('-');
      end;
    ecky := y2;
    eckx := x1;
  end;
  if (startr = 2) then
  begin
    my := y1;
    if y2 < y1 then
      EckC := ''''
    else
      EckC := '.';
    if x2 > x1 then
      for mx := x1 + 1 to x2 - 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '-');
        if toArray then
          matrix[mx, my] := Ord('-');
      end;
    if x1 > x2 then
      for mx := x1 - 1 downto x2 + 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '-');
        if toArray then
          matrix[mx, my] := Ord('-');
      end;
    mx := x2;
    if y2 > y1 then
      for my := y1 + 1 to y2 - 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '|');
        if toArray then
          matrix[mx, my] := Ord('|');
      end;
    if y1 > y2 then
      for my := y1 - 1 downto y2 + 1 do
      begin
        MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, '|');
        if toArray then
          matrix[mx, my] := Ord('|');
      end;
    ecky := y1;
    eckx := x2;
  end;

  //  showmessage(startc);
  // MainForm.paintbox1.Canvas.TextOut(1*extentx,1*extenty,startc);   // as test
  MainForm.SBar.Panels[5].Text := MainForm.SBar.Panels[5].Text + ' ' + IntToStr(SECount);
  MainForm.paintbox1.Canvas.TextOut(eckx * extentx, ecky * extenty, eckC);
  MainForm.paintbox1.Canvas.TextOut(x1 * extentx, y1 * extenty, startc);
  MainForm.paintbox1.Canvas.TextOut(x2 * extentx, y2 * extenty, endc);
  if toArray then
    matrix[eckx, ecky] := Ord(eckC);
  if toArray then
    matrix[x1, y1] := Ord(StartC);
  if toArray then
    matrix[x2, y2] := Ord(EndC);
  MainForm.SBar.Panels[4].Text := IntToStr(x1) + ',' + IntToStr(y1) + ',' + IntToStr(x2) + ',' + IntToStr(y2);
end;

procedure comppaint(x, y: Byte; toArray: Boolean);
var
  mx, my, temp, right, bottom: Byte;
begin
  if (mouseX >= 0) and (mouseX < matrixx) and (mouseY >= 0) and (mouseY < matrixy) then
  begin
    right := mouseX + compx - 1;
    bottom := mouseY + compy - 1;
    if right >= matrixX then
      right := MatrixX - 1;
    if bottom >= matrixY then
      bottom := MatrixY - 1;
    for mx := mouseX to right do
      for my := mouseY to bottom do
      begin
        temp := tempcomp[mx - mouseX, my - mouseY];
        if temp > 0 then
          MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, chr(temp));
        if toArray and (temp > 0) and (mx < MatrixX) and (my < MatrixY) then
          matrix[mx, my] := temp;
      end;
  end;
end;

procedure ApplySelectionCommand;
var
  mlindex: Byte;
  memocomp, memoori, mx, my, mx2, my2: Byte;
  mirroredChar: Char;
  compfound, linefound, textfound, charfound, rectfound, found, p1inRect, p2inRect: Boolean;
  mline, Text, linetyp: shortstring;
  moveVektorX, moveVektorY: Integer;
begin
  moveVektorX := selectbox.targetX - selectbox.Left;
  moveVektorY := selectbox.TargetY - selectbox.Top;
  if commandF.memo2.Lines.Count > 0 then
    for mlindex := commandF.memo2.Lines.Count - 1 downto 0 do
    begin
      memocomp := 0;
      linefound := False;
      rectfound := False;
      compfound := False;
      textfound := False;
      charfound := False;
      mx2 := 0;
      my2 := 0;
      mline := commandF.memo2.Lines[mlindex];
      if copy(mline, 1, 5) = 'comp:' then
      begin
        compfound := True;
        getcompdata(mline, memocomp, memoori, mx, my, mirroredChar);
      end;
      if (copy(mline, 1, 5) = 'line:') or (copy(mline, 1, 5) = 'MagL:') or (copy(mline, 1, 5) = 'DirL:') then
      begin
        Linefound := True;
        linetyp := copy(mline, 1, 5);
        getlinedata(mline, memocomp, mx, my, mx2, my2);
      end;
      if (copy(mline, 1, 5) = 'rect:') then
      begin
        RectFound := True;
        linetyp := copy(mline, 1, 5);
        getlinedata(mline, memocomp, mx, my, mx2, my2);
      end;
      if copy(mline, 1, 5) = 'text:' then
      begin
        textfound := True;
        gettextdata(mline, Text, mx, my);
      end;
      if copy(mline, 1, 5) = 'char:' then
      begin
        charfound := True;
        getchardata(mline, memocomp, mx, my);
      end;

      found := (linefound or rectfound or compfound or textfound or charfound);
      p1inRect := (mx >= selectbox.Left) and (mx <= selectbox.Right) and (my >= selectbox.Top) and (my <= selectbox.Bottom);
      p2inRect := (mx2 >= selectbox.Left) and (mx2 <= selectbox.Right) and (my2 >= selectbox.Top) and (my2 <= selectbox.Bottom);
      if found and (p1inRect or p2inRect) then    // comp, text, line found in selectbox
      begin
        if p1inRect then
        begin
          mx := mx + moveVektorX;
          my := my + MoveVektorY;
        end;
        if p2inRect then
        begin
          mx2 := mx2 + moveVektorX;
          my2 := my2 + MoveVektorY;
        end;

        if selectbox.mode = 3 then //delete;
          commandF.memo2.Lines.Delete(mlindex);
        if (selectbox.mode = 1) or (selectbox.mode = 2) then // move or copy
        begin
          //If selectbox.mode=1 Then // move, delete existing symbols
          // commandF.memo2.Lines.Delete(mlindex);
          if compfound then
            mline := ('comp:' + IntToStr(memocomp) + ',' + IntToStr(memoori) + ',' +
              IntToStr(mx) + ',' + IntToStr(my) + ',' + mirroredChar + ',' + MainForm.Listbox1.Items[memocomp - 1]); // comp[showcomp,showori,x,y]
          if linefound then
            mline := (linetyp + IntToStr(memocomp) + ',' + IntToStr(mx) + ',' + IntToStr(my) + ',' + IntToStr(mx2) + ',' + IntToStr(my2));
          if rectfound then
            mline := ('rect:' + IntToStr(memocomp) + ',' + IntToStr(mx) + ',' + IntToStr(my) + ',' + IntToStr(mx2) + ',' + IntToStr(my2));
          if textfound then
            mline := (copy(mline, 1, 5) + Text + ',' + IntToStr(mx) + ',' + IntToStr(my));
          if charfound then
            mline := ('char:' + IntToStr(memocomp) + ',' + IntToStr(mx) + ',' + IntToStr(my));
          if selectbox.mode = 1 then   //move
            commandF.Memo2.Lines[mlindex] := mline
          else                    //copy
            commandF.Memo2.Lines.Add(mline);
        end;
      end;
    end;
  MainForm.Redraw1Click(SelectForm);
  mainForm.selectBClick(MainForm);
end;

procedure proceedselection;
var
  x, y: Byte;
begin
  if selectbox.rect_coord and (selectbox.mode = 3) then //delete
    ApplySelectionCommand;
  if (selectbox.rect_coord) and (not selectbox.target_coord) then
  begin
    if (selectbox.mode = 1) then // move
    begin
      copyselectbox;
      for x := selectbox.Left to selectbox.Right do
        for y := selectbox.Top to selectbox.Bottom do
          matrix[x, y] := 0;
      MatrixRectRefresh(selectbox.left, selectbox.top, selectbox.right, selectbox.bottom);
    end;
    if selectbox.mode = 2 then // copy
    begin
      copyselectbox;
      mboxrefresh;
    end;
  end;
  if selectbox.rect_coord and selectbox.target_coord // start and target defined
  then
    ApplySelectionCommand;
end;

procedure circuitscan(x, y: Byte; Sender: TObject);
var
  mlindex: Integer;
  memocomp, memoori, mx, my, mx2, my2: Byte;
  modalindex, scan, delindex: Integer;
  mirroredChar: Char;
  found, morefound, compfound, linefound, textfound: Boolean;
  LBline, mline, Text: shortstring;
begin
  found := False;
  morefound := False;
  ScanResultForm.LB.Clear;
  modalindex := 0;
  MainForm.paintbox1.Canvas.font.Color := clred;
  if commandF.memo2.Lines.Count > 0 then
    for mlindex := 0 to commandF.memo2.Lines.Count - 1 do
    begin
      memocomp := 0;
      linefound := False;
      compfound := False;
      textfound := False;
      mline := commandF.memo2.Lines[mlindex];
      if copy(mline, 1, 5) = 'comp:' then
      begin
        compfound := True;
        getcompdata(mline, memocomp, memoori, mx, my, mirroredChar);
      end;
      if copy(mline, 1, 5) = 'line:' then
      begin
        Linefound := True;
        getlinedata(mline, memocomp, mx, my, mx2, my2);
      end;
      if copy(mline, 1, 5) = 'text:' then
      begin
        textfound := True;
        gettextdata(mline, Text, mx, my);
      end;
      MainForm.paintbox1.Canvas.TextOut(mx * extentx, my * extenty, 'x');
      if (mx = x) and (my = y) and (compfound or linefound or textfound) then
      begin
        if compfound then
          ScanResultForm.LB.Items.add('Item:' + IntToStr(mlindex) + ': ' + MainForm.listbox1.items[memocomp - 1]);
        if Linefound then
          ScanResultForm.LB.Items.add('Line:' + IntToStr(mlindex) + ': ' + chr(memocomp));
        if textfound then
          ScanResultForm.LB.Items.add('text:' + IntToStr(mlindex) + ': ' + Text);
        if found = True then
          morefound := True;    // multiple overlapping found
        found := True;
        //showmessage(inttostr(memocomp)+' found');

      end;
    end;

  if morefound and (ScanResultForm.ShowModal = mrOk) then
    modalindex := ScanResultForm.LB.ItemIndex;
  if found and not morefound then
    modalindex := 0;

  MainForm.paintbox1.Canvas.font.Color := clblack;
  if found or morefound then
  begin
    // showmessage(inttostr(modalindex));
    LBline := ScanResultForm.LB.items[modalindex];
    compfound := (copy(LBLine, 1, 4) = 'Item');
    linefound := (copy(LBLine, 1, 4) = 'Line');
    textfound := (copy(LBLine, 1, 4) = 'text');
    scan := 6;
    while (LBline[scan] <> ':') do
      Inc(scan);
    delindex := StrToInt(copy(LBLine, 6, scan - 6));

    if compfound then
      getcompdata(commandF.memo2.Lines[delindex], memocomp, memoori, mx, my, mirroredChar);
    if linefound then
      getlinedata(commandF.memo2.Lines[delindex], memocomp, mx, my, mx2, my2);
    if textfound then
      gettextdata(commandF.memo2.Lines[delindex], Text, mx, my);

    commandF.memo2.Lines.Delete(delindex);
    MainForm.Redraw1Click(Sender);

    if compfound then
    begin
      MainForm.ListBox1.ItemIndex := memocomp - 1;
      showori := memoori;
      MainForm.ListBox1Click(Sender);
      if mirroredChar = 's' then
        mirrored := True;
    end;
    if linefound then      // select the original line again
    begin
      case memocomp of
        0: mainform.lb1.Click;
        111: mainform.lb2.Click;
        43: mainform.lb3.Click;
      end;
    end;
    if textfound then
    begin
      MainForm.textedit.Text := Text;
      mainForm.TextModeBClick(Sender);
    end;
  end;
end;

procedure TmainForm.PaintBox1MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  mx, my: Byte;
  lineIndex: Byte;
  mirroredChar: Char;
  ClipboardMemo: TStringList;
begin
  if (x >= 0) and (y >= 0) and (x < PaintBox1.Width) and (y < PaintBox1.Height) then
  begin
    edited := True;
    mouseX := trunc(x / extentx);
    mouseY := trunc(y / extenty);
    if mouseX > matrixX - 1 then
      mouseX := matrixX - 1;
    if mouseY > matrixY - 1 then
      mouseY := matrixy - 1;
    if editmode then
    begin
      // overwrite old edit cursor position
      PlaceEditorText;
      MatrixRectRefresh(Text_Editor.x, Text_Editor.y, Text_Editor.x, Text_Editor.y);
      Text_Editor.x := mouseX;
      Text_Editor.Y := mouseY;
      Text_Editor.left := mouseX;
    end;
    if rectmode and (button = mbright) then
    begin
      Redraw1Click(Sender);
      rectFirstPoint := True;
    end;
    if ((ILine or Dline or NLine) and (button = mbright)) then
    begin
      //Redraw1Click(sender);
      modeChangeRefresh;
      //MatrixRefresh;
      firstPoint1 := True;
      secondPoint1 := False;
    end;
    if compmode and (button = mbright) then
    begin
      mainForm.srClick(Sender);
      MainForm.PaintBox1MouseMove(MainForm, [], mouseX * extentx, mouseY * extenty);
    end;
    if button = mbleft then
    begin
      if compmode and (mouseX < MatrixX) and (mouseY < Matrixy) then
      begin
        if mirrored then
          mirroredChar := 's'
        else
          mirroredChar := 'n';
        comppaint(mouseX, mouseY, True);
        commandF.memo2.Lines.Add('comp:' + IntToStr(showcomp) + ',' + IntToStr(showori) + ',' +
          IntToStr(mouseX) + ',' + IntToStr(mouseY) + ',' + mirroredChar + ',' + Listbox1.Items[showcomp - 1]); // comp[showcomp,showori,x,y]
        gridrasterrect(mouseX, mouseY, mouseX + compx, mouseY + compy);
      end;
      if charmode then
      begin
        matrix[mouseX, mouseY] := TempChar;
        commandF.memo2.Lines.Add('char:' + IntToStr(tempchar) + ',' + IntToStr(mouseX) + ',' + IntToStr(mouseY));
      end;
      if textmode and (mouseX + length(tempText) < MatrixX) then
      begin
        for mx := mouseX to mouseX + length(tempText) - 1 do
          matrix[mx, mouseY] := Ord(tempText[mx - mouseX + 1]);
        commandF.memo2.Lines.Add('text:' + tempText + ',' + IntToStr(mouseX) + ',' + IntToStr(mouseY));
      end;

      if insertROW then
      begin
        for mx := 0 to matrixx - 1 do
        begin
          for my := matrixY - 1 downto mouseY + 1 do
            matrix[mx, my] := matrix[mx, my - 1];
          matrix[mx, mouseY] := 0;
        end;
        commandF.memo2.Lines.Add('IROW:' + IntToStr(mouseY));
        MatrixRectRefresh(0, mouseY, MatrixX - 1, MatrixY - 1);
      end;
      if deleteROW then
      begin
        for mx := 0 to matrixx - 1 do
        begin
          for my := mouseY to matrixY - 2 do
            matrix[mx, my] := matrix[mx, my + 1];
          matrix[mx, matrixY - 1] := 0;
        end;
        commandF.memo2.Lines.Add('DROW:' + IntToStr(mouseY));
        MatrixRectRefresh(0, mouseY, MatrixX - 1, MatrixY - 1);
      end;
      if insertCOL then
      begin
        for my := 0 to matrixY - 1 do
        begin
          for mx := matrixX - 1 downto mouseX + 1 do
            matrix[mx, my] := matrix[mx - 1, my];
          matrix[mouseX, my] := 0;
        end;
        commandF.memo2.Lines.Add('ICOL:' + IntToStr(mouseX));
        MatrixRectRefresh(mouseX, 0, MatrixX - 1, MatrixY - 1);
      end;
      if deleteCOL then
      begin
        for my := 0 to matrixY - 1 do
        begin
          for mx := mouseX to matrixX - 2 do
            matrix[mx, my] := matrix[mx + 1, my];
          matrix[matrixX - 1, my] := 0;
        end;
        commandF.memo2.Lines.Add('DCOL:' + IntToStr(mouseX));
        //MatrixRefresh;
        MatrixRectRefresh(mouseX, 0, MatrixX - 1, MatrixY - 1);
      end;
      if insertROW or deleteROW or insertCOL or deleteCOL then
        MainForm.PaintBox1MouseMove(MainForm, [], mouseX * extentx, mouseY * extenty);
      if MoveMode then
        circuitscan(mouseX, mouseY, Sender);
      if rectmode then
      begin
        if rectFirstPoint then
        begin
          rectx := mouseX;
          recty := mouseY;
          rectFirstPoint := False;
        end
        else
        begin
          commandF.memo2.Lines.Add('rect:0,' + IntToStr(rectx) + ',' + IntToStr(recty) + ',' + IntToStr(mouseX) + ',' + IntToStr(mouseY));
          lrectangle(rectx, recty, mouseX, mouseY, True);
          rectFirstPoint := True;
        end;
      end;
      if Selectmode then
      begin
        if rectFirstPoint then
        begin
          rectx := mouseX;
          recty := mouseY;
          rectFirstPoint := False;
        end
        else
        begin
          //rectmode:=false;
          if not selectbox.rect_coord then
          begin
            if (rectx < mouseX) then
            begin
              selectbox.Left := rectx;
              selectbox.Right := mouseX;
            end
            else
            begin
              selectbox.Left := mouseX;
              selectbox.Right := rectx;
            end;
            if (recty < mouseY) then
            begin
              selectbox.Top := recty;
              selectbox.Bottom := mouseY;
            end
            else
            begin
              selectbox.Top := mouseY;
              selectbox.Bottom := recty;
            end;
            selectbox.rect_coord := True;
            selectbox.mode := SelectForm.showmodal;
            if Selectbox.mode = 4 then
            begin
              MatrixRefresh;
              MainForm.selectBClick(Sender);
            end;
          end
          else
          begin
            Selectbox.TargetX := mouseX;
            Selectbox.TargetY := mouseY;
            Selectbox.Target_coord := True;
          end;
          proceedselection;
        end;
      end;

      if (Iline or Dline or NLine) then
      begin
        if firstPoint1 then
        begin
          linex1 := mouseX;
          liney1 := mouseY;
          firstPoint1 := False;
        end
        else
        begin
          firstPoint1 := True;
          secondPoint1 := False;
          if Iline then
          begin
            //ILinepaint(linex1,liney1,mouseX,mouseY,True);
            // removed due to ilinepaint2
            ILinepaint2(linex1, liney1, mouseX, mouseY, True);
            commandF.memo2.Lines.Add('MagL:1,' + IntToStr(linex1) + ',' + IntToStr(liney1) + ',' + IntToStr(mouseX) + ',' + IntToStr(mouseY));
          end;
          if Dline then
          begin
            DLinePaint(linex1, liney1, mouseX, mouseY, True);
            commandF.memo2.Lines.Add('DirL:0,' + IntToStr(linex1) + ',' + IntToStr(liney1) + ',' + IntToStr(mouseX) + ',' + IntToStr(mouseY));
          end;
          if NLine then
          begin
            SimpleLinePaint(linex1, liney1, mouseX, mouseY, normalLineChar, True);
            commandF.memo2.Lines.Add('line:' + IntToStr(normalLineChar) + ',' + IntToStr(linex1) + ',' + IntToStr(liney1) + ',' + IntToStr(mouseX) + ',' + IntToStr(mouseY));
          end;
        end;
      end;
      if pastemode and not selectmode then
      begin
        ClipboardMemo := TStringList.Create;
        try
          if ClipboardMemo.Count > 0 then
          for lineIndex := 0 to ClipboardMemo.Count - 1 do
          begin
            tempText := ClipboardMemo[lineIndex];
            if length(tempText) > 0 then
            begin
              for mx := mouseX to mouseX + length(tempText) - 1 do
                if (mx < MatrixX) and (mouseY + lineIndex < MatrixY) then
                  if not ((selectbox.transparent) and (tempText[mx - mouseX + 1] = chr(32))) then
                    matrix[mx, mouseY + lineIndex] := Ord(tempText[mx - mouseX + 1]);
              commandF.memo2.Lines.Add('text:' + tempText + ',' + IntToStr(mouseX) + ',' + IntToStr(mouseY + lineIndex));
            end;
          end;

        finally
          FreeAndNil(ClipboardMemo);
        end;
      end;
    end;
  end;
end;

function getPickPoints(const buffer: String; var index: Byte; var X, Y, XM, YM: Shortint): Boolean;
  // for the IMPORT from LTSpice
begin
  index := 0;
  while ((buffer[index] <> '>') and (index < 30)) do
    Inc(index);
  if length(buffer) = (index + 9) then
  begin
    X := StrToInt(copy(buffer, index + 1, 2));
    Y := StrToInt(copy(buffer, index + 3, 2));
    XM := StrToInt(copy(buffer, index + 6, 2));
    YM := StrToInt(copy(buffer, index + 8, 2));
    Result := True;
  end
  else
    Result := False;
end;

function CheckEraser(const buffer: String): Boolean;
begin
  Result := ((pos('Eraser', buffer) > 0) or (pos('Viskelوder', buffer) > 0) or (pos('Radierer', buffer) > 0));
end;

procedure LoadIData;
var
  datafile: TextFile;
  filename: shortstring;
  buffer: String;
  index, ml_index: Byte;
begin
  filename := ExtractFilePath(ParamStr(0)) + 'autoline.ini';
  if not FileExists(filename) then
  begin
    ShowMessage('Missing file in directory: ' + chr(13) + 'Missing file path:' + chr(13) + ExtractFilePath(ParamStr(0)) + chr(13) + 'Data for autoline not found...');
  end;
  if FileExists(filename) then
  begin
    fillchar(Idata, sizeof(IData), #0);
    Assignfile(datafile, filename);
    reset(datafile);
    index := 0;
    IDataItemIndex := 0;
    repeat
      readln(datafile, buffer);
      if length(buffer) = 11 then
      begin
        for ml_index := 0 to 8 do
          IData[index].field[ml_index] := Ord(buffer[ml_index + 1]);
        IData[index].s_dir := StrToInt(buffer[10]);
        IData[index].s_char := Ord(buffer[11]);
        Inc(index);
      end;
    until EOF(datafile) or (index = IDataMAXItems);    // max entries
    IDataItemIndex := index;
    closefile(datafile);
  end;
end;

procedure TmainForm.comploadClick(Sender: TObject);
var
  BIB: TextFile;
  filename: shortstring;
  buffer: String;
  x, y: Integer; // counter for grid
  listindex: Integer;
  compindex, ori, len: Byte; //orientation
  CompNameEndIndex, temp: Byte;
  firstPickPoint: Boolean;
begin
  // fillchar(comp,sizeof(comp),#0);
  for listindex := 0 to (PickPointList.Count - 1) do
  begin
    PickPoints := PickPointList.Items[listindex];
    Dispose(PickPoints);
  end;
  Listbox1.Clear;
  filename := ExtractFilePath(ParamStr(0)) + 'component' + IntToStr(language) + '.ini';
  if not FileExists(filename) then
  begin
    ShowMessage('Missing file in directory: ' + chr(13) + 'Missing file path:' + chr(13) + ExtractFilePath(ParamStr(0)) + chr(13) + 'Symbol file not found...' + chr(13) + 'Symbolfile component' + IntToStr(language) + '.ini not found...' + chr(13) + 'Language English loaded as default');
    language := 2; // use English as standard language
    filename := ExtractFilePath(ParamStr(0)) + 'component' + IntToStr(language) + '.ini';
  end;
  if FileExists(filename) then
  begin
    Assignfile(bib, filename);
    reset(bib);
    compindex := 0;
    repeat
      readln(bib, buffer);
      new(PickPoints);
      for temp := 0 to 3 do
      begin
        PickPoints^[temp].X := 0;
        PickPoints^[temp].Y := 0;
        PickPoints^[temp].XM := 0;
        PickPoints^[temp].YM := 0;
      end;
      firstPickPoint := getPickPoints(buffer, CompNameEndIndex, PickPoints^[0].X, PickPoints^[0].Y, PickPoints^[0].XM, PickPoints^[0].YM);
      //if not FirstPickPoint Then dispose(PickPoints);
      listbox1.Items.Add(copy(buffer, 2, CompNameEndIndex - 2));  // cut off brackets <...>
      //showmessage(copy(buffer,charindex+1,2)+'    length'+inttostr(length(buffer))+'    charindex'+inttostr(charindex));

      if CheckEraser(buffer) then
        eraser := compindex + 1;

      if copy(buffer, 1, 1) = '<' then
      begin
        Inc(compindex);
        y := 0;
        ori := 1;
        repeat
          readln(bib, buffer);
          if copy(buffer, 0, 3) = '<R>' then
          begin
            Inc(ori);
            //if not getPickPoints(buffer,CompNameEndIndex,PickPoints^[ori-1].X,PickPoints^[ori-1].Y)
            // then showmessage('can''t find PickPoint for orientation '+inttostr(ori));
            if firstpickpoint then
              if not getPickPoints(buffer, CompNameEndIndex, PickPoints^[ori - 1].X, PickPoints^[ori - 1].Y, PickPoints^[ori - 1].XM, PickPoints^[ori - 1].YM) then
                ShowMessage('can''t find PickPoint for orientation ' + IntToStr(ori));
            //getPickPoints(buffer,CompNameEndIndex,PickPoints^[ori-1].X,PickPoints^[ori-1].Y)
            y := 0;
          end
          else
          if not (copy(buffer, 0, 3) = '</>') then
          begin
            len := length(buffer);
            if len > 0 then
              for x := 0 to len - 1 do
              begin
                if x >= 8 then
                  break;
                Comp[compindex, ori, x, y] := Ord(buffer[x + 1]);
              end;
            Inc(y);
          end;
        until ((copy(buffer, 0, 3) = '</>') or EOF(bib));
        PickPointList.Add(PickPoints);

      end;
    until EOF(bib);
    closefile(bib);
  end
  else // also no English component1.ini found
  begin
    ShowMessage('Missing file in directory: ' + chr(13) + 'Missing file path:' + chr(13) + ExtractFilePath(ParamStr(0)) + chr(13) + 'Symbol file component1.ini not found...' + chr(13) + 'File component1.ini not found...' + chr(13) + 'Program will close. Program terminates.');
    halt;
  end;
  listbox1.ItemIndex := 0; // set pointer to resistor
  listbox1click(Sender);
end;

function bigger(a, b: Byte): Byte;
begin
  if a > b then
    Result := a
  else
    Result := b;
end;

function smaller(a, b: Byte): Byte;
begin
  if a < b then
    Result := a
  else
    Result := b;
end;

procedure TmainForm.PaintBox1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  refreshbox: TRect;
begin
  mouseX := X div extentx;
  mouseY := Y div extentY;
  if ((mouseX >= 0) and (mouseY >= 0) and (mouseX < MatrixX) and (mouseY < MatrixY)) then
  begin
    sbar.Panels[0].Text := 'x:' + IntToStr(mouseX);
    sbar.Panels[1].Text := 'y:' + IntToStr(mouseY);

    if mouseX < mouseXSave then
    begin
      refreshbox.Left := mouseX;
      refreshbox.Right := mouseXSave + compx;
    end
    else
    begin
      refreshbox.Left := mouseXSave;
      refreshbox.Right := mouseX + compx;
    end;
    if mouseY < mouseYSave then
    begin
      refreshbox.top := mouseY;
      refreshbox.bottom := mouseYSave + compy;
    end
    else
    begin
      refreshbox.top := mouseYSave;
      refreshbox.bottom := mouseY + compy;
    end;
    // If (mouseX>mouseXSave+1) or (mouseX<mouseXSave-1) or (mouseY>mouseYSave+1) or (mouseY<mouseYSave-1)
    //   then gridraster;
    if (mouseX <> mouseXSave) or (mouseY <> mouseYSave) or (Sender = MainForm) then
    begin
      if compmode then
      begin
        MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave + compx - 1, mouseYSave + compy - 1);
        comppaint(mouseX, mouseY, False);
        gridrasterrect(refreshbox.left, refreshbox.top, refreshbox.right, refreshbox.bottom);
      end;
      if charmode then
      begin
        MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave + 1, mouseYSave + 1);
        paintbox1.Canvas.TextOut(mouseX * extentx, mouseY * extenty, chr(tempchar));
      end;
      if textmode then
      begin
        MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave + length(tempText), mouseYSave);
        DrawText(tempText, mouseX, mouseY);
      end;
      if insertROW or deleteROW then
      begin
        gridrasterrect(0, mouseYSave, matrixX - 1, mouseYSave);
        if insertrow then
          paintbox1.Canvas.pen.Color := clgreen
        else
          paintbox1.Canvas.pen.Color := clred;
        paintbox1.Canvas.MoveTo(1, mouseY * extenty);
        paintbox1.Canvas.LineTo(matrixx * extentx, mouseY * extenty);
        paintbox1.Canvas.MoveTo(1, (mouseY + 1) * extenty);
        paintbox1.Canvas.LineTo(matrixx * extentx, (mouseY + 1) * extenty);
        paintbox1.Canvas.pen.Color := clblack;
      end;
      if insertCOL or deleteCOL then
      begin
        gridrasterrect(mouseXSave, 0, mouseXSave, MatrixY - 1);
        if insertCOL then
          paintbox1.Canvas.pen.Color := clgreen
        else
          paintbox1.Canvas.pen.Color := clred;
        paintbox1.Canvas.MoveTo(mouseX * extentx, 1);
        paintbox1.Canvas.LineTo(mouseX * extentX, matrixY * extentY);
        paintbox1.Canvas.MoveTo((mouseX + 1) * extentX, 1);
        paintbox1.Canvas.LineTo((mouseX + 1) * extentX, matrixY * extentY);
        paintbox1.Canvas.pen.Color := clblack;
      end;
      if rectmode and (not rectFirstPoint) then
      begin
        // overwrite rect, each side individually
        mboxrefresh;
        lrectangle(rectx, recty, mouseX, mouseY, False);
        //gridraster;
      end;
      if (selectmode and not rectFirstPoint and not selectbox.rect_coord) then
      begin
        // overwrite rect, each side individually
        mboxrefresh;
        MainForm.paintbox1.Canvas.font.Color := clgreen;
        lrectangle(rectx, recty, mouseX, mouseY, False);
        MainForm.paintbox1.Canvas.font.Color := clblack;
        //gridraster;
      end;
      if NLine and not firstPoint1 then
      begin
        MatrixRectRefresh(0, mouseYSave, matrixX, mouseYSave);
        MatrixRectRefresh(mouseXSave, 0, mouseXSave, matrixY);
        MatrixRectRefresh(0, liney1, matrixX, liney1);
        MatrixRectRefresh(linex1, 0, linex1, matrixY);

        SimpleLinePaint(linex1, liney1, mouseX, mouseY, normalLineChar, False);
      end;
      if Iline and not firstPoint1 then
      begin
        MatrixRectRefresh(0, mouseYSave, matrixX, mouseYSave);
        MatrixRectRefresh(mouseXSave, 0, mouseXSave, matrixY);
        MatrixRectRefresh(0, liney1, matrixX, liney1);
        MatrixRectRefresh(linex1, 0, linex1, matrixY);

        //ilinepaint(linex1,liney1,mouseX,mouseY,false);
        //weg wegen iline2
        ILinePaint2(linex1, liney1, mouseX, mouseY, False);
        //gridraster;
      end;
      if Dline and not firstPoint1 then
      begin
        MatrixRectRefresh(linex1, liney1, mouseXSave, mouseYSave);
        DLinePaint(linex1, liney1, mouseX, mouseY, False);
      end;
      if pastemode then
      begin
        MatrixRefresh;
        //DrawfromClipBMemo(mouseX, mouseY);
      end;
      if selectmode and selectbox.rect_coord then
      begin
        MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave + selectbox.right - selectbox.left, mouseYSave + selectbox.bottom - selectbox.top);
        //DrawfromClipBMemo(mouseX, mouseY);
      end;
    end;
    mouseXSave := mouseX;
    mouseYSave := mouseY;
  end;
end;

function mirrorChar(const z: Byte): Byte;
var
  temp: Char;
begin
  temp := chr(z);
  case temp of
    '/': temp := '\';
    '\': temp := '/';
    '<': temp := '>';
    '>': temp := '<';
    '(': temp := ')';
    ')': temp := '(';
  end;
  Result := Ord(temp);
end;

procedure TmainForm.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if not (ActiveControl.Name = 'textedit') then
  begin
    if (key = 'r') and not editmode then
      MainForm.srClick(Sender);
    if ((key = 's') or (key = 'm')) and not editmode then
      MainForm.ssClick(Sender);
    if editmode and not ((key = #13) or (key = #8)) then
    begin
      if (not Text_Editor.coherent) then
      begin
        Text_Editor.coherent := True;
        Text_Editor.left := Text_Editor.x;
      end;
      if length(Text_Editor.Text) < 255 then
        Text_Editor.Text := Text_Editor.Text + key;
      matrix[Text_Editor.X, Text_Editor.Y] := Ord(key);
      MatrixRectRefresh(Text_Editor.X, Text_Editor.Y, Text_Editor.X, Text_Editor.Y);
      if Text_Editor.X < Matrixx - 1 then
        Inc(Text_Editor.x);
    end;
    MainForm.PaintBox1MouseMove(MainForm, [], mouseX * extentx, mouseY * extenty);
  end;
end;


procedure TmainForm.ListBox1Click(Sender: TObject);
var
  x, y: Byte;
begin
  ResetAllModes;
  compmode := True;
  showcomp := listbox1.ItemIndex + 1;
  for x := 0 to compx - 1 do
    for y := 0 to compy - 1 do
      tempcomp[x, y] := Comp[showcomp, showori, x, y];
  mirrored := False;
  sbar.Panels[3].Text := '';
end;

procedure SetPaintBox;
begin
  MainForm.paintbox1.Width := matrixx * extentx + 2;
  MainForm.paintbox1.Height := matrixy * extenty + 2;
  MainForm.SB.VertScrollBar.Range := matrixy * extenty + 10;
  MainForm.SB.HorzScrollBar.Range := matrixx * extentx + 10;
end;

procedure TmainForm.FormShow(Sender: TObject);
var
  SavedFontName: String;
begin
  openAAC.InitialDir := ExtractFilePath(ParamStr(0));
  // Load saved font preference from user data folder
  LoadFontFromIni(SavedFontName);
  if SavedFontName <> '' then
    PaintBox1.Canvas.Font.Name := SavedFontName;
  // Sync FontDialog to current paintbox font so both share the same state
  FontDialog1.Font.Name := PaintBox1.Canvas.Font.Name;
  FontDialog1.Font.Size := PaintBox1.Canvas.Font.Size;

  extentx := paintbox1.Canvas.textextent('H').cx;
  extenty := paintbox1.Canvas.textextent('H').cy;

  SetPaintBox;
  //ListBox1.Height:=Paintbox1.Height; //+commandF.memo2.Height+5; // looks nicer...

  listbox1.ItemIndex := 0;
  ListBox1click(Sender);
  MatrixRefresh;
end;

procedure TmainForm.CopytoClipClick(Sender: TObject);
var
  x, y, temp, lineCountCut, emptyCount: Byte;
  stringBuffer: String;
  lineEmpty: Boolean;
  ClipboardMemo: TStringList;
begin
  ClipboardMemo := TStringList.Create;
  try
    ClipboardMemo.Clear;
    lineCountCut := 0;
    for y := 0 to MatrixY - 1 do
    begin
      stringBuffer := '';
      lineEmpty := True;
      emptyCount := 0;
      for x := 0 to MatrixX - 1 do
      begin
        temp := matrix[x, y];
        if temp = 0 then
          temp := 32;
        if temp = 32 then
          Inc(emptyCount)
        else
        begin
          lineEmpty := False;
          emptyCount := 0;
        end;
        //paintbox1.Canvas.TextOut(x*extentx,y+extenty,chr(temp));   do not remember why...
        stringBuffer := stringBuffer + chr(temp);
      end;
      stringBuffer := copy(stringBuffer, 1, matrixX - emptyCount);
      if lineEmpty then
        Inc(lineCountCut)
      else
        lineCountCut := 0;
      ClipboardMemo.Add(stringBuffer);
    end;
    // cut unnecessary lines at the end
    for x := ClipboardMemo.Count -1 downto ClipboardMemo.Count - lineCountCut -1 do
      ClipboardMemo.Delete(x);
    ClipboardMemo.Add('(created by AACircuit ' + version + ' www.tech-chat.de)');
    Clipboard.AsText := ClipboardMemo.Text;
  finally
    FreeAndNil(ClipboardMemo);
  end;
end;

procedure TmainForm.FormCreate(Sender: TObject);
var
  BIB: TextFile;
  filename: shortstring;
  buffer: String;
  mainMenuIdx: Shortint;
  subMenuItem: Shortint;
  langString: shortstring;
  langCount: Byte;
  NewItem: TMenuItem;

begin
  MatrixX := 72; // fields width
  MatrixY := 36; // fields height
  Screen.Cursors[AdvCursor1] := LoadCursor(HInstance, 'ADVCROSS1');
  Screen.Cursors[AdvCursor2] := LoadCursor(HInstance, 'ADVCROSS2');
  Screen.Cursors[AdvCursor3] := LoadCursor(HInstance, 'ADVCROSS3');
  mainForm.Caption := 'AACircuit ' + version + '                                                                                             by Andreas Weber';
  PickPointList := TList.Create; // for ASC import
  firstimport := True;
  edited := False;
  showori := 1;
  selectbox.transparent := True;
  showcomp := 1;
  Text_Editor.X := 0;
  Text_Editor.Y := 0;
  Text_Editor.left := 0;
  LoadIData;
  filename := ExtractFilePath(ParamStr(0)) + 'menu.ini';
  if not FileExists(filename) then
  begin
    ShowMessage('Missing file in directory: ' + chr(13) + 'Missing file path:' + chr(13) + ExtractFilePath(ParamStr(0)) + chr(13) + 'Menu file menu.ini not found...' + chr(13) + 'File menu.ini not found...' + chr(13) + 'Program will close. Program terminates.');
    halt;
  end
  else
  begin
    Assignfile(bib, filename);
    reset(bib);
    readln(bib, buffer);
    language := StrToInt(copy(buffer, 10, 1));
    langCount := 0;
    repeat
      if copy(buffer, 3, 1) = '=' then
      begin
        langString := (copy(buffer, 4, length(buffer) - 4));
        //showmessage(langString);
        //     mainmenu1.items[3].Items[langCount].caption:=langString;
        Inc(langCount);
        NewItem := TMenuItem.Create(Self);
        NewItem.Caption := langString;
        NewItem.OnClick := languageclick;
        NeWItem.GroupIndex := 1;
        NewItem.RadioItem := True;
        NewItem.Name := 'LanguageMenu' + IntToStr(langCount);
        mainmenu1.items[4].Add(NewItem);
      end;
      readln(bib, buffer);
    until EOF(bib);
    mainmenu1.items[4].items[language - 1].Checked := True; // mark active language
    reset(bib);
    repeat
      readln(bib, buffer);
    until (copy(buffer, 1, 3) = '<' + IntToStr(language) + '=') or EOF(bib);
    for mainMenuIdx := 0 to 3 do
    begin
      readln(bib, buffer);
      mainmenu1.Items[mainMenuIdx].Caption := buffer;
      for subMenuItem := 0 to mainmenu1.Items[mainMenuIdx].Count - 1 do
      begin
        readln(bib, buffer);
        mainmenu1.items[mainMenuIdx].Items[subMenuItem].Caption := buffer;
      end;
    end;
    readln(bib, buffer);
    mainmenu1.items[4].Caption := buffer; // main menu LANGUAGE
    readln(bib, buffer);
    if buffer = '<SpeedButton.hints>' then
    begin
      readln(bib, buffer);
      SpeedButton9.Hint := buffer;
      readln(bib, buffer);
      SpeedButton10.Hint := buffer;
      readln(bib, buffer);
      lb1.Hint := buffer;
      readln(bib, buffer);
      lb2.Hint := buffer;
      readln(bib, buffer);
      lb3.Hint := buffer;
      readln(bib, buffer);
      lb4.Hint := buffer;
      readln(bib, buffer);
      SpeedButton7.Hint := buffer;
      readln(bib, buffer);
      SpeedButton8.Hint := buffer;
      readln(bib, buffer);
      InsertRowB.Hint := buffer;
      readln(bib, buffer);
      DeleteRowB.Hint := buffer;
      readln(bib, buffer);
      InsertColB.Hint := buffer;
      readln(bib, buffer);
      DeleteColB.Hint := buffer;
      readln(bib, buffer);
      MoveB.Hint := buffer;
      readln(bib, buffer);
      BClip.Hint := buffer;
      readln(bib, buffer);
      pasteclipB.Hint := buffer;
      readln(bib, buffer);
      editmodeB.Hint := buffer;
      readln(bib, buffer);
      LoadPasteb.Hint := buffer;
    end;
    closefile(bib);
  end;
  MainForm.comploadClick(Sender);  // load symbols
  //MainForm.paintbox1.Canvas.Font.Name := 'Courier New';
  //MainForm.paintbox1.Canvas.Font.Name := 'Courier New';
  //MainForm.paintbox1.Canvas.Font.Size := 10;
end;

procedure TmainForm.bcompClick(Sender: TObject);
begin
  SymbolEditorForm.Show;
end;

procedure TmainForm.FormPaint(Sender: TObject);
begin
  //MainForm.Canvas.Rectangle(PaintBox1.Left-1,PaintBox1.Top-1,
  //      PaintBox1.Left+1+matrixx*extentx,PaintBox1.Top+1+matrixy*extenty);
end;


procedure TmainForm.TempCharButtonClick(Sender: TObject);
begin
  ResetAllModes;
  // MatrixRefresh;
  charmode := True;
  tempchar := Ord((Sender as TButton).Caption[1]);
end;

procedure TmainForm.Exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TmainForm.SaveAs1Click(Sender: TObject);
var
  saveFile: TextFile;
  x, y: Byte;      // columns and rows
  lineIndex: String;
  temp, emptyCount: Byte;
begin
  if (savedialog1.Execute) and (not (fileExists(savedialog1.FileName)) or
    (Application.MessageBox(PChar('File already exists?' + chr(13) + 'Overwrite existing file?'), 'File already exists!', 4 + 16 + mb_DefButton2) = idYes)) then
  begin
    Assignfile(saveFile, savedialog1.FileName);
    rewrite(saveFile);
    for y := 0 to matrixY - 1 do
    begin
      lineIndex := '';
      emptyCount := 0;
      for x := 0 to matrixX - 1 do
      begin
        temp := matrix[x, y];
        if temp = 0 then
          temp := 32;
        if temp = 32 then
          Inc(emptyCount)
        else
          emptyCount := 0;
        lineIndex := lineIndex + chr(temp);
      end;
      lineIndex := copy(lineIndex, 1, matrixX - emptyCount);
      Writeln(saveFile, lineIndex);
    end;
    lineIndex := '(created by AACircuit ' + version + ' www.tech-chat.de)';
    Writeln(saveFile, lineIndex);
    closefile(SaveFile);
    edited := False;
  end;
end;

procedure TmainForm.New1Click(Sender: TObject);
begin
  if (Application.MessageBox(PChar('Wirklich ALLES lِschen?' + chr(13) + 'Delete ALL?'), 'Caution!', 4 + 16 + mb_DefButton2) = idYes) then
  begin
    fillchar(matrix, sizeof(matrix), #0);
    commandF.memo2.Clear;
    MatrixRefresh;
  end;
end;

procedure TmainForm.Open1Click(Sender: TObject);
var
  aFile: TStringList;
begin
  if LoadDialog.Execute then
  begin
    aFile := TStringList.Create;
    try
      aFile.LoadFromFile(LoadDialog.FileName);
      fillchar(matrix, sizeof(matrix), #0);
      commandF.memo2.Clear;
      edited := False;
      ResetALLModes;
      pastemode := True;
      MainForm.PaintBox1MouseMove(MainForm, [], 1, 1);
      MainForm.PaintBox1MouseDown(Sender, mbleft, [], 1, 1);
      MainForm.ListBox1Click(Sender);
    finally
        aFile.Free;
    end;
  end;
end;

procedure TmainForm.srClick(Sender: TObject);
var
  x, y: Byte;
begin
  mirrored := False;
  sbar.Panels[3].Text := '';

  Inc(showori);
  if showori = 5 then
    showori := 1;
  for x := 0 to compx - 1 do
    for y := 0 to compy - 1 do
      tempcomp[x, y] := Comp[showcomp, showori, x, y];
  SBar.Panels[2].Text := 'Orientation:' + IntToStr((showori - 1) * 90);
end;

procedure TmainForm.ssClick(Sender: TObject);
var
  x, y, middle: Byte;
  temp: Byte;
begin
  middle := trunc(compx / 2);
  for y := 0 to compy - 1 do
  begin
    for x := 0 to middle - 1 do
    begin
      temp := mirrorChar(tempcomp[x, y]);
      tempcomp[x, y] := mirrorChar(tempcomp[compx - 1 - x, y]);
      tempcomp[compx - 1 - x, y] := temp;
    end;
    tempcomp[middle, y] := mirrorChar(tempcomp[middle, y]);
  end;
  mirrored := not mirrored;
  if mirrored then
  begin
    sbar.Panels[3].Text := 'Mirrored';
  end
  else
    sbar.Panels[3].Text := '';

end;

procedure TmainForm.lb1Click(Sender: TObject);
begin
  ResetAllModes;
  if Sender = lb1 then
    normalLineChar := 0;
  if Sender = lb2 then
    normalLineChar := 111;
  if Sender = lb3 then
    normalLineChar := 43;
  if Sender = lb4 then
    normalLineChar := 39;
  NLine := True;
  firstPoint1 := True;
  rectFirstPoint := True;
end;

procedure TmainForm.InsertRowBClick(Sender: TObject);
begin
  ResetAllModes;
  insertROW := True;
end;

procedure TmainForm.InsertColBClick(Sender: TObject);
begin
  ResetAllModes;
  insertCOL := True;
end;

procedure TmainForm.DeleteRowBClick(Sender: TObject);
begin
  ResetAllModes;
  deleteROW := True;
end;

procedure TmainForm.DeleteColBClick(Sender: TObject);
begin
  ResetAllModes;
  deleteCOL := True;
end;

procedure TmainForm.UnDo1Click(Sender: TObject);
begin
  if commandF.memo2.Lines.Count > 0 then
    commandF.memo2.Lines.Delete(commandF.memo2.Lines.Count - 1);
  Redraw1Click(Sender);
end;

procedure TmainForm.Redraw1Click(Sender: TObject);
var
  Line: Word;
  mx, my, mx2, my2, x, y, scan, memocomp, memoori, stemp: Byte;
  memoline, mindex, mText: shortString;
  mirroredChar: Char;
  smiddle: Byte;
begin
  // temporarily removed due to load ASCII
  fillchar(matrix, sizeof(matrix), #0);
  if commandF.memo2.Lines.Count > 0 then
    for line := 0 to commandF.memo2.Lines.Count - 1 do
    begin
      memoline := commandF.memo2.Lines[line];
      mindex := copy(memoline, 1, 4);

      if mindex = 'comp' then
      begin
        getcompdata(memoline, memocomp, memoori, mx, my, mirroredChar);
        if (mx < MatrixX) and (my < MatrixY) then
        begin
          if mirroredChar = 's' then // symbol was mirrored
          begin
            smiddle := trunc(compx / 2);
            for y := 0 to compy - 1 do
            begin
              for x := 0 to smiddle - 1 do
              begin
                stemp := mirrorChar(Comp[memocomp, memoori, compx - 1 - x, y]);
                if stemp > 0 then
                  matrix[mx + x, my + y] := stemp;
                stemp := mirrorChar(Comp[memocomp, memoori, x, y]);
                if stemp > 0 then
                  matrix[mx + compx - 1 - x, my + y] := stemp;
              end;
              stemp := mirrorChar(Comp[memocomp, memoori, smiddle, y]);
              if stemp > 0 then
                matrix[mx + smiddle, my + y] := stemp;
            end;
          end;
          if mirroredChar = 'n' then
          begin
            for x := 0 to compx - 1 do
              for y := 0 to compy - 1 do
                if (Comp[memocomp, memoori, x, y] > 0) and (mx + x < MatrixX) and (my + y < MatrixY) then
                  matrix[mx + x, my + y] := Comp[memocomp, memoori, x, y];
          end;
        end;
      end;
      if mindex = 'text' then
      begin
        gettextdata(memoline, mtext, mx, my);
        if my < MatrixY then
          for x := 0 to length(mtext) - 1 do
            if mx + x < MatrixX then
              matrix[mx + x, my] := Ord(mtext[x + 1]);
      end;
      if mindex = 'char' then
      begin
        getchardata(memoline, memocomp, mx, my);
        if (mx < MatrixX) and (my < MatrixY) then
          matrix[mx, my] := Ord(memocomp);
      end;
      if mindex = 'IROW' then
      begin
        scan := 6;
        while (memoline[scan] <> ',') and (scan <= length(memoline)) do
          Inc(scan);
        mouseY := StrToInt(copy(memoline, 6, scan - 6));
        for mx := 0 to matrixx - 1 do
        begin
          for my := matrixY - 1 downto mouseY + 1 do
            matrix[mx, my] := matrix[mx, my - 1];
          matrix[mx, mouseY] := 0;
        end;
      end;
      if mindex = 'DROW' then
      begin
        scan := 6;
        while (memoline[scan] <> ',') and (scan <= length(memoline)) do
          Inc(scan);
        mouseY := StrToInt(copy(memoline, 6, scan - 6));
        for mx := 0 to matrixx - 1 do
        begin
          for my := mouseY to matrixY - 2 do
            matrix[mx, my] := matrix[mx, my + 1];
          matrix[mx, matrixY - 1] := 0;
        end;
      end;
      if mindex = 'ICOL' then
      begin
        scan := 6;
        while (memoline[scan] <> ',') and (scan <= length(memoline)) do
          Inc(scan);
        mouseX := StrToInt(copy(memoline, 6, scan - 6));
        for my := 0 to matrixY - 1 do
        begin
          for mx := matrixX - 1 downto mouseX + 1 do
            matrix[mx, my] := matrix[mx - 1, my];
          matrix[mouseX, my] := 0;
        end;
      end;
      if mindex = 'DCOL' then
      begin
        scan := 6;
        while (memoline[scan] <> ',') and (scan <= length(memoline)) do
          Inc(scan);
        mouseX := StrToInt(copy(memoline, 6, scan - 6));
        for my := 0 to matrixY - 1 do
        begin
          for mx := mouseX to matrixX - 2 do
            matrix[mx, my] := matrix[mx + 1, my];
          matrix[matrixX - 1, my] := 0;
        end;
      end;
      if mindex = 'rect' then
      begin
        getlinedata(memoline, memocomp, mx, my, mx2, my2);
        lrectangle(mx, my, mx2, my2, True);
      end;
      if mindex = 'line' then
      begin
        getlinedata(memoline, memocomp, mx, my, mx2, my2);
        SimpleLinePaint(mx, my, mx2, my2, memocomp, True);
      end;
      if mindex = 'MagL' then
      begin
        getlinedata(memoline, memocomp, mx, my, mx2, my2);
        if memocomp = 0 then
          ILinePaint(mx, my, mx2, my2, True)
        else
          ILinepaint2(mx, my, mx2, my2, True);
        //ILinepaint(mx,my,mx2,my2,true);
        // komm. wegen iline2
      end;
      if mindex = 'DirL' then
      begin
        getlinedata(memoline, memocomp, mx, my, mx2, my2);
        DLinePaint(mx, my, mx2, my2, True);
      end;
    end;
  MatrixRefresh;
end;

procedure TmainForm.SaveCircuitAs1Click(Sender: TObject);
var
  saveFile: TextFile;
  sline: Byte;      // Memo lineIndex
begin
  if (SaveAAC.Execute) and (not (fileExists(SaveAAC.FileName)) or
    (Application.MessageBox(PChar('File already exists?' + chr(13) + 'Overwrite existing file?'), 'File already exists!', 4 + 16 + mb_DefButton2) = idYes)) then
  begin
    OpenAAC.InitialDir := ExtractFilePath(SaveAAC.FileName);
    Assignfile(saveFile, SaveAAC.FileName);
    rewrite(saveFile);
    for sline := 0 to commandF.memo2.Lines.Count - 1 do
      Writeln(saveFile, commandF.memo2.Lines[sline]);
    closefile(SaveFile);
    edited := False;
  end;
end;

procedure TmainForm.OpenCircuit1Click(Sender: TObject);
begin
  if OpenAAC.Execute then
  begin
    edited := False;
    commandF.memo2.Lines.LoadFromFile(OpenAAC.FileName);
    SaveAAC.FileName := OpenAAC.FileName;
  end;
  Redraw1Click(Sender);
  PaintBox1MouseMove(Sender, [], 10, 10);
end;

procedure TmainForm.moveBClick(Sender: TObject);
begin
  if compmode then
    MatrixRectRefresh(mouseXSave, mouseYSave, mouseXSave + compx, mouseYSave + compy);
  ResetAllModes;
  movemode := True;
end;

procedure TmainForm.SpeedButton7Click(Sender: TObject);
begin
  ResetAllModes;
  firstPoint1 := True;
  rectmode := True;
  rectFirstPoint := True;
end;

procedure TmainForm.SpeedButton8Click(Sender: TObject);
begin
  ResetAllModes;
  firstPoint1 := True;
  rectFirstPoint := True;
  ILine := True;
end;

procedure TmainForm.PaintBox1Paint(Sender: TObject);
begin
  MatrixRefresh;
end;

procedure TmainForm.e1Click(Sender: TObject);
var
  x, y: Byte;
begin
  ResetAllModes;
  compmode := True;
  ListBox1.ItemIndex := eraser - 1;
  if Sender = e1 then
    showori := 1;
  if Sender = e2 then
    showori := 2;
  if Sender = e3 then
    showori := 3;
  if Sender = e4 then
    showori := 4;
  showcomp := eraser;
  for x := 0 to compx - 1 do
    for y := 0 to compy - 1 do
      tempcomp[x, y] := Comp[eraser, showori, x, y];
  mirrored := False;
  sbar.Panels[3].Text := '';
end;

procedure TmainForm.languageclick(Sender: TObject);
var
  langIndex: Byte;
  sourceFile: Textfile;
  targetFile: Textfile;
  buffer: String;
  filename: shortstring;
  lineIndex: Byte;
begin
  langIndex := StrToInt(copy((Sender as Tmenuitem).Name, 11, 1));
  mainForm.mainmenu1.items[4].items[langIndex - 1].Checked := True;
  filename := ExtractFilePath(ParamStr(0)) + 'menu.ini';
  if not FileExists(filename) then
  begin
    ShowMessage('Missing file in directory: ' + chr(13) + 'Missing file path:' + chr(13) + ExtractFilePath(ParamStr(0)) + chr(13) + 'Menu file menu.ini not found...' + chr(13) + 'File menu.ini not found...' + chr(13) + 'Program will close. Program terminates.');
    halt;
  end
  else
  begin
    lineIndex := 0;
    DeleteFile(copy(filename, 1, length(filename) - 4) + '.bak');
    RenameFile(filename, copy(filename, 1, length(filename) - 4) + '.bak');
    //rename(sourceFile,copy(filename,1,length(filename)-4)+'.bak');
    Assignfile(sourceFile, copy(filename, 1, length(filename) - 4) + '.bak');
    reset(sourceFile);
    Assignfile(targetFile, filename);
    rewrite(targetFile);
    repeat
      Inc(lineIndex);
      readln(sourceFile, buffer);
      if lineIndex = 1 then
        buffer := 'language=' + IntToStr(langIndex);
      writeln(targetFile, buffer);
    until EOF(sourceFile);
    closefile(sourceFile);
    closefile(targetFile);
  end;
  ShowMessage('Please restart program to apply changes!' + chr(13) + 'Please restart program to apply changes');
end;

procedure TmainForm.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (key = 46) and not Editmode then // Entf
  begin
    modeChangeRefresh;
    MoveBclick(Sender);
  end;
  if editmode then
  begin
    if (KEY = VK_UP) or (KEY = VK_down) or (KEY = VK_left) or (KEY = VK_right) or (key = 8) or (key = 13) then
    begin
      if key = 8 then
        Text_Editor.Text := Copy(Text_Editor.Text, 0, Length(Text_Editor.Text) - 1)
      else
        PlaceEditorText;
      // clear old cursor position
      MatrixRectRefresh(Text_Editor.X, Text_Editor.Y, Text_Editor.X, Text_Editor.Y);
      blink.Enabled := False;
    end;
    if (key = VK_UP) and (Text_Editor.y > 0) then
      Dec(Text_Editor.y);
    if (key = VK_down) and (Text_Editor.y < matrixy - 1) then
      Inc(Text_Editor.y);
    if (key = VK_right) and (Text_Editor.x < matrixx - 1) then
      Inc(Text_Editor.x);
    if ((key = VK_left) or (key = 8)) and (Text_Editor.x > 0) then
      Dec(Text_Editor.x);
    if key = 8 then  //backspace
      matrix[Text_Editor.X, Text_Editor.Y] := 32;
    if (key = 13) and (Text_Editor.y < matrixy - 1) then   //Return
    begin
      Inc(Text_Editor.y);
      Text_Editor.X := Text_Editor.left;
    end;
    drawcursor;
    key := 0;
  end;
end;

procedure TmainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if edited then
    canclose := (Application.MessageBox(PChar('Really quit?' + chr(13) + 'Close program?'), 'AAcircuit ' + version, 4 + 32 + mb_DefButton2) = idYes);
end;

procedure TmainForm.Print1Click(Sender: TObject);
var
  x, y, emptyCount, temp: Byte;
  lineIndex: shortstring;
  //hdpi,vdpi:Integer;
const
  oRand = 100;
  lRand = 200;
begin
  if PrintDialog1.Execute then
  begin
    Printer.Orientation := poPortrait;
    Printer.Title := 'AACircuit ' + version;
    Printer.BeginDoc;
    //Printer.Canvas.font.Name:='Courier New';
    //Printer.Canvas.Font.Size:=10;
    Printer.Canvas.Font := FontDialog1.Font;
    lineIndex := FormatDateTime('dddd, mmmm d, yyyy, hh:mm AM/PM ', now) + SaveAAC.FileName;
    Printer.Canvas.TextOut(lRand, 50, lineIndex);
    for y := 0 to matrixY - 1 do
    begin
      lineIndex := '';
      emptyCount := 0;
      for x := 0 to matrixX - 1 do
      begin
        temp := matrix[x, y];
        if temp = 0 then
          temp := 32;
        if temp = 32 then
          Inc(emptyCount)
        else
          emptyCount := 0;
        lineIndex := lineIndex + chr(temp);
      end;
      lineIndex := copy(lineIndex, 1, matrixX - emptyCount);
      Printer.Canvas.TextOut(lRand, y * (Abs(Printer.Canvas.font.Height) + 10) + oRand, lineIndex);
    end;
    Printer.EndDoc;
  end;
end;

procedure TmainForm.BlinkTimer(Sender: TObject);
begin
  if editmode then
  begin
    if Text_Editor.blink then
      drawcursor
    else
      MatrixRectRefresh(Text_Editor.X, Text_Editor.Y, Text_Editor.X, Text_Editor.Y);
    Text_Editor.blink := not Text_Editor.blink;
  end;
end;

procedure TmainForm.editModeBClick(Sender: TObject);
begin
  // TODO check refresh with grid
  Listbox1.SetFocus;
  ResetALLModes;
  Editmode := True;
  blink.Enabled := True;
  Text_Editor.Text := '';
  Text_Editor.coherent := False;
end;

procedure TmainForm.TextmodeBClick(Sender: TObject);
begin
  ResetAllModes;
  textmode := True;
  tempText := textedit.Text;
end;

procedure TmainForm.pasteclipBClick(Sender: TObject);
begin
  ResetALLModes;
  pastemode := True;
end;

procedure TmainForm.CommandsExpertsonly1Click(Sender: TObject);
begin
  commandf.Show;
end;

procedure TmainForm.PrinterSetup1Click(Sender: TObject);
begin
  FontDialog1.Font := PaintBox1.Canvas.Font;
  if FontDialog1.Execute then
  begin
    PaintBox1.Canvas.Font.Name := FontDialog1.Font.Name;
    PaintBox1.Canvas.Font.Size := FontDialog1.Font.Size;
    extentx := PaintBox1.Canvas.TextExtent('H').cx;
    extenty := PaintBox1.Canvas.TextExtent('H').cy;
    SetPaintBox;
    SaveFontToIni(PaintBox1.Canvas.Font.Name);
    MatrixRefresh;
  end;
end;

procedure TmainForm.SelectFontClick(Sender: TObject);
begin
  PrinterSetup1Click(Sender);
end;

procedure TmainForm.selectBClick(Sender: TObject);
begin
  // TODO handle selectbox transparency correctly
  //Buttons wurden entfernt
  ResetAllModes;
  Selectmode := True;
  firstPoint1 := True;
  rectFirstPoint := True;
end;

function LoadASC(const filename: String): Boolean;
var
  ascfile: Textfile;
  buffer: String;
  compname, flagtext: shortstring;
  ori: Byte;
  x, y, x2, y2, xmin, xmax, ymin, ymax, temp: Integer;
  firstcomp: Boolean;
  mirrored: Boolean;
  mirror_char: Char;
  symbol_Name_Value: TPoint;
begin
  // new method, first all symbols/labels/text etc., then wires
  Result := False;
  if FileExists(filename) then
  begin
    Result := True;
    fillchar(matrix, sizeof(matrix), #0);
    commandF.memo2.Clear;
    MatrixRefresh;
    firstcomp := True;
    xmin := 0;
    xmax := 0;
    ymin := 0;
    ymax := 0;
    Assignfile(ascfile, filename);
    reset(ascfile);
    repeat
      readln(ascfile, buffer);
      getASCsymbol(buffer, compname, x, y, ori, mirrored);
      x2 := x;
      y2 := y;
      getASCWire(buffer, x, y, x2, y2);
      getASCFlag(buffer, flagtext, x, y);
      if firstcomp and ((Copy(buffer, 0, 6) = 'SYMBOL') or (Copy(buffer, 0, 4) = 'WIRE')) then
      begin
        xmin := x;
        xmax := x;
        ymin := y;
        ymax := y;
        firstcomp := False;
      end;
      if x < xmin then
        xmin := x;
      if x2 < xmin then
        xmin := x2;
      if x > xmax then
        xmax := x;
      if x2 > xmaX then
        xmax := x2;
      if y < ymin then
        ymin := y;
      if y2 < ymin then
        ymin := y2;
      if y > ymax then
        ymax := y;
      if y2 > ymax then
        ymax := y2;
    until EOF(ascfile);
    xmin := xmin - 6;
    ymin := ymin - 1; //kleiner Rand
    // draw the wires first
    reset(ascfile);
    repeat
      readln(ascfile, buffer);
      if (getASCWire(buffer, x, y, x2, y2)) then
      begin
        x := (x - xmin);
        y := (y - ymin);
        x2 := (x2 - xmin);
        y2 := (y2 - ymin);
        if ((x >= 0) and (y >= 0) and (x2 >= 0) and (y2 >= 0)) then
          if (x = x2) or (y = y2) then  // horizontal or vertical line
            commandF.memo2.Lines.Add('line:0,' + IntToStr(x) + ',' + IntToStr(y) + ',' + IntToStr(x2) + ',' + IntToStr(y2))
          //commandF.memo2.Lines.Add('MagL:1,'+inttostr(x)+','+inttostr(y)+','+inttostr(x2)+','+inttostr(y2))
          else // diagonal line
            commandF.memo2.Lines.Add('DirL:0,' + IntToStr(x) + ',' + IntToStr(y) + ',' + IntToStr(x2) + ',' + IntToStr(y2));
      end;
    until EOF(ascfile);
    reset(ascfile);
    repeat
      readln(ascfile, buffer);
      if getASCsymbol(buffer, compname, x, y, ori, mirrored) then
      begin
        //showmessage('imported '+inttostr(x)+'   '+inttostr(y)+' ori:'+inttostr(ori));
        temp := FindCompByName(compname);
        if temp >= 0 then
        begin
          PickPoints := PickPointList.Items[temp - 1];

          if mirrored then
          begin
            mirror_char := 's';
            x := x - xmin - PickPoints^[ori - 1].XM - CompX;
            y := y - ymin - PickPoints^[ori - 1].YM;
            symbol_Name_Value.x := x + compX;
            symbol_Name_Value.y := y + 1;
          end
          else
          begin
            mirror_char := 'n';
            x := x - xmin - PickPoints^[ori - 1].X;
            y := y - ymin - PickPoints^[ori - 1].Y;
            symbol_Name_Value.x := x + 4;
            symbol_Name_Value.y := y + 1;
          end;
          if ((x >= 0) and (y >= 0)) then
            commandF.memo2.Lines.Add('comp:' + IntToStr(temp) + ',' + IntToStr(ori) + ',' +
              IntToStr(x) + ',' + IntToStr(y) + ',' + mirror_char + ',' + MainForm.Listbox1.Items[temp - 1]);
        end;
      end;
      if getASCFlag(buffer, flagtext, x, y) then
      begin
        x := x - xmin;
        y := y - ymin;
        if ((x >= 0) and (y >= 0)) then
          commandF.memo2.Lines.Add('text:' + flagtext + ',' + IntToStr(x) + ',' + IntToStr(y));
      end;
      if getASCText(buffer, flagtext, x, y) then
      begin
        x := x - xmin;
        y := y - ymin;
        if ((x >= 0) and (y >= 0)) then
          commandF.memo2.Lines.Add('text:' + flagtext + ',' + IntToStr(x) + ',' + IntToStr(y));
      end;
      if getASCInstName(buffer, flagtext) then
        if (symbol_Name_Value.x >= 0) and (symbol_Name_Value.y >= 0) then
          commandF.memo2.Lines.Add('text:' + flagtext + ',' + IntToStr(symbol_Name_Value.x) + ',' + IntToStr(symbol_Name_Value.y));
      if getASCValue(buffer, flagtext) then
        if (symbol_Name_Value.x >= 0) and (symbol_Name_Value.y >= 0) then
          commandF.memo2.Lines.Add('text:' + flagtext + ',' + IntToStr(symbol_Name_Value.x) + ',' + IntToStr(symbol_Name_Value.y + 1));
    until EOF(ascfile);
    closefile(ascfile);
  end;
end;

procedure TmainForm.ImportASCtoLTSpice1Click(Sender: TObject);
begin
  if firstimport then
  begin
    ShowMessage('This feature is new and not completed.' + chr(13) + 'AACircuit looks up for a corresponding substring in the' + chr(13) + 'component.ini symbol header. If the Symbol appears shifted,' + chr(13) + 'you can edit the "pickpoints" in the symbol editor and check the' + chr(13) + 'result with "reload ASC".');
    firstimport := False;
  end;
  if (openasc.Execute) and (LoadASC(openasc.filename)) then
    MainForm.Redraw1Click(Sender);
end;

procedure TmainForm.FormClose(Sender: TObject; var Action: TCloseAction);
var
  listindex: Integer;
begin
  for listindex := 0 to (PickPointList.Count - 1) do
  begin
    PickPoints := PickPointList.Items[listindex];
    Dispose(PickPoints);
  end;
end;

procedure TmainForm.ListBox1KeyPress(Sender: TObject; var Key: Char);
begin
  // no input to the listbox
  key := chr(0);
end;

procedure TmainForm.SpeedButton1Click(Sender: TObject);
begin
  ResetAllModes;
  firstPoint1 := True;
  rectFirstPoint := True;
  DLine := True;
end;

procedure TmainForm.SpeedButton6Click(Sender: TObject);
begin
  PaintBox1.Cursor := AdvCursor2;
end;

procedure TmainForm.SpeedButton5Click(Sender: TObject);
begin
  PaintBox1.Cursor := AdvCursor1;
end;

procedure TmainForm.SpeedButton4Click(Sender: TObject);
begin
  PaintBox1.Cursor := crcross;
end;

procedure TmainForm.SpeedButton11Click(Sender: TObject);
begin
  PaintBox1.Cursor := AdvCursor3;
end;

procedure TmainForm.AutoLineConfig1Click(Sender: TObject);
begin
  MagLineForm.showmodal;
end;

procedure TmainForm.Help1Click(Sender: TObject);
begin
  // Application.HelpCommand(HELP_INDEX,0)
end;

procedure TmainForm.licenceandcredits1Click(Sender: TObject);
begin
  with TSplashForm.Create(Application) do
    begin
      ShowModal; //Auto free
    end;
end;

procedure TmainForm.visitHomepage1Click(Sender: TObject);
begin
  OpenURL(PChar('http://www.tech-chat.de')); { *Converted from ShellExecute* }
end;

procedure TMainForm.CMMouseEnter(var Message: TMessage);
begin
  inherited;
end;

procedure TMainForm.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  if TObject(Message.LParam) = SB then
    ModeChangeRefresh;
end;

procedure TmainForm.size1Click(Sender: TObject);
begin
  size1.Checked := True;
  MatrixX := 72; // fields width
  MatrixY := 36; // fields height
  SetPaintBox;
end;

procedure TmainForm.size2Click(Sender: TObject);
begin
  size2.Checked := True;
  MatrixX := 72; // fields width
  MatrixY := 49; // fields height
  SetPaintBox;
end;

procedure TmainForm.size4Click(Sender: TObject);
begin
  size3.Checked := True;
  MatrixX := 200; // fields width
  MatrixY := 70; // fields height
  SetPaintBox;
end;

procedure TmainForm.size3Click(Sender: TObject);
begin
  size3.Checked := True;
  MatrixX := 100; // fields width
  MatrixY := 49; // fields height
  SetPaintBox;
end;

end.
