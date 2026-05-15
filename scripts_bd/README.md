# 📊 Scripts de Base de Datos - EduSmart

## 📋 Descripción

Scripts SQL para crear y configurar la base de datos del sistema EduSmart para el reto S10 | M10 - Formularios Reactivos.

---

## 🗂️ Archivos Incluidos

### 1. `01_verificar_base_datos.sql`
**Propósito:** Verificar el estado actual de la base de datos y tabla.

**Qué hace:**
- ✅ Verifica si existe la base de datos `EduSmartDB`
- ✅ Verifica si existe la tabla `Enrollments`
- ✅ Muestra la estructura de la tabla
- ✅ Cuenta los registros existentes
- ✅ Verifica las columnas requeridas (id, name, course, date)
- ✅ Verifica la configuración de Primary Key e Identity

**Cuándo usar:** Antes de crear la base de datos o para diagnosticar problemas.

---

### 2. `02_crear_base_datos.sql`
**Propósito:** Crear la base de datos EduSmartDB.

**Qué hace:**
- ✅ Crea la base de datos `EduSmartDB` si no existe
- ✅ Muestra mensaje de confirmación

**Cuándo usar:** Primera vez que configuras el proyecto.

---

### 3. `03_crear_tabla.sql`
**Propósito:** Crear la tabla Enrollments.

**Qué hace:**
- ✅ Elimina la tabla `Enrollments` si existe (para recrearla)
- ✅ Crea la tabla con la estructura correcta:
  - `id`: INT IDENTITY(1,1) PRIMARY KEY
  - `name`: NVARCHAR(100) NOT NULL
  - `course`: NVARCHAR(100) NOT NULL
  - `date`: DATE NOT NULL

**Cuándo usar:** Después de crear la base de datos o para resetear la tabla.

---

### 4. `04_insertar_datos.sql`
**Propósito:** Insertar datos de prueba.

**Qué hace:**
- ✅ Inserta 5 registros de prueba
- ✅ Muestra los registros insertados

**Cuándo usar:** Para probar el sistema con datos de ejemplo (opcional).

---

## 🚀 Orden de Ejecución

### Primera Vez (Instalación Completa)

```sql
-- Paso 1: Verificar estado actual (opcional)
01_verificar_base_datos.sql

-- Paso 2: Crear base de datos
02_crear_base_datos.sql

-- Paso 3: Crear tabla
03_crear_tabla.sql

-- Paso 4: Insertar datos de prueba (opcional)
04_insertar_datos.sql
```

### Resetear Solo la Tabla

```sql
-- Elimina y recrea la tabla (borra todos los datos)
03_crear_tabla.sql

-- Opcional: Insertar datos de prueba
04_insertar_datos.sql
```

### Verificar Estado

```sql
-- Ejecutar en cualquier momento
01_verificar_base_datos.sql
```

---

## 🛠️ Cómo Ejecutar los Scripts

### Opción 1: SQL Server Management Studio (SSMS)

1. Abre SQL Server Management Studio
2. Conéctate al servidor: `localhost` o `(local)`
3. Abre el script: `File` → `Open` → `File...`
4. Selecciona el script SQL
5. Presiona `F5` o haz clic en `Execute`

### Opción 2: Azure Data Studio

1. Abre Azure Data Studio
2. Conéctate al servidor: `localhost`
3. Abre el script: `File` → `Open File`
4. Selecciona el script SQL
5. Presiona `F5` o haz clic en `Run`

### Opción 3: Línea de Comandos (sqlcmd)

```bash
# Ejecutar script
sqlcmd -S localhost -U sa -P NuevaClave123 -i 02_crear_base_datos.sql

# Ejecutar todos los scripts en orden
sqlcmd -S localhost -U sa -P NuevaClave123 -i 02_crear_base_datos.sql
sqlcmd -S localhost -U sa -P NuevaClave123 -i 03_crear_tabla.sql
sqlcmd -S localhost -U sa -P NuevaClave123 -i 04_insertar_datos.sql
```

---

## 📊 Estructura de la Base de Datos

### Base de Datos: `EduSmartDB`

### Tabla: `Enrollments`

| Columna | Tipo | Restricciones | Descripción |
|---------|------|---------------|-------------|
| `id` | INT | PRIMARY KEY, IDENTITY(1,1) | Identificador único (auto-incremental) |
| `name` | NVARCHAR(100) | NOT NULL | Nombre completo del estudiante |
| `course` | NVARCHAR(100) | NOT NULL | Nombre del curso |
| `date` | DATE | NOT NULL | Fecha de inscripción |

