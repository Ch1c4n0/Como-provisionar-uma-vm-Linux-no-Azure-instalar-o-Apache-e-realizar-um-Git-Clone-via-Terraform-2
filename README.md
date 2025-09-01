# Como provisionar uma VM Linux no Azure, instalar o Apache e realizar um Git Clone via Terraform

Este projeto demonstra como criar uma infraestrutura básica no Azure usando Terraform, incluindo:
- Criação de Resource Group
- Rede virtual e subnet
- Network Security Group com regras para HTTP e SSH
- IP público e interface de rede
- Máquina virtual Linux Ubuntu
- Instalação automática do Apache
- Execução de Git Clone na VM

## Estrutura dos arquivos

- **main.tf**: Configuração do provedor Terraform (azurerm) e versão.
- **rg.tf**: Criação do Resource Group.
- **variables.tf**: Variáveis reutilizáveis (nome, localização, tamanho e senha da VM).
- **vnet.tf**: Rede virtual e subnet.
- **nsg.tf**: Network Security Group e associação à interface de rede.
- **vm.tf**: IP público, interface de rede, VM Linux e provisionamento remoto.
- **output.tf**: Exibe o IP público da VM criada.

## Explicação do bloco `provisioner "remote-exec"`

O bloco `provisioner "remote-exec"` executa comandos diretamente na VM após sua criação. Ele é útil para automação de tarefas, como instalar pacotes, configurar serviços ou clonar repositórios.

**Exemplo:**
```terraform
provisioner "remote-exec" {
  inline = [
    "sudo apt-get update -y",
    "sudo apt-get install apache2 -y",
    "git clone https://github.com/seu-repositorio/exemplo.git"
  ]
}
```
- Conecta via SSH usando as credenciais da VM.
- Executa os comandos em sequência.
- Garante que a VM esteja pronta para uso após o deploy.

## Como usar

1. Instale o Terraform.
2. Configure suas credenciais do Azure.
3. Execute:
   ```
   terraform init
   terraform apply
   ```
4. Acesse o IP público exibido na saída para validar o Apache e o clone do repositório.

---

Dúvidas ou sugestões? Abra uma issue no repositório!
