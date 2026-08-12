unit uPrincipal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, IdBaseComponent, IdComponent, IdTCPServer,
  IdCustomHTTPServer, IdHTTPServer;

type
  TForm1 = class(TForm)
    btnIniciar: TButton;
    btnParar: TButton;
    MemoLog: TMemo;
    Label1: TLabel;
    IdHTTPServer1: TIdHTTPServer;
    procedure IdHTTPServer1CommandGet(AThread: TIdPeerThread;
      ARequestInfo: TIdHTTPRequestInfo;
      AResponseInfo: TIdHTTPResponseInfo);
    procedure btnIniciarClick(Sender: TObject);
    procedure btnPararClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.IdHTTPServer1CommandGet(AThread: TIdPeerThread;
  ARequestInfo: TIdHTTPRequestInfo; AResponseInfo: TIdHTTPResponseInfo);
begin
  if ARequestInfo.Document = '/clientes' then
  begin
    AResponseInfo.ResponseNo := 200;
    AResponseInfo.ContentType := 'application/json';
    AResponseInfo.ContentText :=
      '[{"id":1,"nome":"Joao"},' +
       '{"id":2,"nome":"Maria"}]';

    Exit;
  end;

  AResponseInfo.ResponseNo := 404;
  AResponseInfo.ContentType := 'application/json';
  AResponseInfo.ContentText :=
    '{"erro":"Endpoint nao encontrado"}';
end;

procedure TForm1.btnIniciarClick(Sender: TObject);
begin
  IdHTTPServer1.DefaultPort := 8080;
  IdHTTPServer1.Active := True;

  MemoLog.Lines.Add('Servidor iniciado na porta 8080');
end;
procedure TForm1.btnPararClick(Sender: TObject);
begin
  IdHTTPServer1.Active := False;

  MemoLog.Lines.Add('Servidor parado');
end;

end.
