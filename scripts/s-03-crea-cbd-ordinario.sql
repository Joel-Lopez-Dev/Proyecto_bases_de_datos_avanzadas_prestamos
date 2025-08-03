--@Autor: López Ramírez Joel Angel
--@Descripción: Creación de la cdb completa con control files y fra

connect sys/Ebox1234* as sysdba

startup nomount

whenever sqlerror exit rollback

create database free
  user sys identified by system3
  user system identified by system3
  logfile group 1 (
    '/unam/bda/disks/d01/app/oracle/oradata/FREE/redo01a.log',
    '/unam/bda/disks/d02/app/oracle/oradata/FREE/redo01b.log',
    '/unam/bda/disks/d11/fra/redo01c.log'
  ) size 50m blocksize 512,
  group 2 (
    '/unam/bda/disks/d01/app/oracle/oradata/FREE/redo02a.log',
    '/unam/bda/disks/d02/app/oracle/oradata/FREE/redo02b.log',
    '/unam/bda/disks/d11/fra/redo02c.log'
  ) size 50m blocksize 512,
  group 3 (
    '/unam/bda/disks/d01/app/oracle/oradata/FREE/redo03a.log',
    '/unam/bda/disks/d02/app/oracle/oradata/FREE/redo03b.log',
    '/unam/bda/disks/d11/fra/redo03c.log'
  ) size 50m blocksize 512
  maxloghistory 1
  maxlogfiles 16
  maxlogmembers 3
  maxdatafiles 1024
  character set al32utf8
  national character set al16utf16
  extent management local
    datafile '/opt/oracle/oradata/FREE/system01.dbf'
      size 500m autoextend on next 10m maxsize unlimited
  sysaux datafile '/opt/oracle/oradata/FREE/sysaux01.dbf'
    size 300m autoextend on next 10m maxsize unlimited
  default tablespace users
    datafile '/opt/oracle/oradata/FREE/users01.dbf'
    size 50m autoextend on next 10m maxsize unlimited
  default temporary tablespace tempts1
    tempfile '/opt/oracle/oradata/FREE/temp01.dbf'
    size 20m autoextend on next 1m maxsize unlimited
  undo tablespace undotbs1
    datafile '/opt/oracle/oradata/FREE/undotbs01.dbf'
    size 100m autoextend on next 5m maxsize unlimited
  enable pluggable database
    seed
      file_name_convert = ('/opt/oracle/oradata/FREE',
                          '/opt/oracle/oradata/FREE/pdbseed')
    system datafiles size 250m autoextend on next 10m maxsize unlimited
    sysaux datafiles size 200m autoextend on next 10m maxsize unlimited
  local undo on
;

alter user sys identified by system3;
alter user system identified by system3;






