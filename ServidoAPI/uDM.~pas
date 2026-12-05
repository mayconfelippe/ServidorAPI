unit uDM;

interface

uses
  SysUtils, Classes, ZConnection, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset;

type
  TDM = class(TDataModule)
    zCon: TZConnection;
    zQry: TZQuery;
  private
    { Private declarations }
  public
    { Public declarations }
    function ClientesJSON(AId: Integer): string;
  end;

var
  DM: TDM;

implementation

{$R *.dfm}
function TDM.ClientesJSON(AId: Integer): string;
var
  JSON: string;
  Primeiro: Boolean;
begin
  JSON := '[';
  Primeiro := True;

  zQry.Close;

  if AId > 0 then
  begin
    zQry.SQL.Text :=
      'SELECT ID, NOME, CPF ' +
      'FROM CLIENTES ' +
      'WHERE ID = :ID';

    zQry.ParamByName('ID').AsInteger := AId;
  end
  else
  begin
    zQry.SQL.Text :=
      'SELECT ID, NOME, CPF ' +
      'FROM CLIENTES ' +
      'ORDER BY ID';
  end;

  zQry.Open;

  while not zQry.Eof do
  begin
    if not Primeiro then
      JSON := JSON + ',';

    JSON := JSON +
      '{' +
      '"id":' + IntToStr(zQry.FieldByName('ID').AsInteger) + ',' +
      '"nome":"' + zQry.FieldByName('NOME').AsString + '",' +
      '"cpf":"' + zQry.FieldByName('CPF').AsString + '"' +
      '}';

    Primeiro := False;

    zQry.Next;
  end;

  zQry.Close;

  JSON := JSON + ']';

  Result := JSON;
end;
end.
