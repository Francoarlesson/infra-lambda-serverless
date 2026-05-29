# 🧠 Computação Serverless na AWS: Lambda & Terraform

Este repositório contém a infraestrutura como código (IaC) para o provisionamento de uma arquitetura Serverless na AWS. O projeto implementa uma função AWS Lambda em Python, orquestrada via Terraform, demonstrando a execução de código sob demanda sem a necessidade de gerenciamento de servidores físicos ou virtuais.

## 🏗️ Stack Tecnológico
* **Computação:** AWS Lambda
* **Linguagem:** Python 3.12
* **Orquestração:** Terraform (HCL)
* **Segurança:** AWS IAM (Roles & Policies)

## 🚀 Arquitetura e Boas Práticas Implementadas
* **Automação de Deploy:** Utilização do provider `archive_file` no Terraform para empacotar (zipar) automaticamente o código-fonte Python e enviá-lo para a nuvem.
* **Governança de Acessos:** Criação de uma IAM Role dedicada baseada no Princípio do Menor Privilégio, permitindo apenas a ação `sts:AssumeRole` pelo serviço Lambda.
* **FinOps e Escalabilidade:** Adoção do modelo Serverless, garantindo custo zero em momentos de ociosidade e escalabilidade automática por requisição.