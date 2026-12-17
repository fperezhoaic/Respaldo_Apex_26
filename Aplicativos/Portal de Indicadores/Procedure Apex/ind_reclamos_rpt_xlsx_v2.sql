create or replace PROCEDURE IND_RECLAMOS_RPT_XLSX_V2 
AUTHID CURRENT_USER 

IS
    l_context       apex_exec.t_context;
    l_export        apex_data_export.t_export;
    l_sql           VARCHAR2(4000);
    l_file_name     VARCHAR2(100) := 'RECLAMOS_ABIERTOS_AJS_' ||
                                to_char(sysdate, 'YYYYMMDD_HH24MISS') || '.xlsx';
    l_body          VARCHAR2(4000);
    l_mail_id       NUMBER;
    l_to            VARCHAR2(500);
    l_cc            VARCHAR2(500);
    l_from          VARCHAR2(500);
    l_subject       VARCHAR2(500);
    v_cod_ajs       VARCHAR2(10);
    v_current_adj   VARCHAR2(200);
    v_filename      VARCHAR2(100);
    l_blob          BLOB;
    v_ambiente      VARCHAR2(50);
    
BEGIN

SELECT SYS_CONTEXT('USERENV', 'DB_NAME') 
    INTO v_ambiente 
    FROM DUAL;
   
   EXECUTE IMMEDIATE 'ALTER SESSION SET NLS_LANGUAGE=''SPANISH''';
    
    l_from      := 'Info@Onealliancepr.Com' ; 
    l_subject   := '**TEST** Informe de Reclamaciones Abiertas por Ajustador';
    
