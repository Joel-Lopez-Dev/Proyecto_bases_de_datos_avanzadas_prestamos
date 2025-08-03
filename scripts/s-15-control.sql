-- 1. Detener la instancia para asegurarse que los archivos de control estén cerrados
shutdown immediate;

-- 2. Crear un respaldo del spfile y generar un pfile
create pfile='/unam/bda/practicas/proy/pfile.ora' from spfile;

-- 3. Iniciar en modo nomount
startup nomount;

-- 4. Respaldar el valor del parámetro control_files (mostrar las rutas actuales)
show parameter control_files;


idle> show parameter control_files;

NAME				     TYPE
------------------------------------ ---------------------------------
VALUE
------------------------------
control_files			     string
/unam/bda/disks/d01/app/oracle
/oradata/FREE/control01.ctl, /
unam/bda/disks/d02/app/oracle/
oradata/FREE/control02.ctl, /u
nam/bda/disks/d03/app/oracle/o
radata/FREE/control03.ctl
idle> 

-- 5. Hacer reset del parámetro control_files a nivel spfile
alter system reset control_files scope=spfile;

-- 6. Reiniciar la instancia en modo nomount
shutdown immediate;
startup nomount;

-- 7. Restaurar el archivo de control desde una de las copias existentes (RMAN lo restaurará en FRA)
-- Ejecutar en RMAN
rman target /

restore controlfile from '/unam/bda/disks/d01/app/oracle/oradata/FREE/control01.ctl';

-- 8. Validar el valor del parámetro control_files
show parameter control_files;

-- 9. Eliminar la copia de control03
-- Ejecutar esto en la terminal de Oracle
su -l oracle
rm /unam/bda/d03/app/oracle/oradata/FREE/control03.ctl

-- 10. Modificar el valor del parámetro control_files para incluir las tres copias, con una en la FRA
alter system set control_files='/unam/bda/disks/d26/fast-reco-area/FREE/controlfile/o1_mf_m48jx7qc_.ctl','/unam/bda/disks/d01/app/oracle/oradata/FREE/control01.ctl','/unam/bda/disks/d02/app/oracle/oradata/FREE/control02.ctl' scope=spfile;

-- 11. Reiniciar la instancia en modo open y verificar las rutas de los archivos de control
shutdown immediate;
startup open;

-- Ejecutar en SQL*Plus para verificar las rutas y la FRA
select * from v$controlfile;

