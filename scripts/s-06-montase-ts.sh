#!/bin/bash

# ================================================
# Script: s-07-crea-dirs-tablespaces.sh
# Descripción: Crea manualmente directorios para tablespaces
#              de lora_proy_usr (d12–d18) y lora_proy_pre (d19–d25)
# ================================================

set -e
set -o pipefail

# ==== lora_proy_usr ====

mkdir -p /unam/bda/disks/d12/oradata/FREE/lora_proy_usr
mkdir -p /unam/bda/disks/d13/oradata/FREE/lora_proy_usr
mkdir -p /unam/bda/disks/d14/oradata/FREE/lora_proy_usr
mkdir -p /unam/bda/disks/d15/oradata/FREE/lora_proy_usr
mkdir -p /unam/bda/disks/d16/oradata/FREE/lora_proy_usr
mkdir -p /unam/bda/disks/d17/oradata/FREE/lora_proy_usr
mkdir -p /unam/bda/disks/d18/oradata/FREE/lora_proy_usr

chown oracle:oinstall /unam/bda/disks/d12/oradata/FREE/lora_proy_usr
chown oracle:oinstall /unam/bda/disks/d13/oradata/FREE/lora_proy_usr
chown oracle:oinstall /unam/bda/disks/d14/oradata/FREE/lora_proy_usr
chown oracle:oinstall /unam/bda/disks/d15/oradata/FREE/lora_proy_usr
chown oracle:oinstall /unam/bda/disks/d16/oradata/FREE/lora_proy_usr
chown oracle:oinstall /unam/bda/disks/d17/oradata/FREE/lora_proy_usr
chown oracle:oinstall /unam/bda/disks/d18/oradata/FREE/lora_proy_usr

chmod 750 /unam/bda/disks/d12/oradata/FREE/lora_proy_usr
chmod 750 /unam/bda/disks/d13/oradata/FREE/lora_proy_usr
chmod 750 /unam/bda/disks/d14/oradata/FREE/lora_proy_usr
chmod 750 /unam/bda/disks/d15/oradata/FREE/lora_proy_usr
chmod 750 /unam/bda/disks/d16/oradata/FREE/lora_proy_usr
chmod 750 /unam/bda/disks/d17/oradata/FREE/lora_proy_usr
chmod 750 /unam/bda/disks/d18/oradata/FREE/lora_proy_usr

# ==== lora_proy_pre ====

mkdir -p /unam/bda/disks/d19/oradata/FREE/lora_proy_pre
mkdir -p /unam/bda/disks/d20/oradata/FREE/lora_proy_pre
mkdir -p /unam/bda/disks/d21/oradata/FREE/lora_proy_pre
mkdir -p /unam/bda/disks/d22/oradata/FREE/lora_proy_pre
mkdir -p /unam/bda/disks/d23/oradata/FREE/lora_proy_pre
mkdir -p /unam/bda/disks/d24/oradata/FREE/lora_proy_pre
mkdir -p /unam/bda/disks/d25/oradata/FREE/lora_proy_pre

chown oracle:oinstall /unam/bda/disks/d19/oradata/FREE/lora_proy_pre
chown oracle:oinstall /unam/bda/disks/d20/oradata/FREE/lora_proy_pre
chown oracle:oinstall /unam/bda/disks/d21/oradata/FREE/lora_proy_pre
chown oracle:oinstall /unam/bda/disks/d22/oradata/FREE/lora_proy_pre
chown oracle:oinstall /unam/bda/disks/d23/oradata/FREE/lora_proy_pre
chown oracle:oinstall /unam/bda/disks/d24/oradata/FREE/lora_proy_pre
chown oracle:oinstall /unam/bda/disks/d25/oradata/FREE/lora_proy_pre

chmod 750 /unam/bda/disks/d19/oradata/FREE/lora_proy_pre
chmod 750 /unam/bda/disks/d20/oradata/FREE/lora_proy_pre
chmod 750 /unam/bda/disks/d21/oradata/FREE/lora_proy_pre
chmod 750 /unam/bda/disks/d22/oradata/FREE/lora_proy_pre
chmod 750 /unam/bda/disks/d23/oradata/FREE/lora_proy_pre
chmod 750 /unam/bda/disks/d24/oradata/FREE/lora_proy_pre
chmod 750 /unam/bda/disks/d25/oradata/FREE/lora_proy_pre

# ==== Asegurar permisos base ====

chown root:root /unam/bda/disks/d12
chown root:root /unam/bda/disks/d13
chown root:root /unam/bda/disks/d14
chown root:root /unam/bda/disks/d15
chown root:root /unam/bda/disks/d16
chown root:root /unam/bda/disks/d17
chown root:root /unam/bda/disks/d18
chown root:root /unam/bda/disks/d19
chown root:root /unam/bda/disks/d20
chown root:root /unam/bda/disks/d21
chown root:root /unam/bda/disks/d22
chown root:root /unam/bda/disks/d23
chown root:root /unam/bda/disks/d24
chown root:root /unam/bda/disks/d25

chmod 755 /unam/bda/disks/d12
chmod 755 /unam/bda/disks/d13
chmod 755 /unam/bda/disks/d14
chmod 755 /unam/bda/disks/d15
chmod 755 /unam/bda/disks/d16
chmod 755 /unam/bda/disks/d17
chmod 755 /unam/bda/disks/d18
chmod 755 /unam/bda/disks/d19
chmod 755 /unam/bda/disks/d20
chmod 755 /unam/bda/disks/d21
chmod 755 /unam/bda/disks/d22
chmod 755 /unam/bda/disks/d23
chmod 755 /unam/bda/disks/d24
chmod 755 /unam/bda/disks/d25

# ==== Confirmación ====
echo "=== Directorios creados correctamente ==="

