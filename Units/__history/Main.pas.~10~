unit Main;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, System.ImageList, FMX.ImgList, FMX.TabControl,
  FMX.Objects, FMX.Layouts, System.Actions, FMX.ActnList, FMX.Memo.Types,
  FMX.ScrollBox, FMX.Memo, FMX.Effects, TextoProcesso, QuizResponde, System.Generics.Collections;

type
  TFormMain = class(TForm)
    PnlBackGroud: TPanel;
    StyleBook1: TStyleBook;
    ImageList1: TImageList;
    Rectangle1: TRectangle;
    LabNav: TLayout;
    Rectangle2: TRectangle;
    GridPanelLayout1: TGridPanelLayout;
    BtnConverteTexto: TCornerButton;
    BtnVocabulario: TCornerButton;
    TabControl1: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    Rectangle4: TRectangle;
    Rectangle3: TRectangle;
    Rectangle5: TRectangle;
    ActionList1: TActionList;
    Action1: TAction;
    AcTab1: TChangeTabAction;
    Label1: TLabel;
    Image1: TImage;
    Label3: TLabel;
    MemoTextoIngles: TMemo;
    BtnGeraQuiz: TButton;
    Label2: TLabel;
    Image2: TImage;
    Label4: TLabel;
    lblPalavraIngles: TLabel;
    BtnResposta1: TButton;
    BtnResposta3: TButton;
    BtnResposta2: TButton;
    ShadowEffect1: TShadowEffect;
    ShadowEffect2: TShadowEffect;
    ShadowEffect3: TShadowEffect;
    ShadowEffect4: TShadowEffect;
    lblContador: TLabel;
    lblFeedback: TLabel;
    Timer1: TTimer;
    procedure BtnConverteTextoClick(Sender: TObject);
    procedure BtnVocabularioClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BtnGeraQuizClick(Sender: TObject);
    procedure BtnResposta1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
    ContadorErro : integer;
    FProcessor: TTextoProcesso;
    FQuizManager: TQuizResponde;
    procedure AtualizarSelecaoMenu(BotaoSelecionado: TCornerButton);
    procedure AtualizarTelaQuiz;
  public
    { Public declarations }
  end;

var
  FormMain: TFormMain;

implementation

const
  ContadorMaxErro = 3;


const
  // Índices do ImageList para o botão de Texto
  cIdxTextoInativo = 0;
  cIdxTextoAtivo = 2;

  // Índices do ImageList para o botão de Vocabulário
  cIdxVocabularioInativo = 1;
  cIdxVocabularioAtivo = 3;

{$R *.fmx}

procedure TFormMain.AtualizarSelecaoMenu(BotaoSelecionado: TCornerButton);
begin
  // 1. Primeiro, coloca TODOS os botões no estado INATIVO
  BtnConverteTexto.ImageIndex := cIdxTextoInativo;
  BtnVocabulario.ImageIndex := cIdxVocabularioInativo;
  // Se você adicionar mais botões no futuro, apenas adicione a linha para desativá-los aqui.

  // 2. Agora, ativa APENAS o botão que foi selecionado
  if BotaoSelecionado = BtnConverteTexto then
    BtnConverteTexto.ImageIndex := cIdxTextoAtivo
  else if BotaoSelecionado = BtnVocabulario then
    BtnVocabulario.ImageIndex := cIdxVocabularioAtivo;
end;

procedure TFormMain.AtualizarTelaQuiz;
begin
  if FQuizManager = nil then Exit;

  // Pede a próxima questão para o gerenciador
  FQuizManager.ProximaQuestao;

  // Atualiza os componentes visuais com os dados da Questão Atual
  lblPalavraIngles.Text := FQuizManager.QuestaoAtual.PalavraInglish;
  BtnResposta1.Text := FQuizManager.QuestaoAtual.Opcoes[0];
  BtnResposta2.Text := FQuizManager.QuestaoAtual.Opcoes[1];
  BtnResposta3.Text := FQuizManager.QuestaoAtual.Opcoes[2];

  // Atualiza o contador
  lblContador.Text := Format('%d/%d', [FQuizManager.ContadorAcertos, FQuizManager.ContadorTotal]);
end;

procedure TFormMain.BtnConverteTextoClick(Sender: TObject);
begin
  AtualizarSelecaoMenu(Sender as TCornerButton);
  //TabControl1.GotoVisibleTab(0);
  AcTab1.Execute;
end;

