unit utils;

{$mode delphi}

interface

uses
  Classes, SysUtils;

procedure FreeObject(AObj: TObject);
procedure FreePointer(APoint: Pointer);
function GetProportional(Val1, Val2, New1: Integer): Integer;

implementation

procedure FreeObject(AObj: TObject);
begin
  if (Assigned(AObj)) then
    FreeAndNil(AObj);
  AObj := nil;
end;

procedure FreePointer(APoint: Pointer);
begin
  if (Assigned(APoint)) then
    FreeMemAndNil(APoint);
  APoint := nil;
end;

function GetProportional(Val1, Val2, New1: Integer): Integer;
begin
  Result := Round((Val2 * New1) / Val1);
end;

end.

