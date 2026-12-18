# Brute Force com Kali Linux e Medusa

Projeto desenvolvido como prática de segurança da informação, utilizando Kali Linux, Medusa e máquinas virtuais em uma rede Host-only no VirtualBox.

## Ferramentas

- VirtualBox
- Kali Linux
- Metasploitable 2
- DVWA
- Nmap
- Medusa

## Ambiente

A instalação do VirtualBox foi seguida da criação de uma VM com Kali Linux e environment **XFCE**. Um snapshot foi criado para backup. O Metasploitable 2 foi instalado em seguida.

## 1. Ataque Brute Force FTP

Ataque utilizando medusa para testar varias combinacoes de senha e usuario e acessar uma VM vulneravel (Metasploitable 2) na mesma rede.

Os comandos utilizados estão no arquivo script_FTP. As wordlists utilizadas são users.txt e senhas.txt.

Foi identificado o endereço IP da máquina-alvo com o Kali e verificada a conectividade entre as VMs. Nmap foi utilizado para consultar portas e identificar serviços disponíveis, todos os verificados estavam abertos, incluindo FTP.

Foi verificado se o serviço FTP aceitava conexões. Depois, foi utilizado o Medusa com listas de usuários e senhas para testar a autenticação no serviço. 

**Resultado:** acesso validado com as credenciais `msfadmin` / `msfadmin`.

## 2. Ataque Brute Force Formulário de Login Web

Similar ao brute force anterior, mas descobrindo a mensagem de falha pelo devtools do DVWA e testando varias combinacoes de user e senha com Medusa.

Os comandos utilizados estão no arquivo script_formulario. As wordlists utilizada são users_form.txt e senhas_form.txt.

DVWA foi inicializado e acessado dentro da VM Kali Linux.

Foi observado o envio do formulário pela aba Network do devtools do navegador (F12) para identificar a mensagem de falha no login. A resposta de falha foi utilizada com o Medusa e as wordlists mencionadas.

**Resultado:** acesso validado com as credenciais `admin` / `password`.

## 3. SMB com Password spraying

Descobrir usuarios do ambiente a ser atacado (geralmente por vazamento) e utilizar uma lista de senha com os usuarios descobertos. O método consiste testar senhas para cada email e ser menos provavel que o sistema bloqueie (e porque muita gente ainda usa senha123 kkkk).

Os comandos utilizados estão no arquivo script_passpray. As wordlists utilizada são users_spray.txt e senhas_spray.txt.

Foi utilizada a ferramenta enum4linux para consultar informações SMB e identificar possíveis usuários. 
Em seguida, foi utilizado o password spraying, que consiste em testar uma senha comum em várias contas, em vez de testar muitas senhas para uma única conta. No terminal, procurar a linha com FOUND, que indica que o acesso foi bem sucedido com o login e senha utilizado.

**Resultado:** encontrado a combinação que permite o acesso.

## Medidas de prevenção

- Utilizar senhas fortes e diferentes para cada serviço. Com variações de letras e símbolos.
- Remover ou alterar credenciais padrão.
- Limitar tentativas de autenticação.
- Monitorar tentativas de login malsucedidas.
- Utilizar autenticação multifator e captchas se possível.