procedure TFormMain.BtnGeraQuizClick(Sender: TObject);
var
  TextoMemo: string;
  QuizVocabulario: TVocabularioDicionario;
begin
  TextoMemo := MemoTextoIngles.Text;

  if TextoMemo.IsEmpty then
  begin
    ShowMessage('Por favor, insira um texto no campo.');
    Exit;
  end;

  // Chama o nosso processador para fazer todo o trabalho pesado!
  QuizVocabulario := FProcessor.ExtraiQuizVocabulario(TextoMemo);

  // Se não encontrou palavras, avisa e para
  if QuizVocabulario.Count < 3 then
  begin
    ShowMessage('São necessárias pelo menos 3 palavras com tradução no texto para iniciar o quiz.');
    QuizVocabulario.Free;
    Exit;
  end;

  // Libera qualquer quiz manager antigo, se existir
  FQuizManager.Free;
  FQuizManager := TQuizResponde.Create(QuizVocabulario);
  QuizVocabulario.Free; // O QuizManager já tem os dados, podemos liberar este

  // Prepara e exibe a primeira questão
  AtualizarTelaQuiz;
  lblFeedback.Text := '';

  // 3. Mudar para a tela do Quiz
  // Assumindo que você usa um TTabControl para as telas
  AtualizarSelecaoMenu(BtnVocabulario);
  TabControl1.GotoVisibleTab(1);

end;

procedure TFormMain.BtnResposta1Click(Sender: TObject);
var
  LRespostaUsuario: string;
  LAcertou: Boolean;
  LPalavraCerta: string;
  LPalavaIngles : string;
begin
  if (FQuizManager = nil) or (not Timer1.Enabled) then
  begin
    LRespostaUsuario := (Sender as TButton).Text;
    LPalavraCerta := FQuizManager.QuestaoAtual.RespondaCorreta; // Pega a resposta certa
    LPalavaIngles := FQuizManager.QuestaoAtual.PalavraInglish;

    LAcertou := FQuizManager.VerificarResposta(LRespostaUsuario);

    // Desativa os botões para evitar cliques múltiplos
    BtnResposta1.Enabled := False;
    BtnResposta2.Enabled := False;
    BtnResposta3.Enabled := False;

    // Mostra o Label de feedback
    lblFeedback.Visible := True;

    if LAcertou then
    begin
      // Formata a mensagem de SUCESSO e define a cor VERDE
      lblFeedback.Text := Format('CORRETO ( %s -> %s )', [LPalavaIngles, LPalavraCerta]);
      lblFeedback.TextSettings.Font.Family := 'Verdana'; // Use a fonte que preferir
      lblFeedback.TextSettings.FontColor := TAlphaColorRec.Green;
    end
    else
    begin
      // Formata a mensagem de ERRO e define a cor VERMELHA
      lblFeedback.Text := Format('ERRADO ( %s -> %s )', [LPalavaIngles, LPalavraCerta]);
      lblFeedback.TextSettings.Font.Family := 'Verdana';
      lblFeedback.TextSettings.FontColor := TAlphaColorRec.Red;
    end;

    // Ativa o Timer para criar a pausa
    Timer1.Enabled := True;
  end;

end;

procedure TFormMain.BtnVocabularioClick(Sender: TObject);
begin
  AtualizarSelecaoMenu(Sender as TCornerButton);
  TabControl1.GotoVisibleTab(1);
  //AcTab1.Execute;
end;

procedure TFormMain.FormCreate(Sender: TObject);
begin
  FProcessor := TTextoProcesso.Create;
  TabControl1.ActiveTab := TabItem1;
end;

procedure TFormMain.FormDestroy(Sender: TObject);
begin
  FProcessor.Free;
end;

procedure TFormMain.Timer1Timer(Sender: TObject);
begin
  // 1. Desativa o Timer para que ele só execute uma vez
  Timer1.Enabled := False;

  // 3. Reativa os botões para a próxima pergunta
  BtnResposta1.Enabled := True;
  BtnResposta2.Enabled := True;
  BtnResposta3.Enabled := True;

  // 4. Verifica se o quiz terminou
  if FQuizManager.QuizConcluido then
  begin
    ShowMessage('Parabéns! Você concluiu todo o vocabulário!');
    AtualizarSelecaoMenu(BtnConverteTexto);
    AcTab1.Execute;
  end
  else
  begin
    // Se não terminou, carrega a próxima questão
    AtualizarTelaQuiz;
  end;
end;

end.
