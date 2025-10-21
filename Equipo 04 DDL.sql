-- ============================================================================
-- PROMPT-EDU: Script DDL (Data Definition Language)
-- Sistema de Gestión de Aprendizaje de IA en Contextos de Conectividad Limitada
-- ============================================================================
-- Descripción: Este script crea el esquema completo de la base de datos
--              para el sistema PROMPT-EDU, incluyendo todas las tablas,
--              claves primarias, claves foráneas, índices y restricciones.
--
-- Base de datos: Compatible con PostgreSQL, MySQL, SQL Server
-- Codificación: UTF-8
-- Fecha: Octubre 2025
-- ============================================================================

-- Eliminar tablas existentes (en orden inverso por dependencias)
DROP TABLE IF EXISTS retroalimentacion_tutor;
DROP TABLE IF EXISTS sesiones_uso;
DROP TABLE IF EXISTS progreso_estudiante;
DROP TABLE IF EXISTS dispositivos;
DROP TABLE IF EXISTS desafios;
DROP TABLE IF EXISTS estudiantes;
DROP TABLE IF EXISTS instituciones;

-- ============================================================================
-- TABLA: INSTITUCIONES
-- ============================================================================
-- Descripción: Almacena información de las instituciones educativas
--              colombianas que participan en el programa PROMPT-EDU
-- ============================================================================

CREATE TABLE instituciones (
    id_institucion          INT PRIMARY KEY,
    nombre_institucion      VARCHAR(200) NOT NULL,
    nit                     VARCHAR(15) NOT NULL UNIQUE,
    tipo_institucion        VARCHAR(100),
    departamento            VARCHAR(50) NOT NULL,
    ciudad                  VARCHAR(50) NOT NULL,
    zona                    VARCHAR(20) NOT NULL CHECK (zona IN ('Rural', 'Urbana')),
    direccion               VARCHAR(150),
    telefono                VARCHAR(20),
    email_institucional     VARCHAR(100),
    fecha_registro          DATE NOT NULL,
    estado                  VARCHAR(20) CHECK (estado IN ('Activa', 'Inactiva')),
    
    CONSTRAINT chk_instituciones_fecha CHECK (fecha_registro <= CURRENT_DATE)
);

COMMENT ON TABLE instituciones IS 'Instituciones educativas colombianas participantes en PROMPT-EDU';
COMMENT ON COLUMN instituciones.id_institucion IS 'Identificador único de la institución';
COMMENT ON COLUMN instituciones.nit IS 'Número de Identificación Tributaria (NIT) colombiano';
COMMENT ON COLUMN instituciones.zona IS 'Indica si la institución está en zona Rural o Urbana';
COMMENT ON COLUMN instituciones.departamento IS 'Departamento colombiano donde se ubica la institución';

-- Índices para instituciones
CREATE INDEX idx_instituciones_departamento ON instituciones(departamento);
CREATE INDEX idx_instituciones_ciudad ON instituciones(ciudad);
CREATE INDEX idx_instituciones_zona ON instituciones(zona);

-- ============================================================================
-- TABLA: ESTUDIANTES
-- ============================================================================
-- Descripción: Almacena información de los estudiantes colombianos que
--              utilizan la plataforma PROMPT-EDU para aprender sobre IA
-- ============================================================================

