-- ================================================
-- Script: s-05-crea-pdb-ordinario.sql
-- Descripción: Crea las PDBs para el sistema de préstamos
-- Autor: yo
-- ================================================

-- Conexión como SYS para crear las PDBs
connect sys/system3 as sysdba;

-- =======================
-- PDB: lora_proy_usr
-- =======================
create pluggable database lora_proy_usr
admin user jlr_u_admin identified by jlr_u_admin
path_prefix = '/opt/oracle/oradata/FREE'
file_name_convert = ('/pdbseed/', '/lora_proy_usr/');

prompt Abrir la PDB lora_proy_usr
alter pluggable database lora_proy_usr open;

prompt Guardar el estado de la PDB lora_proy_usr
alter pluggable database lora_proy_usr save state;

-- =======================
-- PDB: lora_proy_pre
-- =======================
connect sys/system3 as sysdba;
create pluggable database lora_proy_pre
admin user jlr_p_admin identified by jlr_p_admin
path_prefix = '/opt/oracle/oradata/FREE'
file_name_convert = ('/pdbseed/', '/lora_proy_pre/');

prompt Abrir la PDB lora_proy_pre
alter pluggable database lora_proy_pre open;

prompt Guardar el estado de la PDB lora_proy_pre
alter pluggable database lora_proy_pre save state;

-- ================================================
-- Fin del script
-- ================================================


