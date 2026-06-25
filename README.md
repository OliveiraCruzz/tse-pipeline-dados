# Pipeline de Ingestão e ETL – Dados Públicos (TSE) 

Este é um projeto pessoal (guiado ) focado em Engenharia de Dados para automatizar o processo de extração, tratamento, 
carga (ETL) e análise de dados públicos complexos do Tribunal Superior Eleitoral (TSE), referentes às eleições de 2024.

##     Tecnologias Utilizadas
*   **Python:** Linguagem principal para automação e estruturação do pipeline.
*   **Pandas:** Manipulação, limpeza de codificação (`latin-1`) e tratamento de dados das bases originais em CSV.
*   **SQLAlchemy:** Gerenciamento dinâmico de conexões e carga de dados do Pandas para o banco de dados relacional.
*   **SQLite:** Armazenamento local e estruturado dos dados ingeridos.
*   **JSON:** Utilizado como arquivo de configuração dinâmico (`ingestoes.json`) para mapear caminhos de origens
* e tabelas de destinos de forma escalável.

##  O que o projeto faz na prática
1.  **Ingestão Dinâmica:** O script em Python lê as configurações mapeadas no arquivo JSON e processa sequencialmente as bases
2.  de dados de Candidaturas, Bens dos Candidatos e Mapeamento de Cassações.
3.  **Tratamento de Dados:** Conversão automática e tratamento de encodings e delimitadores específicos dos arquivos originais.
4.  **Modelagem e Queries Analíticas (SQL):** Criação de consultas estruturadas avançadas utilizando Expressões de Tabela Comuns
5.  (CTEs/`WITH`), funções agregadoras (`SUM`), tratamento de strings diretamente na query (`REPLACE` e `CAST` para tipos decimais)
6.   e agrupamentos (`GROUP BY`).

---
*Projeto desenvolvido para fins de estudo e composição de portfólio para a área de Dados.*