CREATE TABLE estudiantes (
    id_estudiante           INT PRIMARY KEY,
    id_institucion          INT NOT NULL,
    documento_identidad     VARCHAR(20) NOT NULL UNIQUE,
    tipo_documento          VARCHAR(5) CHECK (tipo_documento IN ('CC', 'TI', 'CE', 'PAS')),
    nombre_completo         VARCHAR(150) NOT NULL,
    fecha_nacimiento        DATE NOT NULL,
    edad                    INT,
    genero                  CHAR(1) CHECK (genero IN ('M', 'F')),
    grado_escolar           VARCHAR(5),
    email                   VARCHAR(100) UNIQUE,
    telefono                VARCHAR(20),
    departamento            VARCHAR(50) NOT NULL,
    ciudad                  VARCHAR(50) NOT NULL,
    zona                    VARCHAR(20) CHECK (zona IN ('Rural', 'Urbana')),
    estrato                 INT CHECK (estrato BETWEEN 1 AND 6),
    direccion               VARCHAR(150),
    tiene_computador        VARCHAR(2) CHECK (tiene_computador IN ('Sí', 'No')),
    tiene_internet_casa     VARCHAR(2) CHECK (tiene_internet_casa IN ('Sí', 'No')),
    plan_datos              VARCHAR(20),
    fecha_registro          DATE NOT NULL,
    estado                  VARCHAR(20) CHECK (estado IN ('Activo', 'Inactivo')),
    
    CONSTRAINT fk_estudiantes_institucion FOREIGN KEY (id_institucion) 
        REFERENCES instituciones(id_institucion) ON DELETE RESTRICT,
    CONSTRAINT chk_estudiantes_edad CHECK (edad BETWEEN 10 AND 25),
    CONSTRAINT chk_estudiantes_fecha_nacimiento CHECK (fecha_nacimiento < CURRENT_DATE)
);

COMMENT ON TABLE estudiantes IS 'Estudiantes colombianos usuarios de PROMPT-EDU';
COMMENT ON COLUMN estudiantes.documento_identidad IS 'Cédula de ciudadanía o documento de identidad colombiano';
COMMENT ON COLUMN estudiantes.tipo_documento IS 'CC=Cédula Ciudadanía, TI=Tarjeta Identidad, CE=Cédula Extranjería, PAS=Pasaporte';
COMMENT ON COLUMN estudiantes.estrato IS 'Estrato socioeconómico colombiano (1-6)';
COMMENT ON COLUMN estudiantes.zona IS 'Zona de residencia: Rural o Urbana';
COMMENT ON COLUMN estudiantes.tiene_computador IS 'Indica si el estudiante tiene acceso a computador';
COMMENT ON COLUMN estudiantes.tiene_internet_casa IS 'Indica si el estudiante tiene internet en casa';
COMMENT ON COLUMN estudiantes.plan_datos IS 'Tipo de plan de datos móviles: Prepago, Pospago, Sin plan';

-- Índices para estudiantes
CREATE INDEX idx_estudiantes_institucion ON estudiantes(id_institucion);
CREATE INDEX idx_estudiantes_ciudad ON estudiantes(ciudad);
CREATE INDEX idx_estudiantes_grado ON estudiantes(grado_escolar);
CREATE INDEX idx_estudiantes_zona ON estudiantes(zona);
CREATE INDEX idx_estudiantes_estrato ON estudiantes(estrato);

-- ============================================================================
-- TABLA: DESAFIOS
-- ============================================================================
-- Descripción: Catálogo de desafíos de aprendizaje sobre formulación de
--              prompts y conceptos de IA, organizados por nivel y categoría
-- ============================================================================

CREATE TABLE desafios (
    id_desafio              INT PRIMARY KEY,
    titulo                  VARCHAR(200) NOT NULL,
    categoria               VARCHAR(100) NOT NULL,
    nivel                   VARCHAR(20) NOT NULL CHECK (nivel IN ('Principiante', 'Intermedio', 'Avanzado')),
    descripcion             TEXT,
    objetivo_aprendizaje    TEXT,
    puntos                  INT NOT NULL CHECK (puntos > 0),
    tiempo_estimado_min     INT CHECK (tiempo_estimado_min > 0),
    requiere_conexion       VARCHAR(2) CHECK (requiere_conexion IN ('Sí', 'No')),
    orden_sugerido          INT,
    fecha_creacion          DATE NOT NULL,
    estado                  VARCHAR(20) CHECK (estado IN ('Activo', 'Inactivo'))
);

