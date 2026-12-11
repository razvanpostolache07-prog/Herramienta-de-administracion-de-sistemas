#!/bin/bash

# sysadmin-audit - Herramienta rápida de diagnóstico y auditoría de seguridad en Linux

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}====================================================${NC}"
echo -e "${GREEN}   SYSADMIN AUDIT - INFORME DE SISTEMA Y RED        ${NC}"
echo -e "${GREEN}====================================================${NC}"
echo "Fecha del análisis: $(date)"
echo "Hostname: $(hostname)"
echo "Sistema Operativo: $(grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2)"
echo "Kernel: $(uname -r)"
echo "Tiempo activo (Uptime): $(uptime -p)"

echo -e "\n${YELLOW}[1] USO DE RECURSOS (CPU, RAM, DISCO)${NC}"
echo "Carga media (Load Average): $(cat /proc/loadavg | awk '{print $1, $2, $3}')"
free -h | awk '/^Mem:/ {print "Memoria RAM: " $3 " usada de " $2}'
df -h / | awk 'NR==2 {print "Disco raíz (/): " $3 " usados de " $2 " (" $5 ")"}'

echo -e "\n${YELLOW}[2] INTERFACES DE RED E IPs ACTIVAS${NC}"
ip -brief addr show | grep -v "lo"

echo -e "\n${YELLOW}[3] PUERTOS EN ESCUCHA (TCP/UDP)${NC}"
if command -v ss &> /dev/null; then
    ss -tuln | awk 'NR>1 {print $1, $5}'
else
    netstat -tuln | awk 'NR>2 {print $1, $4}'
fi

echo -e "\n${YELLOW}[4] COMPROBACIÓN BÁSICA DE SEGURIDAD SSH${NC}"
if [ -f /etc/ssh/sshd_config ]; then
    ROOT_LOGIN=$(grep -i "^PermitRootLogin" /etc/ssh/sshd_config | awk '{print $2}')
    PASS_AUTH=$(grep -i "^PasswordAuthentication" /etc/ssh/sshd_config | awk '{print $2}')
    echo "PermitRootLogin: ${ROOT_LOGIN:-Por defecto (revisar)}"
    echo "PasswordAuthentication: ${PASS_AUTH:-Por defecto (revisar)}"
else
    echo "Servicio SSH no detectado en /etc/ssh/sshd_config"
fi

echo -e "\n${YELLOW}[5] ÚLTIMOS 5 INICIOS DE SESIÓN${NC}"
last -n 5 -a

echo -e "\n${GREEN}====================================================${NC}"
echo -e "${GREEN}   AUDITORÍA FINALIZADA CORRECTAMENTE               ${NC}"
echo -e "${GREEN}====================================================${NC}"
