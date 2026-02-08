# 🚀 Boot Camp Quick Order S.A. - Infraestrutura de Produção AWS

![Terraform](https://img.shields.io/badge/Terraform-v1.5+-623CE4?logo=terraform)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonaws)
![Kubernetes](https://img.shields.io/badge/Kubernetes-EKS-326CE5?logo=kubernetes)
![FinOps](https://img.shields.io/badge/Cost-Management-green)

Bem-vindo ao repositório oficial de Infraestrutura da **Quick Order S.A.** Este projeto contém o código **Terraform** completo para provisionar um ambiente de alta disponibilidade, híbrido e seguro na AWS.

---

## 📋 Visão Geral do Projeto

Este projeto simula a infraestrutura de uma grande plataforma de e-commerce. O objetivo foi criar um ambiente "Production-Ready" que resolve três desafios principais:

1.  **Alta Disponibilidade:** O sistema sobrevive à falha total de um Data Center (Zona de Disponibilidade) sem sair do ar.
2.  **Segurança em Profundidade:** Implementação de camadas de defesa, desde o WAF na borda até subnets privadas estritas para dados e aplicações.
3.  **Arquitetura Híbrida:** Suporte simultâneo para aplicações legadas em Máquinas Virtuais (EC2) e microsserviços modernos em Containers (Kubernetes/EKS).

A solução utiliza o conceito de **Infrastructure as Code (IaC)**, permitindo que todo o ambiente seja criado, atualizado ou destruído em minutos.

---

## 🏛 Diagrama da Arquitetura

O diagrama abaixo ilustra o fluxo de dados, desde o usuário final até os bancos de dados e clusters privados.

![Arquitetura da Solução AWS](./architecture.png)

> *Caso a imagem não carregue, verifique se o arquivo `architecture.png` está na raiz do repositório.*

---

## 💰 Estimativa de Custos (FinOps) - Detalhada

Esta arquitetura utiliza recursos de classe corporativa. A tabela abaixo apresenta o **TCO (Total Cost of Ownership)** estimado para manter o ambiente de Produção ligado 24/7 na região `us-east-1` (N. Virginia), incluindo custos de rede e DNS.

| Categoria | Recurso | Configuração / Dimensionamento | Qtd | Custo Unit. (Est.) | Total Mensal (Est.) |
| :--- | :--- | :--- | :---: | :---: | :---: |
| **Computação (EKS)** | Amazon EKS Cluster | Control Plane Gerenciado | 1 | $73.00 / mês | $73.00 |
| **Computação (Nodes)** | EC2 Instances (EKS) | t3.medium (2 vCPU, 4GB RAM) + 20GB EBS | 2 | $30.00 / mês | $60.00 |
| **Computação (Web)** | EC2 Auto Scaling | t3.micro (2 vCPU, 1GB RAM) + 8GB EBS | 2 | $8.50 / mês | $17.00 |
| **Rede** | NAT Gateway | Hora de Execução (Gateway por AZ) | 2 | $0.045 / hora | $65.70 |
| **Rede** | Application Load Balancer | Hora + LCU (Capacidade de Processamento) | 1 | $0.0225 / hora | $16.40 |
| **DNS** | Amazon Route 53 | Hosted Zone + 1 Milhão de Queries | 1 | $0.50 / zona | $1.00 |
| **Banco de Dados** | Amazon RDS MySQL | db.t3.micro (Multi-AZ Deployment) | 1 | $0.036 / hora | $26.00 |
| **Segurança** | AWS WAF | Web ACL + 2 Regras Gerenciadas | 1 | $5.00 fixo + regras | $7.00 |
| **Segurança** | Secrets Manager | Armazenamento de Credenciais (DB/App) | 2 | $0.40 / segredo | $0.80 |
| **Armazenamento** | Amazon S3 | Standard Tier (Logs, Assets, Terraform State) | 5GB | $0.023 / GB | $0.12 |
| **Integração** | Amazon SQS | Standard Queue (1 milhão reqs/mês) | 1 | Free Tier | $0.00 |
| **Observabilidade** | CloudWatch Logs | Ingestão e Armazenamento (5GB) | - | $0.50 / GB | $2.50 |
| **Tráfego** | Data Transfer | Tráfego Cross-AZ e Processamento NAT (Est.) | 50GB | $0.045 / GB | $2.25 |
| **TOTAL GERAL** | | | | **~$0.38 / hora** | **~$271.77 / Mês** |

> ℹ️ **Nota de FinOps:**
> * **NAT Gateway:** Representa ~25% do custo total. Em ambientes de desenvolvimento, recomenda-se desligar ou usar *Nat Instances* para economia.
> * **Route 53:** Inclui custo de uma Zona Hospedada e estimativa de tráfego DNS padrão.
> * **Free Tier:** Alguns recursos (SQS, S3, Data Transfer) podem ter custo zero no primeiro ano de conta, mas foram listados com preço cheio para realismo.

⚠️ **Aviso:** Os valores acima são estimativas baseadas na tabela *On-Demand* da AWS. Recomenda-se destruir o ambiente (`terraform destroy`) logo após os testes para evitar cobranças.

---

## 🛠 Pré-requisitos

Para executar este projeto, você precisará de:

* [AWS CLI](https://aws.amazon.com/cli/) (Configurado com `aws configure`)
* [Terraform](https://www.terraform.io/downloads) (v1.0+)
* [Kubectl](https://kubernetes.io/docs/tasks/tools/) (Para interagir com o EKS)
* Git

---

## 🚀 Como Executar (Passo a Passo)

### 1. Clonar o Repositório
```bash
git clone [https://github.com/andreqnascimento/Boot-Camp-Quick-Order-S.A-Full.git](https://github.com/andreqnascimento/Boot-Camp-Quick-Order-S.A-Full.git)
cd Boot-Camp-Quick-Order-S.A-Full