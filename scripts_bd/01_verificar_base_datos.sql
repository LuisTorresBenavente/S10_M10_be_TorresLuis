-- ============================================
-- Script de Verificación - Base de Datos EduSmart
-- S10 | M10 | Formularios Reactivos
-- ============================================

-- 1. Verificar si existe la base de datos
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'EduSmartDB')
BEGIN
    PRINT '✅ Base de datos EduSmartDB existe'
END
ELSE
BEGIN
    PRINT '❌ Base de datos EduSmartDB NO existe'
    PRINT 'Ejecute el script 02_crear_base_datos.sql'
END
GO

-- 2. Usar la base de datos
USE EduSmartDB;
GO

-- 3. Verificar si existe la tabla Enrollments
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Enrollments')
BEGIN
    PRINT '✅ Tabla Enrollments existe'
    
    -- Mostrar estructura de la tabla
    PRINT ''
    PRINT '📋 Estructura de la tabla Enrollments:'
    EXEC sp_columns 'Enrollments';
    
    -- Contar registros
    DECLARE @count INT;
    SELECT @count = COUNT(*) FROM Enrollments;
    PRINT ''
    PRINT '📊 Total de registros: ' + CAST(@count AS VARCHAR(10));
    
    -- Mostrar todos los registros
    PRINT ''
    PRINT '📄 Registros actuales:'
    SELECT * FROM Enrollments ORDER BY id;
END
ELSE
BEGIN
    PRINT '❌ Tabla Enrollments NO existe'
    PRINT 'Ejecute el script 03_crear_tabla.sql'
END
GO

-- 4. Verificar columnas requeridas
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Enrollments')
BEGIN
    PRINT ''
    PRINT '🔍 Verificando columnas requeridas:'
    
    -- Verificar columna id
    IF EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('Enrollments') AND name = 'id')
        PRINT '✅ Columna id existe'
    ELSE
        PRINT '❌ Columna id NO existe'
    
    -- Verificar columna name
    IF EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('Enrollments') AND name = 'name')
        PRINT '✅ Columna name existe'
    ELSE
        PRINT '❌ Columna name NO existe'
    
    -- Verificar columna course
    IF EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('Enrollments') AND name = 'course')
        PRINT '✅ Columna course existe'
    ELSE
        PRINT '❌ Columna course NO existe'
    
    -- Verificar columna date
    IF EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('Enrollments') AND name = 'date')
        PRINT '✅ Columna date existe'
    ELSE
        PRINT '❌ Columna date NO existe'
END
GO

-- 5. Verificar Primary Key
IF EXISTS (
    SELECT * FROM sys.key_constraints 
    WHERE type = 'PK' 
    AND parent_object_id = OBJECT_ID('Enrollments')
)
BEGIN
    PRINT ''
    PRINT '✅ Primary Key configurada correctamente'
END
ELSE
BEGIN
    PRINT ''
    PRINT '❌ Primary Key NO configurada'
END
GO

-- 6. Verificar Identity en columna id
IF EXISTS (
    SELECT * FROM sys.columns 
    WHERE object_id = OBJECT_ID('Enrollments') 
    AND name = 'id' 
    AND is_identity = 1
)
BEGIN
    PRINT '✅ Identity configurado en columna id'
END
ELSE
BEGIN
    PRINT '❌ Identity NO configurado en columna id'
END
GO

PRINT ''
PRINT '============================================'
PRINT '✅ Verificación completada'
PRINT '============================================'
