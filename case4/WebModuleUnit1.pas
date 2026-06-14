unit WebModuleUnit1;

interface

uses
  System.SysUtils,
  System.Classes,
  Web.HTTPApp;

type
  TWebModule1 = class(TWebModule)
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  private
  public
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
begin
  Response.ContentType := 'text/html; charset=utf-8';
  Response.Content :=
    '<html>' +
    '<head><title>WEB-приложение Delphi</title></head>' +
    '<body>' +
    '<h1>WEB-приложение "Заявки клиентов"</h1>' +
    '<p>Приложение создано с использованием Delphi 10.2, IIS и MS SQL Server.</p>' +
    '<p>База данных содержит клиентов, статусы заявок и заявки клиентов.</p>' +
    '</body>' +
    '</html>';

  Handled := True;
end;

end.