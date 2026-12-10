# Domina Inglês

[Português (Brasil)](#português-brasil)

Domina Inglês is a desktop application for practicing English vocabulary. Built with Delphi and FireMonkey, it presents a multiple-choice quiz with Portuguese translations.

- Start a quiz from vocabulary with at least three translated words.
- Choose from three answers and see feedback after each question.
- Track the number of correct answers as you complete the quiz.

## Português (Brasil)

Domina Inglês é um aplicativo desktop para praticar vocabulário em inglês. A interface em Delphi e FireMonkey apresenta perguntas de múltipla escolha com traduções para o português.

- Inicie um quiz com pelo menos três palavras traduzidas.
- Escolha entre três alternativas e receba feedback ao responder.
- Acompanhe a quantidade de acertos ao longo do exercício.

## Run locally · Execução local

**EN** — Open [DominaIngles.dproj](EXE/DominaIngles.dproj) in Delphi with FireMonkey, then build and run it. The [example vocabulary](Vocabulario/Vocabulario.txt) shows how words and translations are organized.

**PT-BR** — Abra [DominaIngles.dproj](EXE/DominaIngles.dproj) no Delphi com FireMonkey, compile e execute. O [exemplo de vocabulário](Vocabulario/Vocabulario.txt) mostra como as palavras e traduções estão organizadas.

## Source · Código-fonte

- Main screen and quiz flow / Tela principal e fluxo do quiz. [Main.pas](Units/Main.pas)
- Question and answer logic / Lógica de perguntas e respostas. [QuizResponde.pas](Units/QuizResponde.pas)
- Vocabulary text processing / Processamento do texto de vocabulário. [TextoProcesso.pas](Units/TextoProcesso.pas)
