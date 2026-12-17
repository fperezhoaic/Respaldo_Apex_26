begin
-- Ejecuta proceso para llenar la tabla con los records
RECLAMOS_ABIERTOS_AJUSTADOR_V2;

-- Esperar 10 segundos
DBMS_SESSION.SLEEP(10);

-- Exportar a csv y enviar email
IND_RECLAMOS_RPT_XLSX_V2;

end;
