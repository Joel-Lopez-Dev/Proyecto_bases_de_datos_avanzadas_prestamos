-- Índices para módulo usuario
create index idx_usuario_rol 
on usuario (rol_solicitante, rol_inversionista)
tablespace ts_ebox_usuarios_index;

create unique index idx_banco_nombre 
on banco (nombre)
tablespace ts_ebox_cuentas_data;

create unique index idx_cliente_clabe 
on cuenta_bancaria (clabe)
tablespace ts_ebox_cuentas_data;

create unique index idx_ocupacion_nombre 
on ocupacion (nombre)
tablespace ts_ebox_usuarios_index;

create unique index idx_folio_hist_tarjeta 
on historico_cargo_tarjeta (folio)
tablespace ts_ebox_tarjetas_data;






-- Índices para módulo préstamo
create index idx_ganancia_usuario_anio 
on ganancia_mensual (usuario_id, anio)
tablespace ts_ebox_prestamo_index;

create unique index idx_ganancia_usuario_folio 
on ganancia_mensual (folio)
tablespace ts_ebox_pago_ganancia_index;

create index idx_perfil_usuario 
on perfil_solicitante (usuario_id)
tablespace ts_ebox_prestamo_index;

create unique index idx_status_clave 
on status_prestamo (clave)
tablespace ts_ebox_historico_data;


create index idx_pago_fecha 
on pago_prestamo (fecha_proxima, fecha_pagada)
tablespace ts_ebox_pago_ganancia_index;
