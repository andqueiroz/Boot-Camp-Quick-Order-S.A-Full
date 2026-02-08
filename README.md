# 🚀 Boot Camp Quick Order S.A - Infraestrutura de Produção AWS

![Terraform](https://img.shields.io/badge/Terraform-v1.5+-623CE4?logo=terraform)
![AWS](https://img.shields.io/badge/AWS-Cloud-232F3E?logo=amazon-aws)
![Kubernetes](https://img.shields.io/badge/Kubernetes-EKS-326CE5?logo=kubernetes)
![FinOps](https://img.shields.io/badge/Cost-Management-green)

Bem-vindo ao repositório oficial de infraestrutura da **Quick Order S.A**. Este projeto contém o código **Terraform** completo para provisionar um ambiente de alta disponibilidade, híbrido e seguro na AWS.

---

## 📋 Visão Geral do Projeto

Este projeto simula a infraestrutura de uma grande plataforma de e-commerce. O objetivo foi criar um ambiente "Production-Ready" que resolve três desafios principais:

1.  **Alta Disponibilidade:** O sistema deve sobreviver à falha total de um Data Center (Zona de Disponibilidade) sem sair do ar.
2.  **Segurança em Profundidade:** Implementação de camadas de defesa, desde o WAF na borda até subnets privadas estritas para dados e aplicações.
3.  **Arquitetura Híbrida:** Suporte simultâneo para aplicações legadas em Máquinas Virtuais (EC2) e microsserviços modernos em Containers (Kubernetes/EKS).

A solução utiliza o conceito de **Infraestrutura como Código (IaC)**, permitindo que todo o ambiente seja criado, atualizado ou destruído em minutos, garantindo consistência e versionamento.

---

## 💰 Estimativa de Custos (FinOps)

Esta arquitetura utiliza recursos de classe corporativa. A tabela abaixo detalha a estimativa de custos para manter este ambiente ligado 24/7 na região **us-east-1 (N. Virginia)**.

| Recurso | Configuração | Qtd | Custo Unit. (Est.) | Custo Mensal (Est.) |
| :--- | :--- | :---: | :---: | :---: |
| **Amazon EKS Cluster** | Control Plane gerenciado | 1 | $0.10 / hora | **$73.00** |
| **NAT Gateway** | Transferência de dados + Hora | 2 | $0.045 / hora | **$65.70** |
| **EC2 (EKS Nodes)** | t3.medium (2 vCPU, 4GB RAM) | 2 | $0.0416 / hora | **$60.80** |
| **RDS MySQL** | db.t3.micro (Multi-AZ) | 1 | $0.034 / hora | **$24.80** |
| **Load Balancer (ALB)**| Application LB | 1 | $0.0225 / hora | **$16.40** |
| **EC2 (Web App)** | t3.micro (Auto Scaling) | 2 | $0.0104 / hora | **$15.20** |
| **Outros** | WAF, SQS, Secrets, EBS, S3 | - | Variável | **$10.00** |
| | | | | |
| **TOTAL ESTIMADO** | | | **~$0.37 / hora** | **~$266.00 / Mês** |

> ⚠️ **Aviso:** Os valores acima são estimativas baseadas na tabela de preços *On-Demand* da AWS. O custo real pode variar dependendo do tráfego de dados e uso de disco. **Recomenda-se destruir o ambiente (`terraform destroy`) após os testes para evitar cobranças.**

---

## 🏛️ Diagrama da Arquitetura

O diagrama abaixo representa visualmente todos os recursos provisionados e seus fluxos de comunicação.

```mermaid
graph TD
    User((Usuário Internet))
    
    subgraph AWS_Cloud ["☁️ AWS Cloud (us-east-1)"]
        
        %% Serviços Globais
        R53[Route 53 <br/> Private DNS Zone]
        WAF[AWS WAF <br/> Firewall de Aplicação]
        IGW[Internet Gateway]
        Secrets[Secrets Manager <br/> Credenciais DB]
        S3[S3 Bucket <br/> Logs de Acesso]

        %% VPC
        subgraph VPC ["🛡️ VPC Quick Order"]
            
            %% Camada Pública (DMZ)
            subgraph Public_Subnets ["🌐 Subnets Públicas"]
                ALB[Application Load Balancer]
                NAT[NAT Gateway]
            end
            
            %% Camada Privada de Aplicação
            subgraph Private_App ["⚙️ Subnets Privadas: App"]
                ASG[Auto Scaling Group <br/> EC2 Web Servers]
                EKS_Workers[EKS Worker Nodes <br/> Kubernetes Cluster]
                SQS[Amazon SQS <br/> Fila de Pedidos]
            end
            
            %% Camada Privada de Dados
            subgraph Private_DB ["🗄️ Subnets Privadas: Dados"]
                RDS_Master[(RDS MySQL <br/> Primary)]
                RDS_Standby[(RDS MySQL <br/> Standby)]
            end
        end
        
        EKS_Control[EKS Control Plane]
    end

    %% FLUXOS
    User -->|HTTPS| IGW
    IGW -->|Tráfego Entrante| WAF
    WAF -->|Requisições Filtradas| ALB
    
    ALB -->|Rota /web| ASG
    ALB -->|Rota /api| EKS_Workers
    ALB -.->|Grava Logs| S3

    ASG -->|Envia Mensagem| SQS
    EKS_Workers -->|Processa Mensagem| SQS
    
    ASG -->|SQL Leitura/Escrita| RDS_Master
    EKS_Workers -->|SQL Leitura/Escrita| RDS_Master
    RDS_Master -.-|Replicação| RDS_Standby
    
    ASG -.->|Recupera Senha| Secrets
    EKS_Workers -.->|Recupera Senha| Secrets
    
    ASG -.->|Updates| NAT
    EKS_Workers -.->|Docker Pull| NAT
    NAT -.-> IGW

    %% Estilos
    classDef public fill:#e1f5fe,stroke:#01579b,stroke-width:2px;
    classDef private fill:#fff3e0,stroke:#e65100,stroke-width:2px;
    classDef db fill:#e8f5e9,stroke:#1b5e20,stroke-width:2px;
    classDef security fill:#fce4ec,stroke:#880e4f,stroke-width:2px;

    class ALB,NAT public;
    class ASG,EKS_Workers,SQS private;
    class RDS_Master,RDS_Standby db;
    class WAF,Secrets security;
📂 Estrutura do ProjetoA organização dos arquivos segue as melhores práticas de modularização do Terraform:ArquivoDescriçãoversions.tfDefinições de provedores e versões mínimas do Terraform.variables.tfVariáveis globais (Região, CIDR Blocks, Nomes).network.tfToda a camada de rede (VPC, Subnets, Gateways, Rotas).security.tfRegras de Firewall (Security Groups) e WAF.compute_web.tfEC2, Auto Scaling e Load Balancer.compute_k8s.tfCluster Kubernetes (EKS), Node Groups e IAM Roles.database.tfRDS MySQL, Subnet Groups e Secrets Manager.storage_queue.tfFilas SQS e Buckets S3.outputs.tfEndpoints e informações sensíveis após o deploy.🚀 Como ExecutarPré-requisitosAWS CLI configurado com credenciais de Administrador.Terraform instalado (v1.0+).Git instalado.Passo a PassoClone o Repositório:Bashgit clone [https://github.com/SEU-USUARIO/Boot-Camp-Quick-Order-S.A.git](https://github.com/SEU-USUARIO/Boot-Camp-Quick-Order-S.A.git)
cd Boot-Camp-Quick-Order-S.A
Inicialize o Terraform:Bashterraform init
Planeje a Execução:Bashterraform plan
Aplique (Deploy):⏳ Nota: A criação do Cluster EKS pode levar de 15 a 20 minutos.Bashterraform apply -auto-approve
✅ Resultados EsperadosAo final da execução com sucesso, você terá acesso às seguintes saídas no terminal:alb_url: URL pública do Load Balancer para acessar a aplicação web.eks_cluster_name: Nome do cluster Kubernetes para configuração do kubectl.sqs_queue_url: Endpoint da fila SQS para integração.⚠️ Limpeza do Ambiente (Importante)Para encerrar o laboratório e parar as cobranças, execute o comando de destruição:Bashterraform destroy -auto-approve