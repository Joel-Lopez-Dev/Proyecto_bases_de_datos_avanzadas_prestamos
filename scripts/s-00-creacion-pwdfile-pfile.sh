#!/bin/bash

# ======================================================
# Script: s-00-creacion-pwdfile-pfile.sh
# Autor: López Ramírez Joel Ángel
# Descripción: Creación de archivo de passwords y archivo de parámetros (PFILE)
# ======================================================

echo "Creando archivo de passwords (PWD File)..."

# Crear Password File
orapwd FILE=${ORACLE_HOME}/dbs/orapw${ORACLE_SID} \
FORMAT=12.2 \
SYS=password password=Ebox1234*

echo "Archivo de passwords creado:"
ls -l ${ORACLE_HOME}/dbs/orapw${ORACLE_SID}

echo ""
echo "Creando archivo de parámetros (PFILE)..."
export ORACLE_SID=free
pfile=${ORACLE_HOME}/dbs/init${ORACLE_SID}.ora

if [ -f "${pfile}" ]; then
  read -p "El archivo ${pfile} ya existe, [Enter] para sobrescribir"
fi;

echo \
"db_name=${ORACLE_SID}
memory_target=768M
control_files=(
    /unam/bda/disks/d01/app/oracle/oradata/${ORACLE_SID^^}/control01.ctl,
    /unam/bda/disks/d02/app/oracle/oradata/${ORACLE_SID^^}/control02.ctl,
    /unam/bda/disks/d03/app/oracle/oradata/${ORACLE_SID^^}/control03.ctl
)
db_block_size=8192
db_domain=fi.unam
enable_pluggable_database=true
" > $pfile

echo "Listo."
echo "Comprobando la existencia y contenido del PFILE..."
echo ""
cat ${pfile}

