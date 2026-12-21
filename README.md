# Fulfillment & Service Operations Dashboard + Daily Routine

> Portfolio case · Power BI · DAX · Power Query · PBIP · Electronics retail logistics

## English

### Context

This portfolio case describes a Power BI dashboard and a daily operating routine for monitoring fulfillment and technical-assistance operations across fictional electronics retail units (distribution centers and stores), comparing work done by the own team with work done by partner networks. Its intended audience is operations managers in distribution centers and stores.

### Problem

Fulfillment monitoring needs to bring operation mix, shipped orders, on-time completion, capacity, daily targets for shipped orders and repairs, actuals, and operational follow-up into a shared view. The daily routine also needs to surface the action plan, reasons for backlog or restrictions, and actions to take. This case defines those monitoring needs; it does not claim that every described function is deployed or in live use.

### Solution

The dashboard concept covers own-team versus partner operation mix and share, the queue handled by the own team versus the accredited partner network, orders shipped and repairs completed, on-time completion rate, and daily capacity, target, and actuals. Targets are considered on business days only. The operational breakdown covers store replenishment shipping, e-commerce orders, technical assistance, and returns handling.

Returns and rework pages are described for causes, SKU categories, performance, and 2025 vs. 2026 comparison matrices, supported by description mapping. The daily routine is intended to review the unit view, identify reasons or restrictions, and record an action plan. The brief does not specify further operating steps or measured results.

### Data flow and architecture

The described flow starts with a daily unit spreadsheet. Power Query prepares the source data for a star-schema model. DAX supplies the calculations used by the Power BI report, which presents operational monitoring views. PBIP is the project format named for the report/model work. This is a logical architecture based on the case brief; detailed table definitions, relationships, refresh setup, and deployment configuration are not provided.

`Daily unit spreadsheet → Power Query → Star-schema model → DAX measures → Power BI dashboard`

