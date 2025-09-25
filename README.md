
# 🛠️ Oficina Mecânica – Banco de Dados



Este projeto apresenta a modelagem e implementação de um banco de dados para gerenciar os processos de uma oficina mecânica, desenvolvido no **MySQL Workbench** e implementado em **MySQL**.

O objetivo é estruturar as entidades, atributos e relacionamentos necessários para controlar clientes, veículos, equipes, mecânicos, serviços, peças, ordens de serviço e mão de obra.

---

## 📊 O que contém no projeto

- **Diagrama DER** do banco de dados (pasta `modelagem/`)  


- **Scripts SQL** (pasta `sql/`):  
  - `script_oficina.sql` – Criação das tabelas  
  - `inserir.sql` – Inserções de dados de exemplo  
  - `consultas.sql` – Consultas SQL de exemplo  

---

## 🗂️ Estrutura do Modelo

### 1. Entidades Principais

| Tabela | Descrição |
|--------|-----------|
| **Cliente** | Cadastro de clientes: nome, sobrenome, CPF, endereço, telefone. Cada cliente pode ter vários veículos e ordens de serviço. |
| **Veículo** | Veículos dos clientes: placa, chassi, marca, modelo, ano, cor, quilometragem. |
| **Equipe** | Equipes de mecânicos que trabalham juntas. |
| **Mecânico** | Profissionais responsáveis pelos serviços: nome, sobrenome, endereço, especialidade, equipe. |
| **Mão de Obra** | Tipos de trabalho executados: descrição e valor/hora. |
| **Tipo de Peça** | Catálogo de peças: nome, descrição, valor de custo, valor de venda. |
| **Tipo de Serviço** | Catálogo de serviços: nome, descrição, tempo estimado de mão de obra e peças associadas. |
| **Ordem de Serviço** | Controle de atendimentos: cliente, veículo, equipe, data de emissão/conclusão, status, autorização, valor total. |

---

### 2. Entidades de Associação (N:N)

| Relação | Descrição |
|---------|-----------|
| **OrdemServico_TipoServico** | Relaciona Ordens ↔ Serviços |
| **OrdemDeServico_Peca** | Relaciona Ordens ↔ Peças utilizadas |
| **TipoDeServico_MaoDeObra** | Relaciona Serviços ↔ Mão de obra e tempo estimado |
| **Mecanico_MaoDeObra** | Relaciona Mecânico ↔ Mão de obra |
| **Mecanico_OrdemDeServico** | Relaciona Mecânico ↔ Ordens atendidas |

---

### 3. Regras de Negócio

- Cada cliente pode ter vários veículos e ordens de serviço.  
- Uma ordem pode ter múltiplos serviços, peças e mecânicos.  
- Cada mecânico pode executar várias ordens e tipos de mão de obra.  
- O custo total de uma ordem = soma das peças + mão de obra.  
- Status das ordens:  
  `Em aberto`, `Em andamento`, `Aguardando Peças`, `Aguardando Aprovação`, `Pronto para Entrega`, `Concluído`, `Cancelado`.  
- Pagamento e autorização são controlados por ordem de serviço.  

---

### 4. Visão Geral

O banco permite:  
- Acompanhar o ciclo completo de uma ordem de serviço.  
- Saber quais serviços e peças foram usados em cada atendimento.  
- Controlar o trabalho dos mecânicos e o custo da mão de obra.  
- Gerar relatórios gerenciais da oficina.



---

### 5. Exemplos de Consultas SQL

- **Clientes e suas ordens:**
```sql
SELECT o.id_ordem_servico, CONCAT(c.nome,' ',c.sobrenome) AS Cliente
FROM OrdemDeServico o
JOIN Cliente c ON o.id_cliente = c.id_cliente;


