# 🚀 Guia de Infraestrutura como Código com Terraform no Google Cloud

Este guia detalha como configurar e implantar uma infraestrutura no Google Cloud Platform (GCP) utilizando Terraform. O projeto cria uma VPC, um cluster GKE e, opcionalmente, um banco de dados AlloyDB.

---

## ✅ Pré-requisitos

-   Conta no GCP com permissão de **Editor** ou **Owner** em um projeto.
-   [Google Cloud SDK (gcloud)](https://cloud.google.com/sdk/docs/install) instalado.
-   [Terraform](https://learn.hashicorp.com/tutorials/terraform/install-cli) instalado.
-   Um bucket no Google Cloud Storage (GCS) para armazenar o estado do Terraform (backend remoto).

---

## 1️⃣ Configuração Inicial

### a. Login e Seleção de Projeto

```bash
gcloud auth login
gcloud config set project [ID_DO_PROJETO]
```

### b. Clonar o Repositório

```bash
git clone https://github.com/barberosanto/bootcamp.git
cd bootcamp
```

### c. Configurar o Backend Remoto

O estado do Terraform é armazenado remotamente em um bucket do GCS para segurança e colaboração.

1.  **Crie um bucket no GCS**, caso ainda não tenha um:
    ```bash
    gsutil mb gs://[NOME_DO_SEU_BUCKET]
    ```

2.  Atualize o arquivo `backend.tf` com o nome do seu bucket:
    ```terraform
    terraform {
      backend "gcs" {
        bucket = "[NOME_DO_SEU_BUCKET]" # <-- Substitua pelo nome do seu bucket
        prefix = "terraform/state"
      }
    }
    ```

### d. Configurar Variáveis de Infraestrutura

1.  Copie o arquivo de exemplo:
    ```bash
    cp terraform.tfvars.example terraform.tfvars
    ```
2.  **Edite `terraform.tfvars`** e preencha com os valores desejados para sua infraestrutura. No mínimo, você deve definir `gcp_project`.

    **Importante:** O arquivo `terraform.tfvars` contém informações sensíveis e não deve ser enviado para o repositório Git (ele já está no `.gitignore`).

---

## 2️⃣ Implantação da Infraestrutura

### a. Inicializar o Terraform

Este comando inicializa o diretório, baixa os provedores e configura o backend.

```bash
terraform init
```

### b. Validar e Planejar

Verifique a sintaxe e visualize o que será criado.

```bash
terraform validate
terraform plan
```

### c. Aplicar a Configuração

Crie os recursos na nuvem.

```bash
terraform apply
```

Digite `yes` quando solicitado para confirmar.

---

## 3️⃣ Gerenciando o AlloyDB (Opcional)

Por padrão, o AlloyDB não é criado. Para habilitá-lo:

1.  Em `terraform.tfvars`, mude `enable_alloydb` para `true`.
2.  Preencha as variáveis `cluster_alloy_id` e `alloydb_password`.
    ```hcl
    enable_alloydb   = true
    alloydb_password = "sua-senha-segura-aqui"
    ```
3.  Execute `terraform apply` novamente.

---

## 4️⃣ Verificação e Destruição

### a. Verificar Recursos Criados

```bash
gcloud compute networks list
gcloud container clusters list
```

### b. Destruir a Infraestrutura

Para remover todos os recursos criados pelo Terraform, execute:

```bash
terraform destroy
```

---

## ⚠️ Solução de Problemas

-   **Permissão negada:** Certifique-se de que sua conta de serviço ou usuário tenha o papel IAM adequado (ex: `Editor`).
-   **APIs não ativadas:** O Terraform habilitará as APIs necessárias. Se ocorrer um erro, pode ser necessário aguardar alguns minutos e tentar novamente.
