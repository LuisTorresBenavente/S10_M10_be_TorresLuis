-- ============================================
-- Script de Inserción - Datos de Prueba
-- S10 | M10 | Formularios Reactivos
-- ============================================

USE EduSmartDB;
GO

-- 1. Insertar datos de prueba
INSERT INTO Enrollments (name, course, date) VALUES
('Juan Pérez García', 'Angular Avanzado', '2026-05-10'),
('María López Rodríguez', 'Spring Boot Fundamentals', '2026-05-11'),
('Carlos Sánchez Martínez', 'React y TypeScript', '2026-05-12'),
('Ana Torres Fernández', 'Node.js Backend', '2026-05-13'),
('Luis Ramírez Castro', 'SQL Server Avanzado', '2026-05-14');
GO

PRINT '✅ Datos de prueba insertados exitosamente'
PRINT ''
PRINT '📊 Total de registros insertados: 5'
PRINT ''
PRINT '📄 Registros actuales:'
SELECT * FROM Enrollments ORDER BY id;
GO

PRINT ''
PRINT '============================================'
PRINT '✅ Base de datos lista para usar'
PRINT '============================================'
PRINT ''
PRINT 'Ahora puede:'
PRINT '1. Iniciar el backend: mvnw spring-boot:run'
PRINT '2. Iniciar el frontend: ng serve'
PRINT '3. Abrir: http://localhost:4200/enrollments'