/*   
FOR adj IN (SELECT DISTINCT 
                COD_AJS, EMAIL_AJUSTADOR 
              FROM IND_RECLAMOS_AJS 
             WHERE AJUSTADOR_ACT IS NOT NULL
               AND EMAIL_AJUSTADOR <> ' '  
               AND (LOWER(EMAIL_AJUSTADOR) LIKE '%@onealliance%' OR (INDICADOR_AJS = 'INTERNO' AND LOWER(EMAIL_AJUSTADOR) NOT LIKE '%@onealliance%'))
            )
    LOOP
    l_to        := 'mildred.rodriguez@onealliance.com'; --adj.EMAIL_AJUSTADOR;
    v_cod_ajs   := adj.COD_AJS;
    v_filename  := 'Reclamaciones_Abiertas_' || TRIM(v_cod_ajs) || '_' || TO_CHAR(SYSDATE, 'YYYYMMDD') || '.xlsx';

    ----------------------------------------------------
    -- GENERATE CSV AND EMAIL IT
    ----------------------------------------------------
    
    l_sql := q'[
     SELECT RAMO
    ,NUM_RECLAMO AS "Número De Reclamación"
    ,SUFIJO
    ,DESCRIPCION_RECLAMO AS "Descripción Tipo Reclamación"
    ,FECHA_NOTIFICACION AS "Fecha De Notificación"
    ,FECHA_DECLARACION  AS "Fecha Declaración"
    ,FECHA_INCIDENTE    AS "Fecha De Incidente"
    ,ESTATUS_RECLAMO    AS "Estatus De Reclamación"
    ,ESTATUS_SUFIJO     AS "Estatus del Sufijo"
    ,FECHA_REAPERTURA   AS "Fecha De Reapertura"
    ,AGING_REOPEN       AS "Días Reabierto"
    ,CASE WHEN AGING_REOPEN > 120 THEN 'Más de 120 Días'
          WHEN AGING_REOPEN BETWEEN 91 AND 120 THEN '91 A 120 Días'
          WHEN AGING_REOPEN BETWEEN 61 AND  90 THEN '61 A  90 Días'
          WHEN AGING_REOPEN BETWEEN 46 AND  60 THEN '46 A  60 Días'
          WHEN AGING_REOPEN BETWEEN 31 AND  45 THEN '31 A  45 Días'
          WHEN AGING_REOPEN BETWEEN  1 AND  30 THEN '30 Días O Menos'
          ELSE NULL 
          END AS "Rango de Días Reabierto" 
    ,AJUSTADOR_ACT      AS "Nombre De Ajustador Actual"
    ,POLIZA             AS "Número de Póliza"
    ,NOMBRE_ASEGURADO   AS "Nombre De Asegurado"
    ,RESERVA_INDEM      AS "Total Reserva Indemnización"
    ,RESERVA_GASTOS     AS "Total Reserva Gastos"
    ,SUF_PAGO_INDEM     AS "Pagos Indemnización-sufijo"
    ,PAGOS_INDEM        AS "Pago Indemnización"
    ,SUF_PAGO_GASTO_I   AS "Pago de Gasto-sufijo"
    ,PAGOS_GASTO        AS "Pagos de Gastos"
    ,CASE WHEN TRIM(LEGAL) IS NOT NULL THEN 'Legal' End AS "Legal"
    ,MUNICIPIO
    ,CASE WHEN TRIM(GOBIERNO) IS NOT NULL THEN 'Gobierno' End AS "Gobierno"
    ,FECHA_REPORTE AS "Fecha Del Reporte"
    ,AGING AS "Días Abierto"
    ,CASE WHEN AGING > 120 THEN 'Más de 120 Días'
          WHEN AGING BETWEEN 91 AND 120 THEN '91 A 120 Días'
          WHEN AGING BETWEEN 61 AND  90 THEN '61 A  90 Días'
          WHEN AGING BETWEEN 46 AND  60 THEN '46 A  60 Días'
          WHEN AGING BETWEEN 31 AND  45 THEN '31 A  45 Días'
          WHEN AGING BETWEEN  1 AND  30 THEN '30 Días O Menos'
          ELSE NULL
          END AS "Rango de Días"
     FROM IND_RECLAMOS_AJS_V2
        WHERE COD_AJS = ]'
        || '''' || v_cod_ajs || ''''    
        || ' ORDER BY NUM_RECLAMO';

    -- Open execution context
    l_context := apex_exec.open_query_context(
        p_location    => apex_exec.c_location_local_db,
        p_sql_query   => l_sql
    );

    -- Execute export to xlsx format
    l_export := apex_data_export.export (
        p_context     => l_context,
        p_format      => apex_data_export.c_format_xlsx
    );

-- Close the query context
    apex_exec.close(l_context);

    l_body := 'Hola,' || chr(13) || chr(10) ||
              '**Se adjunta tabla con las reclamaciones abiertas.**' || chr(13) ;

    l_mail_id := apex_mail.send(
        p_to       => 'mildred.rodriguez@onealliancepr.com', --l_to,
        p_from     => l_from,
        p_subj     => l_subject,
        p_body     => l_body
    );
    
    apex_mail.add_attachment(
        p_mail_id    => l_mail_id,
        p_attachment => l_export.content_blob,
        p_filename   => v_filename, 
        p_mime_type  => l_export.mime_type
    );

    apex_mail.push_queue;
    
    END LOOP;
 */       
    -- Enviar el archivo completo a Isela y Gadiel
    ----------------------------------------------------
    -- GENERATE xlsx AND EMAIL IT
    ----------------------------------------------------

    l_sql := q'[
     SELECT 
      NUM_RECLAMO               AS "Número De Reclamación"
     ,SUFIJO                    AS "Sufijo"
     ,DESCRIPCION_SUFIJO        AS "Descripcion del Sufijo"
     ,DESCRIPCION_RECLAMO       AS "Descripción Tipo Reclamación"
     ,FECHA_NOTIFICACION        AS "Fecha De Notificación"
     ,FECHA_DECLARACION         AS "Fecha Declaración"
     ,FECHA_INCIDENTE           AS "Fecha De Incidente"
     ,ESTATUS_RECLAMO           AS "Estatus De Reclamación"
     ,ESTATUS_SUFIJO            AS "Estatus del Sufijo"
     ,FECHA_REAPERTURA          AS "Fecha De Reapertura"
     ,AGING_REOPEN              AS "Días Reabierto"
     ,CASE WHEN AGING_REOPEN > 120 THEN 'Más de 120 Días'
          WHEN AGING_REOPEN BETWEEN 91 AND 120 THEN '91 A 120 Días'
          WHEN AGING_REOPEN BETWEEN 61 AND  90 THEN '61 A  90 Días'
          WHEN AGING_REOPEN BETWEEN 46 AND  60 THEN '46 A  60 Días'
          WHEN AGING_REOPEN BETWEEN 31 AND  45 THEN '31 A  45 Días'
          WHEN AGING_REOPEN BETWEEN  1 AND  30 THEN '30 Días O Menos'
          ELSE NULL 
          END                   AS "Rango de Días Reabierto" 
     ,AJUSTADOR_ACT             AS "Nombre De Ajustador Actual"
     ,POLIZA                    AS "Número de Póliza"
     ,NOMBRE_ASEGURADO          AS "Nombre De Asegurado"
     ,PRODUCTOR                 AS "Productor"
     ,TOTAL_RESERVA_INDEM       AS "Total Reserva Indemnización"
     ,RESERVA_INDEM_SUF         AS "Reserva Indemnización-suf"
     ,RESERVA_INDEM_ORIG_SUF    AS "Reserva Indem Original-suf"
     ,TOTAL_RESERVA_GASTOS      AS "Total Reserva Gastos"
     ,RESERVA_GASTOS_SUF        AS "Reserva Gastos-sufijo"
     ,RESERVA_GASTOS_ORIG_SUF   AS "Reserva Gasto Original-suf"
     ,TOTAL_PAGOS_INDEM         AS "Total Pagos de Indemnización"
     ,SUF_PAGO_INDEM            AS "Pagos Indemnización-sufijo"
     ,TOTAL_PAGOS_GASTO         AS "Total Pagos de Gastos"
     ,SUF_PAGO_GASTO_I          AS "Pago de Gasto-sufijo"
     ,MT_SALVAMENTO             AS "Total Salvamento"
     ,CASE WHEN TRIM(LEGAL) IS NOT NULL THEN 'Legal' End 
                                AS "Legal"
     ,MUNICIPIO
     ,CASE WHEN TRIM(GOBIERNO) IS NOT NULL THEN 'Gobierno' End AS "Gobierno"
     ,FECHA_REPORTE             AS "Fecha Del Reporte"
     ,AGING                     AS "Días Abierto"
     ,CASE WHEN AGING > 120 THEN 'Más de 120 Días'
          WHEN AGING BETWEEN 91 AND 120 THEN '91 A 120 Días'
          WHEN AGING BETWEEN 61 AND  90 THEN '61 A  90 Días'
          WHEN AGING BETWEEN 46 AND  60 THEN '46 A  60 Días'
          WHEN AGING BETWEEN 31 AND  45 THEN '31 A  45 Días'
          WHEN AGING BETWEEN  1 AND  30 THEN '30 Días O Menos'
          ELSE NULL
          END                   AS "Rango de Días"
     ,EMAIL_AJUSTADOR           AS "Email Del Ajustador"
     ,RAMO                      AS "Ramo"
     --,FACTURA AS "Monto Facturado"
     FROM IND_RECLAMOS_AJS_V2  ]' 
        || ' ORDER BY NUM_RECLAMO, SUFIJO';
