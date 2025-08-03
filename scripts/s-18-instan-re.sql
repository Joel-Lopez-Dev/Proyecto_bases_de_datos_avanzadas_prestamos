-- 1. Generación de datos para REDO logs

begin
    for i in 1..100000 loop
        insert into perfil_solicitante (
            usuario_id, prestamos_solicitados, prestamos_autorizados, 
            prestamos_rechazados, prestamos_pagados_a_tiempo, 
            prestamos_pagados_anticipado, n_pagos_no_a_tiempo
        ) values (
            i, 
            mod(i, 10), 
            mod(i, 5), 
            mod(i, 3), 
            mod(i, 7), 
            mod(i, 2), 
            mod(i, 6)
        );
        commit;
    end loop;
end;
/

-- 2. Simular un fallo de instancia (shutdown abort)
shutdown abort;

-- 3. Iniciar la base de datos para realizar el Instance Recovery
startup;

-- 4. Verificar el tiempo de recuperación
select * from v$instance_recovery;

-- 5. Ajustar el parámetro fast_start_mttr_target
alter system set fast_start_mttr_target = 300 scope=spfile;

-- 6. Reiniciar la base de datos para aplicar el cambio
shutdown immediate;
startup;

-- 7. Volver a simular el proceso de Instance Recovery
shutdown abort;
startup;

-- 8. Verificar el tiempo de recuperación nuevamente
select * from v$instance_recovery;

