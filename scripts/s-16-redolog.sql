whenever sqlerror exit sql.sqlcode;
connect sys/system3 as sysdba 
alter database add logfile group 4 size 80M blocksize 512;
alter database add logfile group 5 size 80M blocksize 512;
alter database add logfile group 6 size 80M blocksize 512;



--miembros para el grupo 4
alter database add logfile member '/unam/bda/disks/d01/app/oracle/oradata/FREE/redo04a.log' to group 4;
alter database add logfile member '/unam/bda/disks/d02/app/oracle/oradata/FREE/redo04b.log' to group 4;
--miembros para el grupo 5
alter database add logfile member '/unam/bda/disks/d01/app/oracle/oradata/FREE/redo05a.log' to group 5;
alter database add logfile member '/unam/bda/disks/d02/app/oracle/oradata/FREE/redo05b.log' to group 5;
--miembros para el grupo 6
alter database add logfile member '/unam/bda/disks/d01/app/oracle/oradata/FREE/redo06a.log' to group 6;
alter database add logfile member '/unam/bda/disks/d02/app/oracle/oradata/FREE/redo06b.log' to group 6;


alter database drop logfile group 1;
alter database drop logfile group 2;
alter database drop logfile group 3;
