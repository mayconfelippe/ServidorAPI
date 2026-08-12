program ServidorAPI;

uses
  Forms,
  uPrincipal in 'uPrincipal.pas' {Form1},
  uDM in 'uDM.pas' {DM: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDM, DM);
  Application.Run;
end.
