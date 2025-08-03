whenever sqlerror exit rollback
connect sys/system3 as sysdba;
-- asegúrate de estar en la pdb correspondiente
connect lora_usr/usr123@lora_proy_usr;


-- =======================================
-- MÓDULO USUARIO
-- =======================================
create table usuario (
  usuario_id         number(10,0) primary key,
  nombre_usuario     varchar2(40) not null,
  apellidos          varchar2(60) not null,
  password           varchar2(18) not null,
  curp               varchar2(18) not null,
  rfc                varchar2(13) not null,
  fecha_nacimiento   date not null,
  rol_solicitante    number(1,0) not null,
  rol_inversionista  number(1,0) not null,
  constraint ck_rol_solicitante check (rol_solicitante in (0, 1)),
  constraint ck_rol_inversionista check (rol_inversionista in (0, 1)),
  constraint uk_usuario_curp unique (curp) using index tablespace ts_ebox_usuarios_index,
  constraint uk_usuario_rfc unique (rfc) using index tablespace ts_ebox_usuarios_index
) tablespace ts_ebox_usuarios_data;

create table banco (
  banco_id number(10,0) primary key,
  nombre   varchar2(40) not null
) tablespace ts_ebox_cuentas_data;

create table cuenta_bancaria (
  cuenta_bancaria_id number(10,0) primary key,
  clabe              number(18,0) not null,
  titular            varchar2(80) not null,
  banco_id           number(10,0) not null,
  usuario_id         number(10,0) not null,
  constraint fk_cuenta_banco foreign key (banco_id) references banco(banco_id),
  constraint fk_cuenta_usuario foreign key (usuario_id) references usuario(usuario_id)
) tablespace ts_ebox_cuentas_data;

create table tipo_comprobante (
  tipo_comprobante_id number(10,0) primary key,
  nombre              varchar2(20) not null,
  descripcion         varchar2(40) not null
) tablespace ts_ebox_usuarios_data;

create table ocupacion (
  ocupacion_id number(10,0) primary key,
  nombre       varchar2(40 char) not null
) tablespace ts_ebox_usuarios_data;

create table solicitante (
  usuario_id        number(10,0) primary key,
  direccion         varchar2(80 char) not null,
  foto              blob,
  firma_digital     blob,
  aval_solicitante  number(10,0),
  ocupacion_id      number(10,0) not null,
  constraint fk_solicitante_usuario foreign key (usuario_id) references usuario(usuario_id),
  constraint fk_solicitante_aval foreign key (aval_solicitante) references solicitante(usuario_id),
  constraint fk_solicitante_ocupacion foreign key (ocupacion_id) references ocupacion(ocupacion_id)
) lob (foto, firma_digital) store as securefile (
  tablespace ts_ebox_usuarios_lob
  enable storage in row
  nocache
  logging
) tablespace ts_ebox_usuarios_data;

create table solicitante_documento (
  solicitante_documento_id number(10,0) primary key,
  archivo                  blob,
  tipo_comprobante_id      number(10,0) not null,
  usuario_id               number(10,0) not null,
  constraint fk_documento_comprobante foreign key (tipo_comprobante_id) references tipo_comprobante(tipo_comprobante_id),
  constraint fk_documento_usuario foreign key (usuario_id) references usuario(usuario_id)
) lob (archivo) store as securefile (
  tablespace ts_ebox_usuarios_lob
  enable storage in row
  nocache
  logging
) tablespace ts_ebox_usuarios_data;

create table inversionista (
  usuario_id    number(10,0) primary key,
  monto_mensual number(16,2) not null,
  fecha_cargo   number(2,0) not null,
  constraint fk_inversionista_usuario foreign key (usuario_id) references usuario(usuario_id)
) tablespace ts_ebox_usuarios_data;

create table tarjeta (
  tarjeta_id         number(10,0) primary key,
  numero             number(16,0) not null,
  anio_expiracion    number(4,0) not null,
  mes_expiracion     number(2,0) not null,
  numero_seguridad   number(3,0) not null,
  inversionista_id   number(10,0) not null,
  constraint fk_tarjeta_inversionista foreign key (inversionista_id) references inversionista(usuario_id)
) tablespace ts_ebox_tarjetas_data;

create table historico_cargo_tarjeta (
  historico_cargo_tarjeta_id number(10,0) primary key,
  fecha_hora                 date not null,
  importe                    number(16,2) not null,
  folio                      number(12,0) not null,
  tarjeta_id                 number(10,0) not null,
  constraint fk_cargo_tarjeta foreign key (tarjeta_id) references tarjeta(tarjeta_id)
) tablespace ts_ebox_tarjetas_data;

