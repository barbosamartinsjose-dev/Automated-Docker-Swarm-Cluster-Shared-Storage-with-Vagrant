# Automated Docker Swarm Cluster & Samba Storage Lab 🚀

Este repositório contém um laboratório completo de infraestrutura como código (IaC) para o provisionamento de um cluster **Docker Swarm** e um servidor de arquivos **Samba**, utilizando **Vagrant** e **VirtualBox**.

O projeto foi desenvolvido como parte de um desafio prático focado em competências de DevOps, Redes e Orquestração de Containers.

## 🛠️ Tecnologias Utilizadas
* **Vagrant**: Automação do ambiente virtual.
* **VirtualBox**: Hypervisor para execução das VMs.
* **Docker & Docker Swarm**: Orquestração de containers.
* **Bash Scripting**: Automação da instalação e configuração dos serviços.
* **Samba**: Protocolo SMB para compartilhamento de arquivos entre Linux e Windows.

## 🏗️ Arquitetura do Projeto
O ambiente é composto por duas máquinas virtuais baseadas em Ubuntu 22.04:

1.  **Master (192.168.100.200*)**: Atua como o nó Gerente (Leader) do cluster Docker Swarm.
2.  **Samba-Server (192.168.100.201*)**: Servidor dedicado ao armazenamento compartilhado, rodando Samba dentro de um container Docker.

> *Nota: Os IPs podem variar de acordo com o DHCP da rede local (Modo Bridge).*

## 🚀 Como Executar

1.  Certifique-se de ter o [Vagrant](https://www.vagrantup.com/) e o [VirtualBox](https://www.virtualbox.org/) instalados.
2.  Clone este repositório.
3.  No terminal, dentro da pasta do projeto, execute:
    ```bash
    vagrant up
    ```
4.  O Vagrant irá baixar a imagem, configurar as redes e executar os scripts de provisionamento automaticamente.

## 🧪 Como Testar

### 1. Validar o Cluster Swarm
Acesse a máquina master e verifique o status do nó:
```bash
vagrant ssh master
sudo docker node ls