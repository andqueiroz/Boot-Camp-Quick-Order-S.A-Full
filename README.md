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

## 💰 Estimativa de Custos (FinOps)

Esta arquitetura utiliza recursos de classe corporativa. A tabela abaixo detalha a estimativa de custos para manter este ambiente ligado 24/7 na região `us-east-1` (N. Virginia).

| Recurso | Configuração | Qtd | Custo Unit. (Est.) | Custo Mensal (Est.) |
| :--- | :--- | :---: | :---: | :---: |
| **Amazon EKS Cluster** | Control Plane gerenciado | 1 | $0.10 / hora | $73.00 |
| **NAT Gateway** | Transferência de dados + Hora | 2 | $0.045 / hora | $65.70 |
| **EC2 (EKS Nodes)** | t3.medium (2 vCPU, 4GB RAM) | 2 | $0.0416 / hora | $60.00 |
| **RDS MySQL** | db.t3.micro (Multi-AZ) | 1 | $0.034 / hora | $24.00 |
| **Load Balancer (ALB)** | Application LB | 1 | $0.0225 / hora | $16.40 |
| **Outros** | WAF, SQS, Secrets, EBS, S3 | - | Variável | $10.00 |
| **TOTAL ESTIMADO** | | | **~$0.37 / hora** | **~$266.00 / Mês** |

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