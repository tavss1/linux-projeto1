#!/bin/bash

echo "Criando usuarios no sistema via script"

useradd convidado -c "Convidado" -s /bin/bash -m -p $(openssl passwd -6 Senha123)
passwd convidado -e

useradd convidado1 -c "Convidado 1" -s /bin/bash -m -p $(openssl passwd -6 Senha123)
passwd convidado1 -e

useradd convidado2 -c "Convidado2" -s /bin/bash -m -p $(openssl passwd -6 Senha123)
passwd convidado2 -e

echo "Finalizado!!"