### Ejemplo de Registro

```sql
id: 1
name: Juan Pérez García
course: Angular Avanzado
date: 2026-05-10
```

---

## 🔧 Configuración de Conexión

### Backend (application.properties)

```properties
spring.datasource.url=jdbc:sqlserver://localhost:1433;databaseName=EduSmartDB;encrypt=false
spring.datasource.username=sa
spring.datasource.password=NuevaClave123
spring.jpa.hibernate.ddl-auto=none
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.SQLServerDialect
```

### Verificar Conexión

```sql
-- Verificar que SQL Server está corriendo
SELECT @@VERSION;

-- Verificar base de datos actual
SELECT DB_NAME();

-- Listar todas las bases de datos
SELECT name FROM sys.databases;

-- Listar todas las tablas en EduSmartDB
USE EduSmartDB;
SELECT name FROM sys.tables;
```

---

## 🆘 Solución de Problemas

### Problema: "Cannot open database 'EduSmartDB'"

**Solución:**
```sql
-- Ejecutar el script de creación
02_crear_base_datos.sql
```

### Problema: "Invalid object name 'Enrollments'"

**Solución:**
```sql
-- Ejecutar el script de creación de tabla
03_crear_tabla.sql
```

### Problema: "Login failed for user 'sa'"

**Solución:**
1. Verifica que SQL Server esté corriendo
2. Verifica el usuario y contraseña en `application.properties`
3. Habilita la autenticación SQL Server:
   - SSMS → Server Properties → Security
   - Selecciona "SQL Server and Windows Authentication mode"
   - Reinicia SQL Server

### Problema: "Cannot connect to localhost"

**Solución:**
1. Verifica que SQL Server esté corriendo:
   - Windows: Services → SQL Server (MSSQLSERVER)
2. Verifica el puerto (por defecto 1433):
   - SQL Server Configuration Manager
   - SQL Server Network Configuration
   - Protocols for MSSQLSERVER
   - TCP/IP → Properties → IP Addresses

---

## 📝 Consultas Útiles

### Ver todos los registros
```sql
USE EduSmartDB;
SELECT * FROM Enrollments ORDER BY id;
```

### Contar registros
```sql
USE EduSmartDB;
SELECT COUNT(*) AS Total FROM Enrollments;
```

### Buscar por nombre
```sql
USE EduSmartDB;
SELECT * FROM Enrollments WHERE name LIKE '%Juan%';
```

### Buscar por curso
```sql
USE EduSmartDB;
SELECT * FROM Enrollments WHERE course LIKE '%Angular%';
```

### Registros por fecha
```sql
USE EduSmartDB;
SELECT * FROM Enrollments WHERE date >= '2026-05-10' ORDER BY date;
```

### Eliminar todos los registros (mantener tabla)
```sql
USE EduSmartDB;
DELETE FROM Enrollments;
```

### Resetear el contador de Identity
```sql
USE EduSmartDB;
DBCC CHECKIDENT ('Enrollments', RESEED, 0);
```

---

## 📦 Para Repositorio GitHub

### Estructura Recomendada

```
S10_M10_bd_ApellidosNombres/
├── 01_verificar_base_datos.sql
├── 02_crear_base_datos.sql
├── 03_crear_tabla.sql
├── 04_insertar_datos.sql
└── README.md
```

### Instrucciones en README.md

1. Clonar el repositorio
2. Abrir SQL Server Management Studio
3. Ejecutar scripts en orden (02 → 03 → 04)
4. Verificar con script 01

---

## ✅ Checklist de Verificación

Después de ejecutar los scripts, verifica:

- [ ] Base de datos `EduSmartDB` existe
- [ ] Tabla `Enrollments` existe
- [ ] Columna `id` es PRIMARY KEY e IDENTITY
- [ ] Columnas `name`, `course`, `date` existen
- [ ] Datos de prueba insertados (si ejecutaste script 04)
- [ ] Backend puede conectarse a la base de datos
- [ ] Frontend puede listar los registros

---

## 🎯 Resultado Esperado

Después de ejecutar todos los scripts:

```
✅ Base de datos EduSmartDB creada
✅ Tabla Enrollments creada
✅ 5 registros de prueba insertados
✅ Sistema listo para usar
```

---

**Desarrollado para:** S10 | M10 - Formularios Reactivos en Angular  
**Fecha:** Mayo 2026  
**Base de Datos:** SQL Server  
**Proyecto:** EduSmart
