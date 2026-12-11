# Herramienta de administración de sistemas

Herramienta ligera en Bash diseñada para administradores de sistemas y redes que permite realizar un diagnóstico rápido del estado, recursos, conectividad y configuración básica de seguridad en servidores Linux sin necesidad de instalar dependencias externas.

## ¿Qué problema resuelve?
En entornos de administración de sistemas y laboratorios de redes, comprobar el estado inicial de un servidor requiere ejecutar múltiples comandos dispersos (`free`, `df`, `ss`, `ip`, `last`, revisión de `sshd_config`). Este script unifica las comprobaciones críticas en una única salida limpia y legible.

## Características principales
- **Información del sistema:** Detección de distribución, versión de kernel y tiempo de actividad.
- **Monitorización de recursos:** Resumen inmediato de carga de CPU, memoria RAM y espacio en disco.
- **Auditoría de red:** Listado de interfaces activas, direcciones IP y puertos TCP/UDP en escucha.
- **Revisión de seguridad SSH:** Verificación rápida de parámetros críticos (`PermitRootLogin` y `PasswordAuthentication`).
- **Control de acceso:** Historial reciente de inicios de sesión en el equipo.

## Instalación y uso

1. Clona este repositorio:
   ```bash
   git clone [https://github.com/razvanpostolache07-prog/Herramienta-de-administracion-de-sistemas.git](https://github.com/razvanpostolache07-prog/Herramienta-de-administracion-de-sistemas.git)
