program DominaIngles;

uses
  System.StartUpCopy,
  FMX.Forms,
  Main in '..\Units\Main.pas' {FormMain},
  TextoProcesso in '..\Units\TextoProcesso.pas',
  QuizResponde in '..\Units\QuizResponde.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
