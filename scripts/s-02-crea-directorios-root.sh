#@Autor: López Ramírez Joel Angel
#@Descripción: Creación de directorios 

# A. Crear directorios para los datafiles del contenedor cdb$root.
cd /opt/oracle
mkdir -p oradata/${ORACLE_SID^^}
chown -R oracle:oinstall oradata
chmod -R 750 oradata

# B. Crear el directorio para la PDB pdb$seed.
cd /opt/oracle/oradata/${ORACLE_SID^^}
mkdir -p pdbseed
chown oracle:oinstall pdbseed
chmod 750 pdbseed

#C. Crear directorios para Redo Log y control files.
cd /unam/bda/disks/d01
mkdir -p app/oracle/oradata/${ORACLE_SID^^}
chown -R oracle:oinstall app
chmod -R 750 app

cd /unam/bda/disks/d02
mkdir -p app/oracle/oradata/${ORACLE_SID^^}
chown -R oracle:oinstall app
chmod -R 750 app

cd /unam/bda/disks/d03
mkdir -p app/oracle/oradata/${ORACLE_SID^^}
chown -R oracle:oinstall app
chmod -R 750 app

# D. Crear directorio d11 y luego el de FRA.
mkdir -p /unam/bda/disks/d11
mkdir -p /unam/bda/disks/d11/fra
chown -R oracle:oinstall /unam/bda/disks/d11
chmod -R 750 /unam/bda/disks/d11



# E. Crear directorios para Archived Redo Logs (dos ubicaciones).
mkdir -p /unam/bda/archivelogs/${ORACLE_SID^^}/disk_a
mkdir -p /unam/bda/archivelogs/${ORACLE_SID^^}/disk_b

chown -R oracle:oinstall /unam/bda/archivelogs
chmod -R 750 /unam/bda/archivelogs

# F. Mostrar los directorios creados
echo "Mostrando directorio de data files"
ls -l /opt/oracle/oradata

echo "Mostrando directorios para control files y Redo Logs"
ls -l /unam/bda/disks/d0*/app/oracle/oradata

echo "Mostrando directorio de FRA"
ls -l /unam/bda/disks/d11/fra

echo "Mostrando directorios de Archived Redo Logs"
ls -l /unam/bda/archivelogs/${ORACLE_SID^^}



