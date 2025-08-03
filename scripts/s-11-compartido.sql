-- script: s-proy-modos-conexion.sql
-- Configurar modo compartido y pool de conexiones para el proyecto

whenever sqlerror exit sql.sqlcode;

-- Conectarse como SYSDBA en CDB raíz
connect sys/system3 as sysdba;

-- Habilitar modo compartido
alter system set dispatchers = '(protocol=tcp)(dispatchers=4)' scope=memory;
alter system set shared_servers = 8 scope=memory;

-- Verificar
show parameter dispatchers;
show parameter shared_servers;

-- Recargar listener
host lsnrctl reload;

-- Verificar servicios
host lsnrctl services;

-- Iniciar pool de conexiones
exec dbms_connection_pool.start_pool();

-- Configurar parámetros del pool
exec dbms_connection_pool.alter_param ('', 'maxsize', '100');
exec dbms_connection_pool.alter_param ('', 'minsize', '80');
exec dbms_connection_pool.alter_param ('', 'inactivity_timeout', '3600');
exec dbms_connection_pool.alter_param ('', 'max_think_time', '3600');

-- Fin de configuración

