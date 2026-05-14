unit Unit1;

interface

uses
  BGRABitmap, Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, Menus, ExtCtrls, StdCtrls, ComCtrls, Arrow, Buttons;

type
  TAddDirection = (dirLeft, dirRight, dirUp, dirDown, dirLeftUp, dirRightUp, dirLeftDown, dirRightDown);
  TRotateDirection = (dirRotateLeft, dirRotateRight);
  TMirrorDirection = (dirMirrorLeft, dirMirrorRight, dirMirrorUp, dirMirrorDown);
  TColorArr = array of TColor;

  { TForm1 }

  TForm1 = class(TForm)
    barMirrorLeft: TTrackBar;
    barMirrorUp: TTrackBar;
    barMirrorRight: TTrackBar;
    barMirrorDown: TTrackBar;
    btnRotateLeft: TBitBtn;
    btnRotateRight: TBitBtn;
    btnJustDown: TButton;
    btnRightDown: TButton;
    Button2: TButton;
    btnAdd: TButton;
    btnLeftUp: TButton;
    btnJustUp: TButton;
    btnRightUp: TButton;
    btnJustLeft: TButton;
    Button7: TButton;
    btnJustRight: TButton;
    btnLeftDown: TButton;
    ImageList1: TImageList;
    lblBarMirrorUp: TLabel;
    lblBarMirrorRight: TLabel;
    lblBarMirrorDown: TLabel;
    lblBarQuadro: TLabel;
    lblBarMirrorLeft: TLabel;
    TmpImage: TImage;
    Save1: TMenuItem;
    PageControl1: TPageControl;
    SaveDialog1: TSaveDialog;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    barQuadro: TTrackBar;
    WorkImage: TImage;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Open1: TMenuItem;
    OpenDialog1: TOpenDialog;
    imgOriginal: TImage;
    imgWork: TImage;
    Button1: TButton;
    procedure btnAddClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure barQuadroChange(Sender: TObject);
    procedure barMirrorChange(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
    procedure QuadroButtonClick(Sender: TObject);
  private
    OriginalBitmap: TBGRABitmap;
    WorkingBitmap: TBGRABitmap;
    TmpBitmap: TBGRABitmap;
    FRotateDirection: TRotateDirection;
    procedure InitTab();
    procedure OpenImage(Sender: TObject);
    procedure SaveImage(Sender: TObject);
    procedure PrepareWorking();
    procedure AddImage(ADirection: TAddDirection);
    procedure QuadroImage(ABitmap: TBGRABitmap; ADirection: TRotateDirection);
    procedure MirrorImage(ADirection: TMirrorDirection; AValue: Integer);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  BGRABitmapTypes, BGRAUnits, TypInfo,
  utils;

{$R *.lfm}

{ TForm1 }

procedure TForm1.Button1Click(Sender: TObject);
var
  i, j: integer;
begin
  for i := 0 to imgWork.Picture.Bitmap.Height - 1 do
    for j := 0 to imgWork.Picture.Bitmap.Width - 1 do
      imgWork.Picture.Bitmap.Canvas.Pixels[i, j] := clRed;
  imgWork.Repaint;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Open1.OnClick := OpenImage;
  Save1.OnClick := SaveImage;
  btnJustLeft.OnClick := AddButtonClick;
  btnJustUp.OnClick := AddButtonClick;
  btnJustRight.OnClick := AddButtonClick;
  btnJustDown.OnClick := AddButtonClick;
  Form1.WindowState := wsMaximized;
end;

function ReadPixelLine(ABitmap: TBitmap; ADirection: TAddDirection; line: Integer): TColorArr;
var
  i: Integer;
begin
  //case ADirection of
    //dirHorizontal:
    //begin
    //  SetLength(Result, ABitmap.Width);
    //  for i := 0 to ABitmap.Width - 1 do
    //    Result[i] := ABitmap.Canvas.Pixels[i, line];
    //end;
    //dirVertical:
    //begin
    //  SetLength(Result, ABitmap.Height);
    //  for i := 0 to ABitmap.Height - 1 do
    //    Result[i] := ABitmap.Canvas.Pixels[line, i];
    //end;
  //end;
end;

function IsLinesEqual(ALine1: TColorArr; ALine2: TColorArr): Boolean;
var
  i: Integer;
begin
  Result := true;
  for i := 0 to Length(ALine1) - 1 do
    if (ALine1[i] <> ALine2[i]) then
      Result := false;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  MyBitmap: TBitmap;
  ResultBitmap: TBitmap;
  EndBitmap: TBitmap;
  i, j: Integer;
  m, n: Integer;
  first: Boolean;
  LineExample, LineTmp: TColorArr;
begin
  MyBitmap := TBitmap.Create();
  ResultBitmap := TBitmap.Create();
  EndBitmap := TBitmap.Create();
  MyBitmap.LoadFromFile('D:\Захват-1.bmp');


  first := true;
  SetLength(LineExample, 0);
  ResultBitmap.Height := MyBitmap.Height;
  ResultBitmap.Width := 0;
  for i := 0 to MyBitmap.Width - 1 do
  begin
    if (first) then
    begin
      //LineExample := ReadPixelLine(MyBitmap, dirVertical, i);
      SetLength(LineTmp, 0);
      first := false;
      Continue;
    end;
    //LineTmp := ReadPixelLine(MyBitmap, dirVertical, i);
    if (NOT(IsLinesEqual(LineExample, LineTmp))) then
    begin
      ResultBitmap.Width := ResultBitmap.Width + 4;
      for m := ResultBitmap.Width - 4 to ResultBitmap.Width - 1 do
        for n := 0 to Length(LineExample) - 1 do
          ResultBitmap.Canvas.Pixels[m, n] := LineExample[n];

      //LineExample := ReadPixelLine(MyBitmap, dirVertical, i);
      SetLength(LineTmp, 0);
    end;
  end;
  ResultBitmap.Width := ResultBitmap.Width + 4;
  for m := ResultBitmap.Width - 4 to ResultBitmap.Width - 1 do
    for n := 0 to Length(LineExample) - 1 do
      ResultBitmap.Canvas.Pixels[m, n] := LineExample[n];

  ResultBitmap.SaveToFile('D:\Захват-1w.bmp');


  first := true;
  SetLength(LineExample, 0);
  EndBitmap.Height := 0;
  EndBitmap.Width := ResultBitmap.Width;
  for i := 0 to ResultBitmap.Height - 1 do
  begin
    if (first) then
    begin
      //LineExample := ReadPixelLine(ResultBitmap, dirHorizontal, i);
      SetLength(LineTmp, 0);
      first := false;
      Continue;
    end;
    ///LineTmp := ReadPixelLine(ResultBitmap, dirHorizontal, i);
    if (NOT(IsLinesEqual(LineExample, LineTmp))) then
    begin
      EndBitmap.Height := EndBitmap.Height + 4;
      for m := EndBitmap.Height - 4 to EndBitmap.Height - 1 do
        for n := 0 to Length(LineExample) - 1 do
          EndBitmap.Canvas.Pixels[n, m] := LineExample[n];

      //LineExample := ReadPixelLine(ResultBitmap, dirHorizontal, i);
      SetLength(LineTmp, 0);
    end;
  end;
  EndBitmap.Height := EndBitmap.Height + 4;
  for m := EndBitmap.Height - 4 to EndBitmap.Height - 1 do
    for n := 0 to Length(LineExample) - 1 do
      EndBitmap.Canvas.Pixels[n, m] := LineExample[n];


  EndBitmap.SaveToFile('D:\Захват-1z.bmp');
  ShowMessage('DONE');
  FreeAndNil(MyBitmap);
  FreeAndNil(ResultBitmap);
  FreeAndNil(EndBitmap);
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin
  WorkImage.Parent := PageControl1.ActivePage;
  WorkImage.Height := PageControl1.ActivePage.ClientHeight;
  WorkImage.Width := PageControl1.ActivePage.ClientWidth div 2;
  if (PageControl1.ActivePage.Caption = 'Отзеркалить') then
  begin
    barMirrorLeft.Max := OriginalBitmap.Width - 1;
    barMirrorLeft.Position := 0;
    barMirrorRight.Max := OriginalBitmap.Width - 1;
    barMirrorRight.Position := 0;
    barMirrorUp.Max := OriginalBitmap.Height - 1;
    barMirrorUp.Position := 0;
    barMirrorDown.Max := OriginalBitmap.Height - 1;
    barMirrorDown.Position := 0;
  end;
  if (PageControl1.ActivePage.Caption = 'Расчетверить') then
  begin
    if (OriginalBitmap.Width > OriginalBitmap.Height) then
      barQuadro.Max := OriginalBitmap.Width - 1
    else
      barQuadro.Max := OriginalBitmap.Height - 1;
  end;
end;

procedure TForm1.barQuadroChange(Sender: TObject);
begin
  lblBarQuadro.Caption := IntToStr(barQuadro.Position);
  lblBarQuadro.Left := barQuadro.Left + GetProportional(barQuadro.Max, barQuadro.Width, barQuadro.Position);
  QuadroButtonClick(Sender);
end;

procedure TForm1.barMirrorChange(Sender: TObject);
var
  TmpBar: TTrackBar;
  TmpStr: string;
  TmpLabel: TLabel;
  Dir: TMirrorDirection;
begin
  TmpBar := Sender as TTrackBar;
  TmpStr := TmpBar.Name;
  TmpStr := StringReplace(TmpStr, 'bar', 'lblBar', [rfReplaceAll, rfIgnoreCase]);
  TmpLabel := FindComponent(TmpStr) as TLabel;
  TmpLabel.Caption := IntToStr(TmpBar.Position);
  TmpLabel.Left := TmpBar.Left + GetProportional(TmpBar.Max, TmpBar.Width, TmpBar.Position);

  if (TmpBar.Position > 0) then
  begin
    if (TmpBar.Name <> barMirrorLeft.Name) then
      barMirrorLeft.Position := 0;
    if (TmpBar.Name <> barMirrorRight.Name) then
      barMirrorRight.Position := 0;
    if (TmpBar.Name <> barMirrorUp.Name) then
      barMirrorUp.Position := 0;
    if (TmpBar.Name <> barMirrorDown.Name) then
      barMirrorDown.Position := 0;

    TmpStr := StringReplace(TmpStr, 'lblBar', 'dir', [rfReplaceAll, rfIgnoreCase]);
    Dir := TMirrorDirection(GetEnumValue(TypeInfo(TMirrorDirection), TmpStr));
    MirrorImage(Dir, TmpBar.Position);
  end;
end;

procedure TForm1.InitTab();
begin
  WorkImage.Picture.Assign(OriginalBitmap);
  PageControl1.Enabled := true;
  PageControl1Change(nil);
end;

procedure TForm1.OpenImage(Sender: TObject);
begin
  OpenDialog1.Filter := 'Image files (*.jpg)|*.JPG';
  if OpenDialog1.Execute then
  begin
    FreeObject(OriginalBitmap);
    OriginalBitmap := TBGRABitmap.Create(OpenDialog1.FileName);
    InitTab();
    //imgOriginal.Picture.LoadFromFile();
    //imgWork.Picture.Assign(imgOriginal.Picture);


    //TransferBitmap(imgOriginal.Picture.Bitmap, imgWork.Picture.Bitmap);
    //imgWork.Refresh;
    //imgWork.Repaint;


    //imgWork.Picture.Bitmap.SetSize(imgOriginal.Picture.Bitmap.Width
    //  , imgOriginal.Picture.Bitmap.Height);
    //imgWork.Picture.Bitmap.Assign(imgOriginal.Picture.Bitmap);

  end;
end;

procedure TForm1.SaveImage(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    if Assigned(WorkingBitmap) then
      WorkingBitmap.SaveToFile(SaveDialog1.FileName)
    else if Assigned(OriginalBitmap) then
      OriginalBitmap.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TForm1.PrepareWorking();
begin
  if Assigned(WorkingBitmap) then
    Exit;
  WorkingBitmap := TBGRABitmap.Create(OriginalBitmap);
end;

procedure TForm1.btnAddClick(Sender: TObject);
begin
  OpenDialog1.Filter := 'Image files (*.jpg)|*.JPG';
  if OpenDialog1.Execute then
  begin
    FreeObject(TmpBitmap);
    TmpBitmap := TBGRABitmap.Create(OpenDialog1.FileName);
    TmpImage.Picture.Assign(TmpBitmap);
  end;
end;

procedure TForm1.AddImage(ADirection: TAddDirection);
var
  ABitmap: TBGRABitmap;
begin
  PrepareWorking();
  ABitmap := TBGRABitmap.Create(WorkingBitmap);
  case ADirection of
    dirLeft:
    begin
      if (TmpBitmap.Height <> WorkingBitmap.Height) then
      begin
        BGRAReplace(TmpBitmap, TmpBitmap.Resample(
          GetProportional(TmpBitmap.Height, TmpBitmap.Width, WorkingBitmap.Height),
          WorkingBitmap.Height
        ));
      end;
      WorkingBitmap.SetSize(WorkingBitmap.Width + TmpBitmap.Width, WorkingBitmap.Height);
      WorkingBitmap.PutImage(TmpBitmap.Width, 0, ABitmap, dmSet);
      WorkingBitmap.PutImage(0, 0, TmpBitmap, dmSet);
    end;
    dirUp:
    begin
      if (TmpBitmap.Width <> WorkingBitmap.Width) then
      begin
        BGRAReplace(TmpBitmap, TmpBitmap.Resample(
          WorkingBitmap.Width,
          GetProportional(TmpBitmap.Width, TmpBitmap.Height, WorkingBitmap.Width)
        ));
      end;
      WorkingBitmap.SetSize(WorkingBitmap.Width, WorkingBitmap.Height + TmpBitmap.Height);
      WorkingBitmap.PutImage(TmpBitmap.Height, 0, ABitmap, dmSet);
      WorkingBitmap.PutImage(0, 0, TmpBitmap, dmSet);
    end;
    dirRight:
    begin
      if (TmpBitmap.Height <> WorkingBitmap.Height) then
      begin
        BGRAReplace(TmpBitmap, TmpBitmap.Resample(
          GetProportional(TmpBitmap.Height, TmpBitmap.Width, WorkingBitmap.Height),
          WorkingBitmap.Height
        ));
      end;
      WorkingBitmap.SetSize(WorkingBitmap.Width + TmpBitmap.Width, WorkingBitmap.Height);
      WorkingBitmap.PutImage(0,0, ABitmap, dmSet);
      WorkingBitmap.PutImage(TmpBitmap.Width, 0, TmpBitmap, dmSet);
    end;
    dirDown:
    begin
      if (TmpBitmap.Width <> WorkingBitmap.Width) then
      begin
        BGRAReplace(TmpBitmap, TmpBitmap.Resample(
          WorkingBitmap.Width,
          GetProportional(TmpBitmap.Width, TmpBitmap.Height, WorkingBitmap.Width)
        ));
      end;
      WorkingBitmap.SetSize(WorkingBitmap.Width, WorkingBitmap.Height + TmpBitmap.Height);
      WorkingBitmap.PutImage(0, 0, ABitmap, dmSet);
      WorkingBitmap.PutImage(TmpBitmap.Height, 0, TmpBitmap, dmSet);
    end;
  end;
  WorkImage.Picture.Assign(WorkingBitmap);
  FreeObject(ABitmap);
  FreeObject(TmpBitmap);
  TmpImage.Picture.Clear();
end;

procedure TForm1.AddButtonClick(Sender: TObject);
var
  TmpStr: string;
  Dir: TAddDirection;
begin
  TmpStr := (Sender as TButton).Name;
  TmpStr := StringReplace(TmpStr, 'Just', '', [rfReplaceAll, rfIgnoreCase]);
  TmpStr := StringReplace(TmpStr, 'btn', 'dir', [rfReplaceAll, rfIgnoreCase]);
  Dir := TAddDirection(GetEnumValue(TypeInfo(TAddDirection), TmpStr));
  AddImage(Dir);
end;

procedure TForm1.QuadroButtonClick(Sender: TObject);
var
  w, h: Integer;
  TmpStr: string;
  ABitmap: TBGRABitmap;
begin
  if (Sender is TBitBtn) then
  begin
    TmpStr := (Sender as TBitBtn).Name;
    TmpStr := StringReplace(TmpStr, 'btn', 'dir', [rfReplaceAll, rfIgnoreCase]);
    FRotateDirection := TRotateDirection(GetEnumValue(TypeInfo(TRotateDirection), TmpStr));
  end;

  if (barQuadro.Position = 0) then
    ABitmap := TBGRABitmap.Create(OriginalBitmap)
  else
  begin
    w := OriginalBitmap.Width - (barQuadro.Position - (OriginalBitmap.Height - OriginalBitmap.Width));
    h := OriginalBitmap.Height - (barQuadro.Position - (OriginalBitmap.Width - OriginalBitmap.Height));
    if (OriginalBitmap.Width = OriginalBitmap.Height) then
      ABitmap := TBGRABitmap.Create(
        OriginalBitmap.Height - barQuadro.Position,
        OriginalBitmap.Height - barQuadro.Position
      )
    else if (OriginalBitmap.Width > OriginalBitmap.Height) then
      ABitmap := TBGRABitmap.Create(OriginalBitmap.Width - barQuadro.Position, h)
    else
      ABitmap := TBGRABitmap.Create(w, OriginalBitmap.Height - barQuadro.Position);
    if (FRotateDirection = dirRotateRight) then
      ABitmap.PutImage(0, 0, OriginalBitmap, dmSet);
    if (FRotateDirection = dirRotateLeft) then
    begin
      if (h > OriginalBitmap.Height) then
        h := OriginalBitmap.Height;
      ABitmap.PutImagePart(0, 0, OriginalBitmap, TRect.Create(barQuadro.Position, 0, OriginalBitmap.Width, h), dmSet);
    end;
  end;
  QuadroImage(ABitmap, FRotateDirection);
  FreeObject(ABitmap);
end;

procedure TForm1.QuadroImage(ABitmap: TBGRABitmap; ADirection: TRotateDirection);
var
  x: Integer;

begin
  FreeObject(WorkingBitmap);
  WorkingBitmap := TBGRABitmap.Create(ABitmap);

  if (ABitmap.Width > ABitmap.Height) then
    x := ABitmap.Width + ABitmap.Width
  else
    x := ABitmap.Height + ABitmap.Height;
  WorkingBitmap.SetSize(x, x);
  if (ADirection = dirRotateRight) then
  begin
    WorkingBitmap.PutImage(0, 0, ABitmap, dmSet);
    WorkingBitmap.PutImageAngle(WorkingBitmap.Width - 1, 0, ABitmap, 90);
    WorkingBitmap.PutImageAngle(WorkingBitmap.Width - 1, WorkingBitmap.Height - 1, ABitmap, 180);
    WorkingBitmap.PutImageAngle(0, WorkingBitmap.Height - 1, ABitmap, 270);
  end;
  if (ADirection = dirRotateLeft) then
  begin
    WorkingBitmap.PutImage(x - ABitmap.Width - 1, 0, ABitmap, dmSet);
    WorkingBitmap.PutImageAngle(0, ABitmap.Width - 1, ABitmap, -90);
    WorkingBitmap.PutImageAngle(ABitmap.Width - 1, WorkingBitmap.Height - 1, ABitmap, -180);
    WorkingBitmap.PutImageAngle(WorkingBitmap.Width - 1, x - ABitmap.Width - 1, ABitmap, -270);
  end;
  WorkImage.Picture.Assign(WorkingBitmap);
end;

procedure TForm1.MirrorImage(ADirection: TMirrorDirection; AValue: Integer);
var
  w, h: Integer;
  ABitmap: TBGRABitmap;
begin
  FreeObject(WorkingBitmap);
  WorkingBitmap := TBGRABitmap.Create();
  ABitmap := TBGRABitmap.Create();
  if (ADirection = dirMirrorLeft) or (ADirection = dirMirrorRight) then
  begin
    WorkingBitmap.SetSize(AValue * 2, OriginalBitmap.Height);
    ABitmap.SetSize(AValue, OriginalBitmap.Height);
    if (ADirection = dirMirrorLeft) then
    begin
      ABitmap.PutImage(0, 0, OriginalBitmap, dmSet);
      WorkingBitmap.PutImage(0, 0, ABitmap, dmSet);
      ABitmap.HorizontalFlip();
      WorkingBitmap.PutImage(AValue, 0, ABitmap, dmSet);
    end;
    if (ADirection = dirMirrorRight) then
    begin
      ABitmap.PutImagePart(0, 0, OriginalBitmap, TRect.Create(OriginalBitmap.Width - AValue, 0, OriginalBitmap.Width, OriginalBitmap.Height), dmSet);
      WorkingBitmap.PutImage(AValue, 0, ABitmap, dmSet);
      ABitmap.HorizontalFlip();
      WorkingBitmap.PutImage(0, 0, ABitmap, dmSet);
    end;
  end;
  if (ADirection = dirMirrorUp) or (ADirection = dirMirrorDown) then
  begin
    WorkingBitmap.SetSize(OriginalBitmap.Width, AValue * 2);
    ABitmap.SetSize(OriginalBitmap.Width, AValue);
    if (ADirection = dirMirrorUp) then
    begin
      ABitmap.PutImage(0, 0, OriginalBitmap, dmSet);
      WorkingBitmap.PutImage(0, 0, ABitmap, dmSet);
      ABitmap.VerticalFlip();
      WorkingBitmap.PutImage(0, AValue, ABitmap, dmSet);
    end;
    if (ADirection = dirMirrorDown) then
    begin
      ABitmap.PutImagePart(0, 0, OriginalBitmap, TRect.Create(0, OriginalBitmap.Height - AValue, OriginalBitmap.Width, OriginalBitmap.Height), dmSet);
      WorkingBitmap.PutImage(0, AValue, ABitmap, dmSet);
      ABitmap.VerticalFlip();
      WorkingBitmap.PutImage(0, 0, ABitmap, dmSet);
    end;
  end;
  WorkImage.Picture.Assign(WorkingBitmap);
  FreeObject(ABitmap);
end;

end.
