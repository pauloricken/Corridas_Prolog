# Log de Corridas de Rua - Sistema de Cálculo Baseado em Regras (Prolog)

## Visão Geral do Projeto

Este simples projeto consiste em um **Sistema de Log de Corridas de Rua** implementado em **Prolog (SWI-Prolog)**. Seu principal objetivo é demonstrar a aplicação de um motor de regras para o cálculo do preço total de uma corrida, simulando um cenário de transporte ou serviço de entrega.

O sistema realiza as seguintes funções:
*   **Registro de Corridas:** Permite a entrada de dados essenciais como distância, duração, horário e região.
*   **Cálculo Dinâmico de Preço:** Utiliza um conjunto de regras de negócio para determinar o valor final, incluindo:
    *   Tarifa base.
    *   Custo proporcional por quilômetro e por minuto.
    *   **Multiplicadores Dinâmicos** baseados em horário de pico e região (central/periférica).
    *   Taxa de serviço fixa.
*   **Rastreabilidade (Explicação):** Fornece uma trilha de auditoria, listando explicitamente quais regras de negócio foram acionadas para compor o resultado final.

## Requisitos

Para executar o sistema, é necessário ter instalado:

*   **SWI-Prolog** (versão 9.1 utilizada).

## Estrutura do Repositório

O projeto está organizado nos seguintes módulos, cada um com uma responsabilidade clara:

| Arquivo | Descrição |
| :--- | :--- |
| `main.pl` | **Módulo Principal:** Contém o menu de interação, a orquestração do fluxo de cálculo e a exibição do *banner* inicial. |
| `kb.pl` | **Base de Conhecimento (Knowledge Base):** Armazena os parâmetros configuráveis do sistema, como valores monetários, multiplicadores e domínios de dados (e.g., `central`, `peripheral`). |
| `rules.pl` | **Motor de Regras:** Define as regras de negócio e a lógica de cálculo que determinam o preço total da corrida. |
| `ui.pl` | **Interface do Usuário:** Gerencia a interação com o usuário, solicitando os dados de entrada e realizando o *assert* dos fatos na memória da sessão. |
| `explain.pl` | **Módulo de Explicação:** Responsável por rastrear e exibir a trilha de regras acionadas (`explainability`) para justificar o resultado do cálculo. |
| `E2E_test.txt` | **Evidência de Teste:** Transcrição de um exemplo de teste ponta-a-ponta (E2E) realizado no console. |
| `README.md` | Este arquivo de documentação. |

## Como Executar o Sistema

Execute os passos abaixo para iniciar e interagir com o sistema:

1.  **Abertura:** Salve todos os arquivos do projeto em um único diretório.
2.  **Carregamento:** Abra o console do SWI-Prolog no diretório do projeto.
3.  **Compilação:** No *prompt* do Prolog (`?-`), carregue o arquivo principal:
    ```prolog
    ?- [main].
    ```
4.  **Início:** Após o carregamento, o **Menu Principal** será exibido automaticamente.

## Exemplo de Uso (Fluxo Típico)

O fluxo de uso é simples e direto:

1.  No menu, escolha a opção `1` para **Executar consulta (registrar corrida e calcular)**.
2.  O sistema solicitará os seguintes dados de entrada:
    *   Distância em km (ex.: `3.5`)
    *   Duração em minutos (ex.: `12`)
    *   Hora de início (formato 24h, de `0` a `23`)
    *   Região (`central` ou `peripheral`)
3.  O sistema processará os dados e imprimirá o **Total da corrida** (ex.: `R$ 7.25`) e, em seguida, listará as regras acionadas na seção de **Explicação**.

## Limitações e Configurações

*   **Persistência:** Os fatos e dados registrados persistem apenas na memória durante a sessão ativa do Prolog. Não há armazenamento permanente.
*   **Invariantes:** O sistema garante um invariante simples: o valor total da corrida nunca será negativo (ajustado ao mínimo se necessário).
*   **Configuração:** Todos os valores de parâmetros (tarifas, taxas e multiplicadores) podem ser facilmente modificados no arquivo `kb.pl`.

## Autores

*   **Paulo Vitor Ricken**
*   **Josué Maas**