-- ================================================
-- Script: s-01-habilita-fra.sql
-- Descripción: Configura la FRA (4GB) solo en SPFILE
-- Ruta FRA: /unam/bda/disks/d11/fra
-- Retención: 7 días (10080 min)
-- Requiere reinicio de la instancia
-- ================================================
whenever sqlerror exit rollback
-- Establecer ruta de la FRA
alter system set db_recovery_file_dest = '/unam/bda/disks/d26/fast-reco-area' scope=spfile;

-- Establecer tamaño de la FRA (usando unidades G)
alter system set db_recovery_file_dest_size = 4G scope=spfile;

-- Establecer retención de flashback logs en minutos (7 días)
alter system set db_flashback_retention_target = 10080 scope=spfile;

prompt ==== FRA configurada en SPFILE. Reinicia la instancia para aplicar los cambios ====

