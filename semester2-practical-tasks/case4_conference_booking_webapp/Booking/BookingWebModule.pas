unit BookingWebModule;

interface

uses
  System.SysUtils, System.Classes, Web.HTTPApp, System.IOUtils;

type
  TWebModule1 = class(TWebModule)
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  private
    function GetFilePathFromRequest(const Path: string): string;
  public
    { Public declarations }
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

function TWebModule1.GetFilePathFromRequest(const Path: string): string;
var
  exeDir, baseDir: string;
begin
  // Получаем путь к исполняемому файлу и поднимаемся на 2 уровня до каталога проекта
  exeDir := ExpandFileName(ExtractFilePath(ParamStr(0)) + '..\..\');
  baseDir := IncludeTrailingPathDelimiter(exeDir + 'public');

  if (Path = '/') or (Path = '') then
    Result := baseDir + 'index.html'
  else if Path = '/form' then
    Result := baseDir + 'booking_form.html'
  else if Path = '/admin' then
    Result := baseDir + 'admin_panel.html'
  else
    Result := baseDir + Copy(Path, 2, Length(Path)); // для CSS и прочих файлов
end;

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
var
  fileName: string;
begin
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