COMMENT ON TABLE desafios IS 'Catálogo de desafíos de aprendizaje de IA y prompts';
COMMENT ON COLUMN desafios.categoria IS 'Categoría del desafío (ej: Fundamentos de Prompts, Estructura de Instrucciones)';
COMMENT ON COLUMN desafios.nivel IS 'Nivel de dificultad: Principiante, Intermedio o Avanzado';
COMMENT ON COLUMN desafios.puntos IS 'Puntos que se pueden obtener al completar el desafío';
COMMENT ON COLUMN desafios.requiere_conexion IS 'Indica si el desafío requiere conexión a internet';
COMMENT ON COLUMN desafios.orden_sugerido IS 'Orden pedagógico sugerido para completar los desafíos';

-- Índices para desafios
CREATE INDEX idx_desafios_categoria ON desafios(categoria);
CREATE INDEX idx_desafios_nivel ON desafios(nivel);
CREATE INDEX idx_desafios_categoria_nivel ON desafios(categoria, nivel);
CREATE INDEX idx_desafios_orden ON desafios(orden_sugerido);

-- ============================================================================
-- TABLA: DISPOSITIVOS
-- ============================================================================
-- Descripción: Información de los dispositivos móviles utilizados por los
--              estudiantes para acceder a PROMPT-EDU (principalmente Android)
-- ============================================================================

CREATE TABLE dispositivos (
    id_dispositivo          INT PRIMARY KEY,
    id_estudiante           INT NOT NULL,
    marca                   VARCHAR(50),
    modelo                  VARCHAR(100),
    sistema_operativo       VARCHAR(20),
    version_so              VARCHAR(10),
    ram_gb                  INT CHECK (ram_gb > 0),
    almacenamiento_gb       INT CHECK (almacenamiento_gb > 0),
    anio_fabricacion        INT CHECK (anio_fabricacion BETWEEN 2015 AND 2025),
    tipo_pantalla           VARCHAR(20),
    resolucion              VARCHAR(20),
    bateria_mah             INT,
    fecha_registro          DATE NOT NULL,
    estado                  VARCHAR(20) CHECK (estado IN ('Activo', 'Inactivo')),
    
    CONSTRAINT fk_dispositivos_estudiante FOREIGN KEY (id_estudiante) 
        REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE
);

COMMENT ON TABLE dispositivos IS 'Dispositivos móviles utilizados por los estudiantes';
COMMENT ON COLUMN dispositivos.ram_gb IS 'Memoria RAM en gigabytes';
COMMENT ON COLUMN dispositivos.almacenamiento_gb IS 'Capacidad de almacenamiento interno en GB';
COMMENT ON COLUMN dispositivos.bateria_mah IS 'Capacidad de batería en miliamperios-hora';

-- Índices para dispositivos
CREATE INDEX idx_dispositivos_estudiante ON dispositivos(id_estudiante);
CREATE INDEX idx_dispositivos_marca ON dispositivos(marca);

-- ============================================================================
-- TABLA: PROGRESO_ESTUDIANTE
-- ============================================================================
-- Descripción: Registro del progreso de cada estudiante en los desafíos de
--              aprendizaje, incluyendo intentos, puntos y estado de avance
-- ============================================================================

