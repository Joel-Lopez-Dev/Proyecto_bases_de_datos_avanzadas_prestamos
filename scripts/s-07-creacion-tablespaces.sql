
-- Tablespaces para módulo USUARIOS
whenever sqlerror exit rollback
connect sys/system3 as sysdba;
-- Este TS es para almacenar las tablas principales del módulo de usuarios (usuario, solicitante, inversionista, etc.)

alter session set container = lora_proy_usr;

---------------------------------------------------------------------------------------------------------MODULO USUARIO
create tablespace ts_ebox_usuarios_data
datafile 
  '/unam/bda/disks/d12/oradata/FREE/lora_proy_usr/ts_ebox_usuarios_data_01.dbf' size 200m autoextend on next 50m maxsize 800m,
  '/unam/bda/disks/d13/oradata/FREE/lora_proy_usr/ts_ebox_usuarios_data_02.dbf' size 200m autoextend on next 50m maxsize 800m
extent management local 
segment space management auto;


-- Este TS es para almacenar los índices de las tablas del módulo de usuarios
create tablespace ts_ebox_usuarios_index
datafile 
  '/unam/bda/disks/d14/oradata/FREE/lora_proy_usr/ts_ebox_usuarios_index_01.dbf' size 50m autoextend on next 10m maxsize 450m
extent management local uniform size 1m;

-- Este TS es para almacenar datos LOB (como fotos, firmas y documentos) del módulo de usuarios
create bigfile tablespace ts_ebox_usuarios_lob
datafile 
  '/unam/bda/disks/d15/oradata/FREE/lora_proy_usr/ts_ebox_usuarios_lob_01.dbf' size 500m autoextend on next 100m maxsize 900m
extent management local 
segment space management auto;

-- Tablespace para la gestión de tarjetas y su historial de cargos
create tablespace ts_ebox_tarjetas_data
datafile 
  '/unam/bda/disks/d16/oradata/FREE/lora_proy_usr/ts_ebox_tarjetas_data_01.dbf' size 400m autoextend on next 10m maxsize 700m,
  '/unam/bda/disks/d17/oradata/FREE/lora_proy_usr/ts_ebox_tarjetas_data_02.dbf' size 400m autoextend on next 10m maxsize 700m
extent management local
segment space management auto;


-- Tablespace para las cuentas bancarias y catálogos bancarios
create tablespace ts_ebox_cuentas_data
datafile 
  '/unam/bda/disks/d18/oradata/FREE/lora_proy_usr/ts_ebox_cuentas_data_01.dbf' size 100m autoextend on next 10m maxsize 400m
extent management local
segment space management auto;

-- Este TS es usado por Oracle para operaciones temporales como sorts, joins, cargas masivas, etc.
create temporary tablespace ts_ebox_temp_u
tempfile '/unam/bda/disks/d18/oradata/FREE/lora_proy_usr/ts_ebox_temp_u_01.dbf' size 500m
autoextend on next 100m
extent management local uniform size 1m;
----------------------------------------------------------------------------------------------------------- Tablespaces para módulo PRÉSTAMOS
connect sys/system3 as sysdba;
-- Este TS es para almacenar las tablas principales del módulo de usuarios (usuario, solicitante, inversionista, etc.)

alter session set container = lora_proy_pre;
-- Este TS es para almacenar las tablas principales del módulo de préstamos (solicitud, pago, puntuacion, perfil solicitante)

create tablespace ts_ebox_prestamo_data
datafile 
  '/unam/bda/disks/d19/oradata/FREE/lora_proy_pre/ts_ebox_prestamo_data_01.dbf' size 200m autoextend on next 10m maxsize 800m,
  '/unam/bda/disks/d20/oradata/FREE/lora_proy_pre/ts_ebox_prestamo_data_02.dbf' size 200m autoextend on next 10m maxsize 800m
extent management local
segment space management auto;

-- Este TS es para almacenar los índices del módulo de préstamos
create tablespace ts_ebox_prestamo_index
datafile '/unam/bda/disks/d21/oradata/FREE/lora_proy_pre/ts_ebox_prestamo_index_01.dbf' size 50m autoextend on next 10m maxsize 450m
extent management local uniform size 1m;

-- Este TS es para almacenar datos históricos de cualquier módulo, particionados por fecha si aplica
create bigfile tablespace ts_ebox_historico_data
datafile '/unam/bda/disks/d21/oradata/FREE/lora_proy_pre/ts_ebox_historico_data_01.dbf' size 500m autoextend on next 100m maxsize 900m
extent management local 
segment space management auto;


-- Tablespace para los registros de la tabla pago_prestamo
create tablespace ts_ebox_pago_data
datafile 
  '/unam/bda/disks/d22/oradata/FREE/lora_proy_pre/ts_ebox_pago_data_01.dbf' size 200m autoextend on next 10m maxsize 800m,
  '/unam/bda/disks/d23/oradata/FREE/lora_proy_pre/ts_ebox_pago_data_02.dbf' size 200m autoextend on next 10m maxsize 800m
extent management local
segment space management auto;

-- Tablespace para los registros de la tabla ganancia_mensual
create tablespace ts_ebox_ganancia_data
datafile 
  '/unam/bda/disks/d22/oradata/FREE/lora_proy_pre/ts_ebox_ganancia_data_01.dbf' size 200m autoextend on next 10m maxsize 800m,
  '/unam/bda/disks/d23/oradata/FREE/lora_proy_pre/ts_ebox_ganancia_data_02.dbf' size 200m autoextend on next 10m maxsize 800m
extent management local
segment space management auto;

--------------------------------------------------------------------------------------------
-- Tablespace exclusivo para los comprobantes de pago_prestamo
create bigfile tablespace ts_ebox_pago_lob
datafile 
  '/unam/bda/disks/d24/oradata/FREE/lora_proy_pre/ts_ebox_pago_lob_01.dbf' size 500m autoextend on next 100m maxsize 900m
extent management local 
segment space management auto;

-- Tablespace exclusivo para los recibos de ganancia mensual
create bigfile tablespace ts_ebox_ganancia_lob
datafile 
  '/unam/bda/disks/d25/oradata/FREE/lora_proy_pre/ts_ebox_ganancia_lob_01.dbf' size 500m autoextend on next 100m maxsize 900m
extent management local 
segment space management auto;



-- Tablespace exclusivo para índices relacionados con pagos y ganancias mensuales
create tablespace ts_ebox_pago_ganancia_index
datafile '/unam/bda/disks/d25/oradata/FREE/lora_proy_pre/ts_ebox_pago_ganancia_index_01.dbf' size 50m autoextend on next 10m maxsize 450m
extent management local uniform size 1m;


-- Tablespace temporal

-- Este TS es usado por Oracle para operaciones temporales como sorts, joins, cargas masivas, etc.
create temporary tablespace ts_ebox_temp_p
tempfile '/unam/bda/disks/d25/oradata/FREE/lora_proy_pre/ts_ebox_temp_p_01.dbf' size 500m
autoextend on next 100m
extent management local uniform size 1m;
