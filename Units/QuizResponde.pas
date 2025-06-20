unit QuizResponde;

interface

uses
  System.SysUtils, System.Generics.Collections,Classes, System.Generics.Defaults;


type
  // Estrutura para uma única questão do quiz
  TQuizQuestoes = record
    PalavraInglish : string;
    RespondaCorreta : string;
    Opcoes : TArray<string>;
  end;

  // Nossa classe principal do Quiz
  TQuizResponde = class
    private
      FQuestoes : TList<TPair<string, string>>;
      FTodasTraducoes : TStringList;
      FQuestaoAtual: TQuizQuestoes;
      FContadorAcertos: Integer;
      FContadorTotal: Integer;
       function GerarOpcoesAleatorias(ACorrectAnswer: string): TArray<string>;

    public
      constructor Create(AQuizVocabulario: TDictionary<string, string>);
      destructor Destroy; override;
      procedure ProximaQuestao;
      function VerificarResposta(const RespondaDada: string): Boolean;
      function QuizConcluido: Boolean;

      // Propriedades para o formulário saber o que exibir
      property QuestaoAtual: TQuizQuestoes read FQuestaoAtual;
      property ContadorAcertos: Integer read FContadorAcertos;
      property ContadorTotal: Integer read FContadorTotal;

  end;

implementation

{ TQuizResponde }

constructor TQuizResponde.Create(AQuizVocabulario: TDictionary<string, string>);
var
  LPair: TPair<string, string>;
begin
  inherited Create;
  FQuestoes := TList<TPair<string, string>>.Create;
  FTodasTraducoes := TStringList.Create;

  // Preenche a lista de questões e a lista de todas as traduções
  for LPair in AQuizVocabulario do
  begin
    FQuestoes.Add(LPair);
    FTodasTraducoes.Add(LPair.Value);
  end;

  FContadorAcertos := 0;
  FContadorTotal := FQuestoes.Count;

  // Embaralha a lista de questões para o quiz ser diferente a cada vez
  FQuestoes.Sort(TComparer<TPair<string, string>>.Construct(
    function(const L, R: TPair<string, string>): Integer
    begin
      Result := Random(2) * 2 - 1; // Retorna -1 ou 1 aleatoriamente
    end));
end;

destructor TQuizResponde.Destroy;
begin

  FQuestoes.Free;
  FTodasTraducoes.Free;
  inherited Destroy;

end;

function TQuizResponde.GerarOpcoesAleatorias( ACorrectAnswer: string): TArray<string>;
var
  LOpcoes: TList<string>;
  LPalavrasAleatorias: string;
begin
  LOpcoes := TList<string>.Create;

  try
    LOpcoes.Add(ACorrectAnswer); // Adiciona a resposta certa

    // Adiciona duas respostas erradas e aleatórias
    while LOpcoes.Count < 3 do
    begin
      // Pega uma palavra aleatória de toda a lista de traduções
      LPalavrasAleatorias := FTodasTraducoes[Random(FTodasTraducoes.Count)];
      // Garante que a palavra aleatória não seja a correta e nem já tenha sido adicionada
      if (LPalavrasAleatorias <> ACorrectAnswer) and (not LOpcoes.Contains(LPalavrasAleatorias)) then
      begin
        LOpcoes.Add(LPalavrasAleatorias);
      end;
    end;

    // Embaralha as 3 opções para que a resposta certa não seja sempre a primeira
    LOpcoes.Sort(TComparer<string>.Construct(
      function(const L, R: string): Integer
      begin
        Result := Random(2) * 2 - 1;
      end));

    Result := LOpcoes.ToArray;
  finally
    LOpcoes.Free;
  end;

end;

// Prepara a próxima questão para ser exibida
procedure TQuizResponde.ProximaQuestao;
var
  LQuestaoPair: TPair<string, string>;
begin
  if FQuestoes.Count = 0 then
    Exit;

  LQuestaoPair := FQuestoes[0];
  FQuestaoAtual.PalavraInglish := LQuestaoPair.Key;
  FQuestaoAtual.RespondaCorreta := LQuestaoPair.Value;
  FQuestaoAtual.Opcoes := GerarOpcoesAleatorias(FQuestaoAtual.RespondaCorreta);

end;

function TQuizResponde.QuizConcluido: Boolean;
begin
  Result := FQuestoes.Count = 0;
end;

// Verifica se a resposta do usuário está certa
function TQuizResponde.VerificarResposta(const RespondaDada: string): Boolean;
var
  LQuestaoParaMover: TPair<string, string>;
begin
  Result := RespondaDada = FQuestaoAtual.RespondaCorreta;

  if Result then // Se acertou
  begin
    Inc(FContadorAcertos);
    FQuestoes.Delete(0); // Remove a questão da lista
  end
  else // Se errou
  begin
    // Move a questão para o final da lista para ser perguntada de novo
    LQuestaoParaMover := FQuestoes[0];
    FQuestoes.Delete(0);
    FQuestoes.Add(LQuestaoParaMover);
  end;

end;

end.