CREATE TABLE progreso_estudiante (
    id_progreso             INT PRIMARY KEY,
    id_estudiante           INT NOT NULL,
    id_desafio              INT NOT NULL,
    fecha_inicio            DATE NOT NULL,
    fecha_ultima_actividad  DATE NOT NULL,
    fecha_finalizacion      DATE,
    estado                  VARCHAR(20) NOT NULL CHECK (estado IN ('Pendiente', 'En progreso', 'Completado', 'Abandonado')),
    intentos                INT DEFAULT 0 CHECK (intentos >= 0),
    puntos_obtenidos        INT DEFAULT 0 CHECK (puntos_obtenidos >= 0),
    porcentaje_completado   INT DEFAULT 0 CHECK (porcentaje_completado BETWEEN 0 AND 100),
    tiempo_total_minutos    INT DEFAULT 0 CHECK (tiempo_total_minutos >= 0),
    mejor_prompt_generado   VARCHAR(2) CHECK (mejor_prompt_generado IN ('Sí', 'No')),
    requirio_pistas         VARCHAR(2) CHECK (requirio_pistas IN ('Sí', 'No')),
    numero_pistas_usadas    INT DEFAULT 0 CHECK (numero_pistas_usadas >= 0),
    
    CONSTRAINT fk_progreso_estudiante FOREIGN KEY (id_estudiante) 
        REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE,
    CONSTRAINT fk_progreso_desafio FOREIGN KEY (id_desafio) 
        REFERENCES desafios(id_desafio) ON DELETE RESTRICT,
    CONSTRAINT chk_progreso_fechas CHECK (fecha_ultima_actividad >= fecha_inicio),
    CONSTRAINT chk_progreso_finalizacion CHECK (fecha_finalizacion IS NULL OR fecha_finalizacion >= fecha_inicio)
);

COMMENT ON TABLE progreso_estudiante IS 'Progreso de cada estudiante en los desafíos de aprendizaje';
COMMENT ON COLUMN progreso_estudiante.estado IS 'Estado actual del desafío: Pendiente, En progreso, Completado, Abandonado';
COMMENT ON COLUMN progreso_estudiante.intentos IS 'Número de intentos realizados por el estudiante';
COMMENT ON COLUMN progreso_estudiante.puntos_obtenidos IS 'Puntos obtenidos hasta el momento';
COMMENT ON COLUMN progreso_estudiante.porcentaje_completado IS 'Porcentaje de avance en el desafío (0-100)';
COMMENT ON COLUMN progreso_estudiante.mejor_prompt_generado IS 'Indica si el estudiante generó un prompt efectivo';
COMMENT ON COLUMN progreso_estudiante.requirio_pistas IS 'Indica si el estudiante necesitó pistas del tutor';

-- Índices para progreso_estudiante
CREATE INDEX idx_progreso_estudiante ON progreso_estudiante(id_estudiante);
CREATE INDEX idx_progreso_desafio ON progreso_estudiante(id_desafio);
CREATE INDEX idx_progreso_estado ON progreso_estudiante(estado);
CREATE INDEX idx_progreso_estudiante_desafio ON progreso_estudiante(id_estudiante, id_desafio);
CREATE INDEX idx_progreso_fecha ON progreso_estudiante(fecha_inicio);

-- ============================================================================
-- TABLA: SESIONES_USO
-- ============================================================================
-- Descripción: Registro de cada sesión de uso de la aplicación PROMPT-EDU,
--              con métricas de conectividad, consumo de datos y actividad
-- ============================================================================

CREATE TABLE sesiones_uso (
    id_sesion               INT PRIMARY KEY,
    id_estudiante           INT NOT NULL,
    id_dispositivo          INT,
    fecha_sesion            DATE NOT NULL,
    hora_inicio             TIME NOT NULL,
    duracion_minutos        INT CHECK (duracion_minutos > 0),
    tipo_conectividad       VARCHAR(20) CHECK (tipo_conectividad IN ('2G', '3G', '4G', 'WiFi', 'Sin conexión')),
    velocidad_conexion_kbps INT CHECK (velocidad_conexion_kbps >= 0),
    consumo_datos_mb        DECIMAL(10,2) CHECK (consumo_datos_mb >= 0),
    desafios_intentados     INT DEFAULT 0 CHECK (desafios_intentados >= 0),
    desafios_completados    INT DEFAULT 0 CHECK (desafios_completados >= 0),
    interacciones_tutor_ia  INT DEFAULT 0 CHECK (interacciones_tutor_ia >= 0),
    modo_offline_usado      VARCHAR(2) CHECK (modo_offline_usado IN ('Sí', 'No')),
    latencia_promedio_ms    INT CHECK (latencia_promedio_ms >= 0),
    errores_conexion        INT DEFAULT 0 CHECK (errores_conexion >= 0),
    satisfaccion_usuario    INT CHECK (satisfaccion_usuario BETWEEN 1 AND 5),
    
    CONSTRAINT fk_sesiones_estudiante FOREIGN KEY (id_estudiante) 
        REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE,
    CONSTRAINT fk_sesiones_dispositivo FOREIGN KEY (id_dispositivo) 
        REFERENCES dispositivos(id_dispositivo) ON DELETE SET NULL,
    CONSTRAINT chk_sesiones_desafios CHECK (desafios_completados <= desafios_intentados)
);

