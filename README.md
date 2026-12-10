# dotfiles-devops-lab

Entorno base reproducible para laboratorio Linux DevOps sobre **Ubuntu Server 26.04 LTS** (VirtualBox).

## Contenido
- `bash/`: Configuración de shell interactiva, historial ampliado y alias de diagnóstico (`ss`, `systemctl`, `git`).
- `git/`: Configuración global con rama por defecto `main` y firma criptográfica GPG obligatoria.
- `vim/`: Ajustes de edición orientados a YAML, Bash y código.
- `ssh/`: Plantilla limpia de configuración SSH (`config.example`).
- `scripts/install.sh`: Instalador idempotente con respaldo automático de archivos previos.

## Despliegue rápido en una VM nueva
```bash
git clone git@github.com:<tu-usuario>/dotfiles-devops-lab.git ~/dotfiles-devops-lab
~/dotfiles-devops-lab/scripts/install.sh
source ~/.bashrc