**Package artifacts:** [P2 interactive demo](https://viniciusfreitas0.github.io/cases/p2-fulfillment-operations/#demo) · [Model diagram](model/model.png) · [DAX measures](dax/measures.dax) · [Power Query example](power-query/prepare_unit_daily.m) · [Synthetic sample](samples/fulfillment_orders_synthetic.csv). The demo and examples are illustrative, not a production PBIP project.

### Technical decisions

The design uses a star-schema model to organize reporting data, Power Query for data preparation, and DAX for report calculations. The daily unit spreadsheet is the stated input. PBIP is named as the Power BI project format. The described report separates store replenishment, e-commerce, technical assistance, returns, and rework views so operational monitoring can be examined by activity. No specific model schema, formula, connector, gateway, or deployment choice is asserted here.

### Evidence and outcome

The deliverable described by this case is a Power BI dashboard concept with a daily routine for fulfillment monitoring, own-team-versus-partner comparison, operational breakdowns, and returns/rework analysis. No verified usage, service-level improvement, time saved, cost reduction, or other outcome is supplied. **[IMPACT TO FILL WITH VERIFIED EVIDENCE]**

### Privacy, limitations, and reproducibility

All example data are 100% synthetic. No real names, credentials, file paths, or system URLs are included. Units are fictional. Any future demo or sample files should remain synthetic and must not expose operational or personal information. The case brief does not provide real source files, a complete data dictionary, DAX definitions, refresh or deployment instructions, or independently verified impact.

To reproduce the described approach, prepare a synthetic daily unit spreadsheet, transform it with Power Query, define a star-schema model, add DAX calculations for the stated indicators, and assemble the Power BI pages and daily review routine. Apply business-day logic to daily targets. Map descriptions for the returns/rework matrices. Validate measures and mappings against synthetic test cases before presenting results. This outline is a reproducibility guide, not a claim that source files or a runnable PBIP project are included.

## Português (Brasil)

### Contexto

Este case de portfólio descreve um dashboard em Power BI e uma rotina operacional diária para acompanhar operações de expedição e assistência técnica em unidades fictícias de varejo de eletrônicos (centros de distribuição e lojas), comparando o trabalho da equipe própria com o das redes parceiras. O público previsto são gestores de operação de centros de distribuição e lojas.

### Problema

O acompanhamento da expedição precisa reunir em uma visão compartilhada o mix de operações, os pedidos expedidos, a conclusão no prazo, a capacidade, as metas diárias de pedidos expedidos e reparos, os realizados e o acompanhamento operacional. A rotina diária também precisa destacar o plano de ação, os motivos de fila ou restrições e as ações a tomar. Este case define essas necessidades de acompanhamento; não afirma que todas as funções descritas estejam implantadas ou em uso.

### Solução

O conceito de dashboard contempla o mix e a participação das operações da equipe própria e de parceiros, a fila atendida pela equipe própria versus a rede credenciada de parceiros, pedidos expedidos e reparos concluídos, taxa de conclusão no prazo, além de capacidade, meta e realizado diário. As metas consideram somente dias úteis. A visão operacional é dividida entre expedição de reposição de lojas, pedidos de e-commerce, assistência técnica e tratamento de devoluções.

As páginas de devoluções e reprocesso são descritas para causas, categorias de SKU, desempenho e matrizes comparativas 2025 vs. 2026, com apoio de mapeamento de descrições. A rotina diária prevê revisar a visão da unidade, identificar motivos ou restrições e registrar um plano de ação. O briefing não especifica outras etapas operacionais nem resultados medidos.

### Fluxo de dados e arquitetura

O fluxo descrito começa em uma planilha diária de unidade. O Power Query prepara os dados de origem para um modelo estrela. O DAX fornece os cálculos usados no relatório Power BI, que apresenta as visões de acompanhamento operacional. PBIP é o formato de projeto citado para o trabalho de relatório/modelo. Esta é uma arquitetura lógica baseada no briefing; não foram fornecidos detalhes de tabelas, relacionamentos, atualização ou implantação.

`Planilha diária da unidade → Power Query → Modelo estrela → Medidas DAX → Dashboard Power BI`

**Artefatos do pacote:** [Demo interativa P2](https://viniciusfreitas0.github.io/cases/p2-fulfillment-operations/#demo) · [Diagrama do modelo](model/model.png) · [Medidas DAX](dax/measures.dax) · [Exemplo Power Query](power-query/prepare_unit_daily.m) · [Amostra sintética](samples/fulfillment_orders_synthetic.csv). A demo e os exemplos são ilustrativos, não um projeto PBIP de produção.

### Decisões técnicas

O desenho usa um modelo estrela para organizar os dados de relatório, Power Query para preparação dos dados e DAX para os cálculos. A planilha diária da unidade é a entrada declarada. PBIP é citado como formato de projeto Power BI. O relatório descrito separa as visões de reposição de lojas, e-commerce, assistência técnica, devoluções e reprocesso para permitir o acompanhamento por atividade. Não se afirma aqui um esquema específico, fórmulas, conector, gateway ou escolha de implantação.

### Evidências e resultado

O entregável descrito por este case é um conceito de dashboard Power BI com rotina diária para acompanhar a expedição, comparar equipe própria e parceiros, analisar divisões operacionais e acompanhar devoluções/reprocesso. Não foram fornecidas evidências verificadas de uso, melhoria de nível de serviço, tempo economizado, redução de custos ou outros resultados. **[IMPACTO A PREENCHER COM EVIDÊNCIAS VERIFICADAS]**

### Privacidade, limitações e reprodutibilidade

Todos os dados de exemplo são 100% sintéticos. Não há nomes reais, credenciais, caminhos de arquivos ou URLs de sistemas. As unidades são fictícias. Qualquer demonstração ou arquivo de exemplo futuro deve continuar sintético e não pode expor informações operacionais ou pessoais. O briefing não fornece arquivos reais de origem, dicionário de dados completo, definições DAX, instruções de atualização ou implantação, nem impacto verificado de forma independente.

Para reproduzir a abordagem descrita, prepare uma planilha diária sintética de unidade, transforme os dados no Power Query, defina um modelo estrela, adicione cálculos DAX para os indicadores informados e monte as páginas do Power BI e a rotina diária de revisão. Aplique a lógica de dias úteis às metas diárias. Mapeie as descrições das matrizes de devoluções/reprocesso. Valide medidas e mapeamentos com casos de teste sintéticos antes de apresentar resultados. Este roteiro orienta a reprodução; não afirma que arquivos de origem ou um projeto PBIP executável estejam incluídos.

---

**Portfolio / Portfólio:** [https://viniciusfreitas0.github.io/](https://viniciusfreitas0.github.io/) · [English version](https://viniciusfreitas0.github.io/?lang=en) · **LinkedIn:** [https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/](https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/)
