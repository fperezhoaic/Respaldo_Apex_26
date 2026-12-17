-- Start of DDL Script for Table INDICADORES.IND_RECLAMOS_AJS_V2
-- Generated 17-Dec-2026 15:36:02 from INDICADORES@PTRDES

CREATE TABLE indicadores.ind_reclamos_ajs_v2
    (num_reclamo                    NUMBER(9,0) NOT NULL,
    poliza                         VARCHAR2(100 BYTE),
    fecha_notificacion             DATE,
    fecha_declaracion              DATE,
    fecha_incidente                DATE,
    fecha_reapertura               DATE,
    fecha_status                   DATE,
    estatus_reclamo                VARCHAR2(243 BYTE),
    ajustador_act                  VARCHAR2(60 BYTE),
    ajustador_ant                  VARCHAR2(60 BYTE),
    fecha_reasignado               DATE,
    nombre_asegurado               VARCHAR2(100 BYTE),
    fecha_efectividad_poliza       DATE,
    ramo                           VARCHAR2(81 BYTE),
    total_reserva_indem            NUMBER(11,2),
    total_reserva_gastos           NUMBER(11,2),
    total_pagos_indem              NUMBER(11,2),
    total_pagos_gasto              NUMBER(11,2),
    mt_salvamento                  NUMBER(11,2),
    legal                          VARCHAR2(120 BYTE),
    mayor_cuantia                  VARCHAR2(120 BYTE),
    caso_menores                   VARCHAR2(120 BYTE),
    municipio                      VARCHAR2(120 BYTE),
    gobierno                       VARCHAR2(120 BYTE),
    cms                            VARCHAR2(120 BYTE),
    siu                            VARCHAR2(120 BYTE),
    usuario_creo_reclamo           VARCHAR2(71 BYTE),
    fecha_reporte                  DATE,
    aging                          NUMBER(*,0),
    aging_reopen                   NUMBER(*,0),
    email_ajustador                VARCHAR2(100 BYTE),
    cod_ajs                        VARCHAR2(10 BYTE),
    indicador_ajs                  VARCHAR2(10 BYTE),
    sufijo                         NUMBER(*,0),
    reserva_indem_suf              NUMBER(11,2),
    factura                        NUMBER(11,2),
    productor                      VARCHAR2(50 BYTE),
    descripcion_reclamo            VARCHAR2(30 BYTE),
    estatus_sufijo                 VARCHAR2(20 BYTE),
    descripcion_sufijo             VARCHAR2(50 BYTE),
    reserva_indem_orig_suf         NUMBER(11,2),
    suf_pago_indem                 NUMBER(11,2),
    suf_pago_gasto_i               NUMBER(11,2),
    reserva_gastos_suf             NUMBER(11,2),
    reserva_gastos_orig_suf        NUMBER(11,2))
/


-- End of DDL Script for Table INDICADORES.IND_RECLAMOS_AJS_V2

create synonym ind_reclamos_ajs_v2 for indicadores.ind_reclamos_ajs_v2
