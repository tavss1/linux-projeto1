#!/bin/bash

echo "Script de Infraestrutura: Criação de Estrutura de Usuarios, Diretorios e Permissões"

echo"-----------------------------------------------------------------------"

echo "Criando diretórios..."

mkdir /adm
mkdir /publico
mkdir /ven
mkdir /sec

echo "Criando grupos..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando usuários..."

useradd carlos -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd maria -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd joao -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd debora -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd sebastiana -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd roberto -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd josefina -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd amanda -m -s /bin/bash -p $(openssl passwd -6 Senha123)
useradd rogerio -m -s /bin/bash -p $(openssl passwd -6 Senha123)

echo "Adicionando usuários aos grupos...."

gpasswd -M carlos,maria,joao GRP_ADM
gpasswd -M debora,sebastiana,roberto GRP_VEN
gpasswd -M josefina,amanda,rogerio GRP_SEC

echo "Especificando permissões dos diretórios...."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

echo "Fim..."
