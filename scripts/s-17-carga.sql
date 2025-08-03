-- 1. Deshabilitar la generación de REDO logs (Modo NOLOGGING)
alter database noarchivelog;

-- 2. Insertar 2,000 registros en la tabla 'usuario'
begin
    for i in 1..2000 loop
        insert into usuario (
            usuario_id, nombre_usuario, apellidos, password, curp, rfc, 
            fecha_nacimiento, rol_solicitante, rol_inversionista
        ) values (
            i, 
            'Nombre_' || i, 
            'Apellido_' || i, 
            'password_' || i, 
            'CURP_' || to_char(i, 'FM0000000000'), 
            'RFC_' || to_char(i, 'FM00000000000'),
            to_date('1990-01-01', 'YYYY-MM-DD') + (i mod 3650),  -- Fecha de nacimiento aleatoria
            case when mod(i, 2) = 0 then 1 else 0 end,  -- Rol solicitante
            case when mod(i, 2) = 0 then 0 else 1 end   -- Rol inversionista
        );
        commit;
    end loop;
end;
/

-- 3. Habilitar la generación de REDO logs (Modo ARCHIVELOG)
shutdown immediate;
startup mount;
alter database archivelog;
alter database open;

-- 4. Verificar el estado de los archivos de REDO logs
archive log list;

