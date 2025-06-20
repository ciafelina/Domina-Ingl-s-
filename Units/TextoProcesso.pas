unit TextoProcesso;

interface

uses
  System.SysUtils, System.Generics.Collections, System.RegularExpressions, System.IOUtils, System.Classes;



type

  // Define um tipo para nosso dicionário de vocabulário, para clareza
  TVocabularioDicionario = TDictionary<string, string>;

  TTextoProcesso = class
    private
      FVocabulario: TVocabularioDicionario;  //Dicionário para guardar nosso arquivo Vocabulario.txt
      HashConsulta : THashSet<string>;
      ArquivoVocabulario: string;
      procedure MontaListaPalavras;
      procedure CarregaVocabularioFromFile(const AFileName: string);  //método para carregar o arquivo

    public
      constructor Create;
      destructor Destroy; override;
      function ExtraiQuizVocabulario(const AText: string): TVocabularioDicionario;
  end;

implementation


{ TTextoProcesso }

// Lê o arquivo linha por linha e preenche o nosso dicionário FVocabulario
procedure TTextoProcesso.CarregaVocabularioFromFile(const AFileName: string);
var
  Arquivo: string;
  LLines: TStringList;
  LLine: string;
  LParts: TArray<string>;
begin
  Arquivo := TPath.Combine(ExtractFilePath(ParamStr(0)), AFileName);

  if not TFile.Exists(Arquivo) then
    raise Exception.CreateFmt('Arquivo de vocabulário "%s" não encontrado!', [Arquivo]);

  LLines := TStringList.Create;
  try
    LLines.LoadFromFile(Arquivo, TEncoding.UTF8);
    FVocabulario.Clear;

    for LLine in LLines do
    begin
      if not string.IsNullOrWhiteSpace(LLine) then
      begin
        LParts := LLine.Split([';']);
        if Length(LParts) = 2 then
        begin
          // Chave: palavra em inglês / Valor: tradução em português
          FVocabulario.AddOrSetValue(LParts[0].Trim.ToLower, LParts[1].Trim);
        end;
      end;
    end;
  finally
    LLines.Free;
  end;
end;

constructor TTextoProcesso.Create;
var
  LBaseFolder: string;
begin
  inherited Create;
  // Inicializa e constrói a lista de palavras a serem ignoradas
  HashConsulta := THashSet<string>.Create;
  FVocabulario := TVocabularioDicionario.Create;

  // Pega caminho do arquivo do Vocabulario.
  LBaseFolder := ExtractFilePath(ParamStr(0));
  LBaseFolder := TPath.GetDirectoryName(ExcludeTrailingPathDelimiter(LBaseFolder));
  ArquivoVocabulario := TPath.Combine(LBaseFolder, 'Vocabulario\Vocabulario.txt');

  MontaListaPalavras;
  CarregaVocabularioFromFile(ArquivoVocabulario);  // Carrega o dicionário na criação
end;

destructor TTextoProcesso.Destroy;
begin
  HashConsulta.Free;
  FVocabulario.Free;
  inherited;
end;

// Agora retorna um TDictionary com as palavras do texto e suas traduções
function TTextoProcesso.ExtraiQuizVocabulario( const AText: string): TVocabularioDicionario;
var
  LCleanText: string;
  LWords: TArray<string>;
  LWord: string;
  LTranslation: string;
begin
  // Cria um novo dicionário para o resultado
  Result := TVocabularioDicionario.Create;

  LCleanText := AText.ToLower;
  LCleanText := TRegEx.Replace(LCleanText, '[^a-z\s]', '');

  LWords := LCleanText.Split([' '], TStringSplitOptions.ExcludeEmpty);

  for LWord in LWords do
  begin
    // Se a palavra NÃO for uma stop word...
    if not HashConsulta.Contains(LWord) then
    begin
      // ...e se ela existir no nosso dicionário principal (FVocabulary)...
      if FVocabulario.TryGetValue(LWord, LTranslation) then
      begin
        // ...adicionamos o par (inglês, português) ao dicionário de resultado.
        // AddOrSetValue já garante que não teremos palavras em inglês duplicadas.
        Result.AddOrSetValue(LWord, LTranslation);
      end;
    end;
  end;
end;

procedure TTextoProcesso.MontaListaPalavras;
begin
  HashConsulta.AddRange([
    'a', 'an', 'the', 'in', 'on', 'at', 'for', 'to', 'of', 'by', 'is', 'am', 'are',
    'was', 'were', 'be', 'have', 'has', 'had', 'do', 'does', 'did',
    'and', 'but', 'or', 'so', 'if', 'that', 'it', 'he', 'she', 'they', 'we', 'you', 'i',
    'me', 'my', 'his', 'her', 'its', 'our', 'your', 'their', 'them', 'this', 'these',
    'that', 'those', 'from', 'as', 'up', 'out',
    'further', 'then', 'once', 'here', 'there', 'when', 'where', 'why', 'how',
    'all', 'other', 'some', 'such',
    'no', 'nor', 'not', 'only', 'own', 'same', 'so', 'than', 'too', 'very', 's', 't',  'don', 'now'
  ]);
end;

end.