l_to        := 'mildred.rodriguez@onealliancepr.com';
l_cc        := 'mildred.rodriguez@onealliancepr.com';
    IF v_ambiente = 'APEXPROD' THEN
        l_subject   := 'Informe de Reclamaciones Abiertas por Ajustador - ' || trim(v_ambiente);
        l_body      := 'Hola,' || chr(13) || chr(10) ||
                      'El informe que contiene las reclamaciones abiertas hasta hoy, ha sido creado exitosamente.' || chr(13) || chr(10) ||
                      'Se adjunta el archivo correspondiente. Gracias.   ';
    --  l_to        := 'isela.carlo@onealliancepr.com, gcardona@onealliancepr.com';
        l_to        := 'monica.borges@onealliancepr.com, jrivera@onealliancena.com';
    ELSE
        l_subject   := '**TEST** Informe de Reclamaciones Abiertas por Ajustador - ' || trim(v_ambiente);
        l_body      := 'Hola,' || chr(13) || chr(10) ||
                      '** TEST ** El informe que contiene las reclamaciones abiertas hasta hoy, ha sido creado exitosamente.' || chr(13) || chr(10) ||
                      'Se adjunta el archivo correspondiente. Gracias.   ';
        l_to        := 'mildred.rodriguez@onealliancepr.com';
        l_cc        := 'mildred.rodriguez@onealliancepr.com';
    END  IF;

        -- Open execution context
    l_context := apex_exec.open_query_context
    (
        p_location    => apex_exec.c_location_local_db,
        p_sql_query   => l_sql
    );

    -- Execute export to xlsx format
    l_export := apex_data_export.export 
    (
    p_context => l_context,
    p_format  => apex_data_export.c_format_xlsx
    );

-- Close the query context
    apex_exec.close(l_context);

    l_mail_id := apex_mail.send
    (
        p_to       => l_to,
        p_cc       => l_cc,
        p_from     => l_from,
        p_subj     => l_subject,
        p_body     => l_body
    );

    apex_mail.add_attachment
    (
        p_mail_id    => l_mail_id,
        p_attachment => l_export.content_blob,
        p_filename   => l_file_name,
        p_mime_type  => l_export.mime_type
    );

    apex_mail.push_queue;
        
    EXCEPTION
    WHEN OTHERS THEN
        BEGIN
            apex_exec.close(l_context);
        EXCEPTION
            WHEN OTHERS THEN NULL;
        END;
        
        BEGIN
        -- Enviar email si hubo error
            apex_mail.send
                (
                p_to   => 'mildred.rodriguez@onealliancepr.com',--'pritsupport@onealliancepr.com',
                p_cc   => 'mildred.rodriguez@onealliancepr.com',
                p_from => l_from,
                p_subj => 'Error en proceso que corre en APEX Automation',
                p_body => 'Procedimiento ejecutado desde Auto_Reclamaciones abiertas automation en APEX generó error: ' || chr(10) ||
                            SQLERRM || chr(10) ||
                            DBMS_UTILITY.FORMAT_ERROR_BACKTRACE
                );
            COMMIT;
            
            apex_mail.push_queue;
        END;

        RAISE;
    
END;
/