COMMENT ON TABLE sesiones_uso IS 'Registro de sesiones de uso de PROMPT-EDU con métricas de conectividad';
COMMENT ON COLUMN sesiones_uso.tipo_conectividad IS 'Tipo de conexión: 2G, 3G, 4G, WiFi, Sin conexión';
COMMENT ON COLUMN sesiones_uso.velocidad_conexion_kbps IS 'Velocidad de conexión en kilobits por segundo';
COMMENT ON COLUMN sesiones_uso.consumo_datos_mb IS 'Consumo de datos móviles en megabytes durante la sesión';
COMMENT ON COLUMN sesiones_uso.modo_offline_usado IS 'Indica si se utilizó el modo offline de la aplicación';
COMMENT ON COLUMN sesiones_uso.latencia_promedio_ms IS 'Latencia promedio de red en milisegundos';
COMMENT ON COLUMN sesiones_uso.errores_conexion IS 'Número de errores de conexión durante la sesión';
COMMENT ON COLUMN sesiones_uso.satisfaccion_usuario IS 'Nivel de satisfacción del usuario (1-5)';

-- Índices para sesiones_uso
CREATE INDEX idx_sesiones_estudiante ON sesiones_uso(id_estudiante);
CREATE INDEX idx_sesiones_fecha ON sesiones_uso(fecha_sesion);
CREATE INDEX idx_sesiones_conectividad ON sesiones_uso(tipo_conectividad);
CREATE INDEX idx_sesiones_dispositivo ON sesiones_uso(id_dispositivo);

-- ============================================================================
-- TABLA: RETROALIMENTACION_TUTOR
-- ============================================================================
-- Descripción: Retroalimentación generada por el agente tutor de IA para
--              guiar a los estudiantes en la mejora de sus prompts
-- ============================================================================

CREATE TABLE retroalimentacion_tutor (
    id_retroalimentacion    INT PRIMARY KEY,
    id_progreso             INT NOT NULL,
    id_estudiante           INT NOT NULL,
    id_desafio              INT NOT NULL,
    fecha_retroalimentacion DATE NOT NULL,
    tipo_retroalimentacion  VARCHAR(50) NOT NULL,
    mensaje                 TEXT NOT NULL,
    puntaje_prompt          INT CHECK (puntaje_prompt BETWEEN 1 AND 10),
    aspectos_positivos      INT DEFAULT 0 CHECK (aspectos_positivos >= 0),
    aspectos_mejorar        INT DEFAULT 0 CHECK (aspectos_mejorar >= 0),
    sugirio_pista           VARCHAR(2) CHECK (sugirio_pista IN ('Sí', 'No')),
    estudiante_acepto_pista VARCHAR(5) CHECK (estudiante_acepto_pista IN ('Sí', 'No', 'N/A')),
    prompt_mejorado_despues VARCHAR(2) CHECK (prompt_mejorado_despues IN ('Sí', 'No')),
    tiempo_respuesta_ms     INT CHECK (tiempo_respuesta_ms > 0),
    util_para_estudiante    VARCHAR(20) CHECK (util_para_estudiante IN ('Sí', 'No', 'Parcialmente')),
    
    CONSTRAINT fk_retroalimentacion_progreso FOREIGN KEY (id_progreso) 
        REFERENCES progreso_estudiante(id_progreso) ON DELETE CASCADE,
    CONSTRAINT fk_retroalimentacion_estudiante FOREIGN KEY (id_estudiante) 
        REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE,
    CONSTRAINT fk_retroalimentacion_desafio FOREIGN KEY (id_desafio) 
        REFERENCES desafios(id_desafio) ON DELETE RESTRICT
);

