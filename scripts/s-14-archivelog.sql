-- conexión como sysdba
whenever sqlerror exit sql.sqlcode;
connect sys/system3 as sysdba;

-- crear un respaldo del spfile en pfile
create pfile='/unam/bda/practicas/proy/init_backup.ora' from spfile;

-- configurar parámetros permanentes
alter system set log_archive_format='arch_free_%t_%s_%r.arc' scope=spfile;
alter system set log_archive_min_succeed_dest=1 scope=spfile;
alter system set log_archive_dest_1='location=/unam/bda/archivelogs/FREE/disk_a mandatory' scope=spfile;
alter system set log_archive_dest_2='LOCATION=USE_DB_RECOVERY_FILE_DEST' scope=spfile;
alter system set log_archive_max_processes=2 scope=spfile;

-- apagar base de datos
shutdown immediate;

-- iniciar en modo mount para cambiar a archivelog
startup mount;

-- habilitar modo archivelog
alter database archivelog;

-- abrir la base de datos
alter database open;

-- verificar
archive log list;

-- respaldar nuevamente el spfile
create pfile='/unam/bda/practicas/proy/init_backup_after_archivelog.ora' from spfile;

-- forzar un archivado manual
alter system archive log current;

-- desde sistema operativo listar archivos
-- (este comando sería desde consola, no sql):
-- ls -l /unam/bda/archivelogs/FREE/disk_a
-- ls -l /unam/bda/archivelogs/FREE/disk_b

-- consulta para ver info de los archived redo logs
select name, dest_id, sequence#, status
from v$archived_log;

