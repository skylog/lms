unit BookingWebModule;

interface

uses
  System.SysUtils, System.Classes, Web.HTTPApp, System.IOUtils,
  Data.Win.ADODB, Data.DB;

type
  TWebModule1 = class(TWebModule)
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  private
    ADOConnection: TADOConnection;
    procedure InitializeDatabase;
    procedure SaveBookingToDb(const jsonData: string);
    function LoadBookingsFromDb: string;
    function LoadRoomsFromDb: string;
    function GetFilePathFromRequest(const Path: string): string;
  public
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TWebModule1.InitializeDatabase;
begin
  if Assigned(ADOConnection) and ADOConnection.Connected then
    Exit;

  ADOConnection := TADOConnection.Create(nil);
  ADOConnection.LoginPrompt := False;
  ADOConnection.ConnectionString :=
    'Provider=SQLOLEDB.1;' +
    'Integrated Security=SSPI;' +
    'Initial Catalog=ConferenceDB;' +
    'Data Source=localhost';

  ADOConnection.Connected := True;
end;

procedure TWebModule1.SaveBookingToDb(const jsonData: string);
var
  Query: TADOQuery;
begin
  Query := TADOQuery.Create(nil);
  try
    Query.Connection := ADOConnection;
    Query.SQL.Text := 'INSERT INTO Bookings (JsonData) VALUES (:Data)';
    Query.Parameters.ParamByName('Data').Value := jsonData;
    Query.ExecSQL;
  finally
    Query.Free;
  end;
end;

function TWebModule1.LoadBookingsFromDb: string;
var
  Query: TADOQuery;
  jsonArray: string;
begin
  Query := TADOQuery.Create(nil);
  try
    Query.Connection := ADOConnection;
    Query.SQL.Text := 'SELECT JsonData FROM Bookings ORDER BY CreatedAt DESC';
    Query.Open;

    jsonArray := '[';
    while not Query.Eof do
    begin
      jsonArray := jsonArray + Query.FieldByName('JsonData').AsString;
      Query.Next;
      if not Query.Eof then
        jsonArray := jsonArray + ',';
    end;
    jsonArray := jsonArray + ']';
    Result := jsonArray;
  finally
    Query.Free;
  end;
end;

function TWebModule1.LoadRoomsFromDb: string;
var
  Query: TADOQuery;
  jsonArray: string;
begin
  Query := TADOQuery.Create(nil);
  try
    Query.Connection := ADOConnection;
    Query.SQL.Text := 'SELECT Id, Name, Capacity FROM Rooms ORDER BY Name';
    Query.Open;

    jsonArray := '[';
    while not Query.Eof do
    begin
      jsonArray := jsonArray +
        Format('{"id":%d,"name":"%s","capacity":%d}',
          [Query.FieldByName('Id').AsInteger,
           Query.FieldByName('Name').AsString,
           Query.FieldByName('Capacity').AsInteger]);

      Query.Next;
      if not Query.Eof then
        jsonArray := jsonArray + ',';
    end;
    jsonArray := jsonArray + ']';
    Result := jsonArray;
  finally
    Query.Free;
  end;
end;

function TWebModule1.GetFilePathFromRequest(const Path: string): string;
var
  exeDir, baseDir: string;
begin
  exeDir := ExpandFileName(ExtractFilePath(ParamStr(0)) + '..\..\');
  baseDir := IncludeTrailingPathDelimiter(exeDir + 'public');

  if (Path = '/') or (Path = '') then
    Result := baseDir + 'index.html'
  else if Path = '/form' then
    Result := baseDir + 'booking_form.html'
  else if Path = '/admin' then
    Result := baseDir + 'admin_panel.html'
  else if Path = '/rooms' then
    Result := baseDir + 'rooms.html'
  else
    Result := baseDir + Copy(Path, 2, Length(Path));
end;

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
var
  fileName, jsonData: string;
begin
  if SameText(Request.PathInfo, '/api/bookings') then
  begin
    InitializeDatabase;

    if Request.Method = 'POST' then
    begin
      jsonData := Request.Content;
      SaveBookingToDb(jsonData);

      Response.ContentType := 'application/json';
      Response.Content := '{"status":"ok"}';
      Handled := True;
      Exit;
    end;

    if Request.Method = 'GET' then
    begin
      Response.ContentType := 'application/json';
      Response.Content := LoadBookingsFromDb;
      Handled := True;
      Exit;
    end;
  end
  else if SameText(Request.PathInfo, '/api/rooms') and (Request.Method = 'GET') then
  begin
    InitializeDatabase;
    Response.ContentType := 'application/json';
    Response.Content := LoadRoomsFromDb;
    Handled := True;
    Exit;
  end;

  fileName := GetFilePathFromRequest(Request.PathInfo);

  if FileExists(fileName) then
  begin
    if fileName.EndsWith('.css', True) then
      Response.ContentType := 'text/css'
    else if fileName.EndsWith('.js', True) then
      Response.ContentType := 'application/javascript'
    else
      Response.ContentType := 'text/html; charset=UTF-8';

    Response.Content := TFile.ReadAllText(fileName, TEncoding.UTF8);
  end
  else
  begin
    Response.ContentType := 'text/plain';
    Response.Content := '404 Not Found: ' + Request.PathInfo;
  end;

  Handled := True;
end;

end.

