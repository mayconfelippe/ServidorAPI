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
    procedure IdHTTPServer1CommandOther(Thread: TIdPeerThread;
      const asCommand, asData, asVersion: String);
  private
    { Private declarations }
  function Autenticar(ARequestInfo: TIdHTTPRequestInfo): Boolean;
  function ValidarApiKey(ARequestInfo: TIdHTTPRequestInfo): Boolean;
  function ValidarToken(ARequestInfo: TIdHTTPRequestInfo): Boolean;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses uDM;

{$R *.dfm}

procedure TForm1.IdHTTPServer1CommandGet(
  AThread: TIdPeerThread;
  ARequestInfo: TIdHTTPRequestInfo;
  AResponseInfo: TIdHTTPResponseInfo);
var
  IdCliente: Integer;
  IdTexto, Opcao: string;
begin
  Opcao := 'Token';
  ShowMessage(ARequestInfo.RawHeaders.Text);

  if Opcao = 'Login/Senha' then
  begin
    if not Autenticar(ARequestInfo) then //login e senha
    begin
      AResponseInfo.ResponseNo := 401;
      AResponseInfo.ResponseText := 'Unauthorized';
      AResponseInfo.ContentType := 'application/json';
      AResponseInfo.ContentText :=
       '{"erro":"Usuario ou senha invalidos"}';

      Exit;
    end;
  end;

  if Opcao = 'Key' then
  begin
    if not ValidarApiKey(ARequestInfo) then  // chave da api
    begin
      AResponseInfo.ResponseNo := 401;
      AResponseInfo.ResponseText := 'Unauthorized';
      AResponseInfo.ContentType := 'application/json';
      AResponseInfo.ContentText :=
        '{"erro":"API Key invalida ou nao informada"}';

      Exit;
    end;
  end;

  if Opcao = 'Token' then
  begin
    if not ValidarToken(ARequestInfo) then
    begin
      AResponseInfo.ResponseNo := 401;
      AResponseInfo.ResponseText := 'Unauthorized';
      AResponseInfo.ContentType := 'application/json';
      AResponseInfo.ContentText :=
        '{"erro":"Token invalido ou nao informado"}';

      Exit;
    end;
  end;
  
  if ARequestInfo.Document = '/clientes' then
  begin
    IdCliente := 0;

    IdTexto := ARequestInfo.Params.Values['id'];

    if IdTexto <> '' then
    begin
      if not TryStrToInt(IdTexto, IdCliente) then
      begin
        AResponseInfo.ResponseNo := 400;
        AResponseInfo.ContentType := 'application/json';
        AResponseInfo.ContentText :=
          '{"erro":"ID invalido"}';
        Exit;
      end;
    end;

    AResponseInfo.ResponseNo := 200;
    AResponseInfo.ContentType := 'application/json';

    AResponseInfo.ContentText :=
      DM.ClientesJSON(IdCliente);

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

function TForm1.Autenticar(ARequestInfo: TIdHTTPRequestInfo): Boolean;
var
  Usuario: string;
  Senha: string;
begin
  Result := False;

  Usuario := ARequestInfo.AuthUsername;
  Senha := ARequestInfo.AuthPassword;

  if (Usuario = 'admin') and (Senha = '123456') then
    Result := True;
end;

function TForm1.ValidarApiKey(
  ARequestInfo: TIdHTTPRequestInfo): Boolean;
var
  ApiKey: string;
begin
  Result := False;

  ApiKey := ARequestInfo.RawHeaders.Values['X-API-Key'];

  if ApiKey = 'ABC123456' then
    Result := True;
end;
procedure TForm1.IdHTTPServer1CommandOther(Thread: TIdPeerThread;
  const asCommand, asData, asVersion: String);
  var
  Usuario: string;
  Senha: string;
begin
//  Usuario := asCommand.;
end;

function TForm1.ValidarToken(
  ARequestInfo: TIdHTTPRequestInfo): Boolean;
var
  Authorization: string;
begin
  Authorization :=
    Trim(ARequestInfo.RawHeaders.Values['Authorization']);

  Result :=
    Authorization = 'Bearer TOKEN-ABC123456';
end;
end.
