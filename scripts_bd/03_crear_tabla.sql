-- ============================================
-- Script de Creación - Tabla Enrollments
-- S10 | M10 | Formularios Reactivos
-- ============================================

USE EduSmartDB;
GO

-- 1. Eliminar tabla si existe (para recrearla)
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Enrollments')
BEGIN
    DROP TABLE Enrollments;
    PRINT '⚠️ Tabla Enrollments existente eliminada'
END
GO

-- 2. Crear tabla Enrollments
CREATE TABLE Enrollments (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    course NVARCHAR(100) NOT NULL,
    date DATE NOT NULL
);
GO

PRINT '✅ Tabla Enrollments creada exitosamente'
PRINT ''
PRINT '📋 Estructura de la tabla:'
PRINT '   - id: INT IDENTITY(1,1) PRIMARY KEY'
PRINT '   - name: NVARCHAR(100) NOT NULL'
PRINT '   - course: NVARCHAR(100) NOT NULL'
PRINT '   - date: DATE NOT NULL'
PRINT ''
PRINT 'Siguiente paso: Ejecute el script 04_insertar_datos.sql (opcional)'
