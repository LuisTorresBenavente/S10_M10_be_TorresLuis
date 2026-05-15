-- ============================================
-- Script de Creación - Base de Datos EduSmart
-- S10 | M10 | Formularios Reactivos
-- ============================================

-- 1. Crear la base de datos si no existe
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'EduSmartDB')
BEGIN
    CREATE DATABASE EduSmartDB;
    PRINT '✅ Base de datos EduSmartDB creada exitosamente'
END
ELSE
BEGIN
    PRINT '⚠️ Base de datos EduSmartDB ya existe'
END
GO

-- 2. Usar la base de datos
USE EduSmartDB;
GO

PRINT '✅ Base de datos EduSmartDB lista para usar'
PRINT ''
PRINT 'Siguiente paso: Ejecute el script 03_crear_tabla.sql'
