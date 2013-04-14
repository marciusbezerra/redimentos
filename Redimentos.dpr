program Redimentos;

uses
  Forms,
  Lista in 'Lista.pas' {Form1},
  Rel1 in 'Rel1.pas' {fmRel1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