COMMENT ON TABLE retroalimentacion_tutor IS 'Retroalimentación del tutor IA para mejorar prompts';
COMMENT ON COLUMN retroalimentacion_tutor.tipo_retroalimentacion IS 'Tipo: Sugerencia de mejora, Refuerzo positivo, Corrección de estructura, etc.';
COMMENT ON COLUMN retroalimentacion_tutor.mensaje IS 'Mensaje de retroalimentación personalizado para el estudiante';
COMMENT ON COLUMN retroalimentacion_tutor.puntaje_prompt IS 'Calificación del prompt del estudiante (1-10)';
COMMENT ON COLUMN retroalimentacion_tutor.aspectos_positivos IS 'Número de aspectos positivos identificados';
COMMENT ON COLUMN retroalimentacion_tutor.aspectos_mejorar IS 'Número de aspectos a mejorar identificados';
COMMENT ON COLUMN retroalimentacion_tutor.sugirio_pista IS 'Indica si el tutor ofreció una pista';
COMMENT ON COLUMN retroalimentacion_tutor.estudiante_acepto_pista IS 'Indica si el estudiante aceptó la pista';
COMMENT ON COLUMN retroalimentacion_tutor.prompt_mejorado_despues IS 'Indica si el prompt mejoró después de la retroalimentación';
COMMENT ON COLUMN retroalimentacion_tutor.tiempo_respuesta_ms IS 'Tiempo de respuesta del tutor en milisegundos';
COMMENT ON COLUMN retroalimentacion_tutor.util_para_estudiante IS 'Utilidad percibida de la retroalimentación';

-- Índices para retroalimentacion_tutor
CREATE INDEX idx_retroalimentacion_progreso ON retroalimentacion_tutor(id_progreso);
CREATE INDEX idx_retroalimentacion_estudiante ON retroalimentacion_tutor(id_estudiante);
CREATE INDEX idx_retroalimentacion_tipo ON retroalimentacion_tutor(tipo_retroalimentacion);
CREATE INDEX idx_retroalimentacion_fecha ON retroalimentacion_tutor(fecha_retroalimentacion);
CREATE INDEX idx_retroalimentacion_desafio ON retroalimentacion_tutor(id_desafio);

-- ============================================================================
-- VISTAS ÚTILES PARA ANÁLISIS
-- ============================================================================

-- Vista: Resumen de progreso por estudiante
CREATE VIEW vista_resumen_estudiante AS
SELECT 
    e.id_estudiante,
    e.nombre_completo,
    e.ciudad,
    e.zona,
    e.estrato,
    i.nombre_institucion,
    COUNT(DISTINCT p.id_desafio) AS total_desafios_intentados,
    COUNT(DISTINCT CASE WHEN p.estado = 'Completado' THEN p.id_desafio END) AS desafios_completados,
    SUM(p.puntos_obtenidos) AS puntos_totales,
    AVG(p.porcentaje_completado) AS promedio_completado,
    COUNT(DISTINCT s.id_sesion) AS total_sesiones,
    SUM(s.consumo_datos_mb) AS consumo_total_datos_mb
