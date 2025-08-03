-- ============================================
-- script: s-07-creacion-usuarios.sql
-- descripción: creación de los usuarios del proyecto ebox
-- contenedor: pdb lora_proy_ebox
-- ============================================
whenever sqlerror exit rollback
connect sys/system3 as sysdba;
-- asegúrate de estar en la pdb correspondiente
alter session set container = lora_proy_usr;

create user lora_usr
identified by usr123
default tablespace ts_ebox_usuarios_data
temporary tablespace ts_ebox_temp_u
quota 700M on ts_ebox_usuarios_data
quota 400M on ts_ebox_usuarios_index
quota 800M on ts_ebox_usuarios_lob
quota 600M on ts_ebox_tarjetas_data
quota 500M on ts_ebox_cuentas_data;

grant connect to lora_usr;

grant create table,
      create view,
      create sequence,
      create procedure,
      create trigger,
      create type
to lora_usr;


-- ============================================
-- usuario para el módulo préstamos
-- ============================================
connect sys/system3 as sysdba;
alter session set container = lora_proy_pre;

create user lora_pre
identified by pre123
default tablespace ts_ebox_prestamo_data
temporary tablespace ts_ebox_temp_p
quota 700M on ts_ebox_prestamo_data
quota 400M on ts_ebox_prestamo_index
quota 800M on ts_ebox_historico_data
quota 700M on ts_ebox_pago_data
quota 700M on ts_ebox_ganancia_data
quota 800M on ts_ebox_pago_lob
quota 800M on ts_ebox_ganancia_lob
quota 400M on ts_ebox_pago_ganancia_index;

grant connect to lora_pre;

grant create table,
      create view,
      create sequence,
      create procedure,
      create trigger,
      create type
to lora_pre;

