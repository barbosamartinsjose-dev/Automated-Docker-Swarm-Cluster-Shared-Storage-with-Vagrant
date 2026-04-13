#!/bin/bash

echo "--- Iniciando configuração do Master Swarm ---"

# Validador docker
sudo systemctl enable docker
sudo systemctl start docker

# Aguarda até o Docker estar responsivo
while ! sudo docker info > /dev/null 2>&1; do
  echo "Aguardando o serviço Docker subir..."
  sleep 2
done

# Inicializa o Swarm no IP correto
echo "Executando docker swarm init..."
sudo docker swarm init --advertise-addr 192.168.100.200

# Cria o arquivo de join para uso futuro
sudo docker swarm join-token worker | grep docker > /vagrant/worker.sh

echo "--- Master configurado com sucesso! ---"