create table solicitante_url (
  solicitante_url_id number(10,0) primary key,
  direccion_url      varchar2(180 char) not null,
  usuario_id         number(10,0) not null,
  constraint fk_solicitante_url_usuario foreign key (usuario_id) references solicitante(usuario_id)
) tablespace ts_ebox_usuarios_data;

-- =======================================
-- MÓDULO PRÉSTAMO
-- =======================================
connect sys/system3 as sysdba;
connect lora_pre/pre123@lora_proy_pre;
create table ganancia_mensual (
  ganancia_mensual_id        number(10,0) primary key,
  folio                      number(10,0) not null,
  importe_ganado             number(16,2) not null,
  mes                        number(2,0) not null,
  anio                       number(4,0) not null,
  ganancia_acumulada_anual  varchar2(40 char) not null,
  recibo_deposito            blob,
  usuario_id                 number(10,0) not null
) lob (recibo_deposito) store as securefile (
  tablespace ts_ebox_ganancia_lob
  enable storage in row
  nocache
  logging
) tablespace ts_ebox_ganancia_data;

create table perfil_solicitante (
  usuario_id                    number(10,0) primary key,
  prestamos_solicitados        number(3,0) not null,
  prestamos_autorizados        number(3,0) not null,
  prestamos_rechazados         number(3,0) not null,
  prestamos_pagados_a_tiempo  number(3,0) not null,
  prestamos_pagados_anticipado number(3,0) not null,
  n_pagos_no_a_tiempo          number(3,0) not null
) tablespace ts_ebox_prestamo_data;

create table status_prestamo (
  status_prestamo_id number(10,0) primary key,
  clave              varchar2(40 char) not null,
  descripcion        varchar2(400 char) not null
) tablespace ts_ebox_historico_data;

create table solicitud_prestamo (
  solicitud_prestamo_id number(10,0) primary key,
  fecha_solicitud       date not null,
  monto_solicitado      number(16,2) not null,
  numero_pagos          number(3,0) not null,
  frecuencia_pagos      varchar2(25 char) not null,
  usuario_id            number(10,0) not null,
  status_prestamo_id    number(10,0) not null,
  porcentaje_interes    number(3,0) not null,
  constraint fk_solicitud_status foreign key (status_prestamo_id) references status_prestamo(status_prestamo_id)
) tablespace ts_ebox_prestamo_data;

create table historico_status_prestamo (
  historico_status_prestamo_id number(10,0) primary key,
  fecha_status                 date not null,
  solicitud_prestamo_id        number(10,0) not null,
  status_prestamo_id           number(10,0) not null,
  constraint fk_historial_solicitud foreign key (solicitud_prestamo_id) references solicitud_prestamo(solicitud_prestamo_id),
  constraint fk_historial_status foreign key (status_prestamo_id) references status_prestamo(status_prestamo_id)
) tablespace ts_ebox_historico_data;

create table pago_prestamo (
  pago_prestamo_id      number(10,0) primary key,
  numero_pago           number(3,0) not null,
  fecha_proxima         date not null,
  importe               number(16,2) not null,
  fecha_pagada          date not null,
  comprobante_pdf       blob,
  solicitud_prestamo_id number(10,0) not null,
  constraint fk_pago_solicitud foreign key (solicitud_prestamo_id) references solicitud_prestamo(solicitud_prestamo_id)
) lob (comprobante_pdf) store as securefile (
  tablespace ts_ebox_pago_lob
  enable storage in row
  nocache
  logging
) tablespace ts_ebox_pago_data;

create table solicitud_revision (
  solicitud_revision_id  number(10,0) primary key,
  voto                   number(1,0) not null,
  fecha_revision         date not null,
  razon_rechazo          varchar2(100 char),
  solicitud_prestamo_id  number(10,0) not null,
  usuario_id             number(10,0) not null,
  constraint fk_revision_solicitud foreign key (solicitud_prestamo_id) references solicitud_prestamo(solicitud_prestamo_id)
) tablespace ts_ebox_prestamo_data;

create table puntuacion_inversionista (
  puntuacion_inversionista_id number(10,0) primary key,
  puntos_negativos            number(2,0) not null,
  fecha_asignacion            date not null,
  solicitud_revision_id       number(10,0) not null,
  solicitud_prestamo_id       number(10,0) not null,
  constraint fk_puntuacion_revision foreign key (solicitud_revision_id) references solicitud_revision(solicitud_revision_id),
  constraint fk_puntuacion_prestamo foreign key (solicitud_prestamo_id) references solicitud_prestamo(solicitud_prestamo_id)
) tablespace ts_ebox_prestamo_data;