FROM estudiantes e
LEFT JOIN instituciones i ON e.id_institucion = i.id_institucion
LEFT JOIN progreso_estudiante p ON e.id_estudiante = p.id_estudiante
LEFT JOIN sesiones_uso s ON e.id_estudiante = s.id_estudiante
GROUP BY e.id_estudiante, e.nombre_completo, e.ciudad, e.zona, e.estrato, i.nombre_institucion;

COMMENT ON VIEW vista_resumen_estudiante IS 'Resumen del progreso y actividad de cada estudiante';

-- Vista: Desafíos más difíciles
CREATE VIEW vista_desafios_dificiles AS
SELECT 
    d.id_desafio,
    d.titulo,
    d.categoria,
    d.nivel,
    COUNT(p.id_progreso) AS total_intentos,
    COUNT(CASE WHEN p.estado = 'Completado' THEN 1 END) AS completados,
    COUNT(CASE WHEN p.estado = 'Abandonado' THEN 1 END) AS abandonados,
    ROUND(100.0 * COUNT(CASE WHEN p.estado = 'Completado' THEN 1 END) / 
          NULLIF(COUNT(p.id_progreso), 0), 2) AS porcentaje_exito,
    AVG(p.intentos) AS promedio_intentos,
    AVG(p.tiempo_total_minutos) AS promedio_tiempo_minutos
FROM desafios d
LEFT JOIN progreso_estudiante p ON d.id_desafio = p.id_desafio
GROUP BY d.id_desafio, d.titulo, d.categoria, d.nivel
ORDER BY porcentaje_exito ASC, promedio_intentos DESC;

COMMENT ON VIEW vista_desafios_dificiles IS 'Análisis de dificultad de desafíos basado en tasas de abandono y completitud';

-- Vista: Análisis de conectividad por zona
CREATE VIEW vista_conectividad_zona AS
SELECT 
    e.zona,
    e.departamento,
    s.tipo_conectividad,
    COUNT(s.id_sesion) AS total_sesiones,
    AVG(s.velocidad_conexion_kbps) AS velocidad_promedio_kbps,
    AVG(s.consumo_datos_mb) AS consumo_promedio_mb,
    AVG(s.latencia_promedio_ms) AS latencia_promedio_ms,
    AVG(s.errores_conexion) AS errores_promedio,
    AVG(s.satisfaccion_usuario) AS satisfaccion_promedio
FROM sesiones_uso s
JOIN estudiantes e ON s.id_estudiante = e.id_estudiante
GROUP BY e.zona, e.departamento, s.tipo_conectividad;

COMMENT ON VIEW vista_conectividad_zona IS 'Análisis de calidad de conectividad por zona geográfica';

-- ============================================================================
-- CONSULTAS DE EJEMPLO
-- ============================================================================

-- Ejemplo 1: Estudiantes con mejor desempeño
-- SELECT * FROM vista_resumen_estudiante ORDER BY puntos_totales DESC LIMIT 10;

-- Ejemplo 2: Desafíos con mayor tasa de abandono
-- SELECT * FROM vista_desafios_dificiles WHERE abandonados > 5 ORDER BY abandonados DESC;

-- Ejemplo 3: Brecha digital: comparación rural vs urbana
-- SELECT zona, COUNT(*) AS estudiantes, 
--        AVG(CAST(tiene_internet_casa AS INT)) AS porcentaje_internet,
--        AVG(CAST(tiene_computador AS INT)) AS porcentaje_computador
-- FROM estudiantes GROUP BY zona;

-- Ejemplo 4: Efectividad de retroalimentación
-- SELECT tipo_retroalimentacion, 
--        COUNT(*) AS total,
--        AVG(CASE WHEN prompt_mejorado_despues = 'Sí' THEN 1.0 ELSE 0.0 END) AS tasa_mejora
-- FROM retroalimentacion_tutor GROUP BY tipo_retroalimentacion;

-- ============================================================================
-- FIN DEL SCRIPT DDL
-- ============================================================================