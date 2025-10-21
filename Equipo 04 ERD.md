================================================================================
PROMPT-EDU: DIAGRAMA ENTIDAD-RELACIÓN (ERD)
Sistema de Gestión de Aprendizaje de IA en Contextos de Conectividad Limitada
================================================================================

LEYENDA:
--------
[PK] = Primary Key (Clave Primaria)
[FK] = Foreign Key (Clave Foránea)
[UK] = Unique Key (Clave Única)
[NN] = Not Null (No Nulo)
[IDX] = Indexed (Indexado)

Cardinalidades:
  1:1   = Uno a Uno
  1:N   = Uno a Muchos
  N:M   = Muchos a Muchos

================================================================================
ENTIDADES Y ATRIBUTOS
================================================================================

┌────────────────────────────────────────────────────────────────────────┐
│ INSTITUCIONES                                                          │
├────────────────────────────────────────────────────────────────────────┤
│ [PK] id_institucion              INT                                   │
│      nombre_institucion          VARCHAR(200) [NN]                     │
│ [UK] nit                         VARCHAR(15) [NN]                      │
│      tipo_institucion            VARCHAR(100)                          │
│      departamento                VARCHAR(50) [NN] [IDX]                │
│      ciudad                      VARCHAR(50) [NN] [IDX]                │
│      zona                        VARCHAR(20) [NN] (Rural/Urbana)       │
│      direccion                   VARCHAR(150)                          │
│      telefono                    VARCHAR(20)                           │
│      email_institucional         VARCHAR(100)                          │
│      fecha_registro              DATE [NN]                             │
│      estado                      VARCHAR(20) (Activa/Inactiva)         │
└────────────────────────────────────────────────────────────────────────┘
                              │
                              │ 1
                              │
                              │ tiene
                              │
                              │ N
                              ▼
┌────────────────────────────────────────────────────────────────────────┐
│ ESTUDIANTES                                                            │
├────────────────────────────────────────────────────────────────────────┤
│ [PK] id_estudiante               INT                                   │
│ [FK] id_institucion              INT [NN]                              │
│      documento_identidad         VARCHAR(20) [UK] [NN]                 │
│      tipo_documento              VARCHAR(5) (CC/TI/CE/PAS)             │
│      nombre_completo             VARCHAR(150) [NN]                     │
│      fecha_nacimiento            DATE [NN]                             │
│      edad                        INT                                   │
│      genero                      CHAR(1) (M/F)                         │
│      grado_escolar               VARCHAR(5) [IDX]                      │
│      email                       VARCHAR(100) [UK]                     │
│      telefono                    VARCHAR(20)                           │
│      departamento                VARCHAR(50) [NN]                      │
│      ciudad                      VARCHAR(50) [NN] [IDX]                │
│      zona                        VARCHAR(20) (Rural/Urbana)            │
│      estrato                     INT (1-6)                             │
│      direccion                   VARCHAR(150)                          │
│      tiene_computador            VARCHAR(2) (Sí/No)                    │
│      tiene_internet_casa         VARCHAR(2) (Sí/No)                    │
│      plan_datos                  VARCHAR(20)                           │
│      fecha_registro              DATE [NN]                             │
│      estado                      VARCHAR(20) (Activo/Inactivo)         │
└────────────────────────────────────────────────────────────────────────┘
           │                                     │
           │ 1                                   │ 1
           │                                     │
           │ posee                               │ realiza
           │                                     │
           │ N                                   │ N
           ▼                                     ▼
┌────────────────────────────────┐    ┌─────────────────────────────────┐
│ DISPOSITIVOS                   │    │ SESIONES_USO                    │
├────────────────────────────────┤    ├─────────────────────────────────┤
│ [PK] id_dispositivo       INT  │    │ [PK] id_sesion            INT   │
│ [FK] id_estudiante        INT  │◄───┤ [FK] id_estudiante        INT   │
│      marca            VARCHAR(50)   │ [FK] id_dispositivo       INT   │
│      modelo           VARCHAR(100)  │      fecha_sesion         DATE  │
│      sistema_operativo VARCHAR(20)  │      hora_inicio          TIME  │
│      version_so        VARCHAR(10)  │      duracion_minutos     INT   │
│      ram_gb                INT      │      tipo_conectividad VARCHAR  │
│      almacenamiento_gb     INT      │      velocidad_conexion_kbps INT│
│      anio_fabricacion      INT      │      consumo_datos_mb  DECIMAL  │
│      tipo_pantalla     VARCHAR(20)  │      desafios_intentados  INT   │
│      resolucion        VARCHAR(20)  │      desafios_completados INT   │
│      bateria_mah           INT      │      interacciones_tutor_ia INT │
│      fecha_registro        DATE     │      modo_offline_usado VARCHAR │
│      estado            VARCHAR(20)  │      latencia_promedio_ms INT   │
└────────────────────────────────┘    │      errores_conexion     INT   │
                                      │      satisfaccion_usuario INT   │
                                      └─────────────────────────────────┘

┌────────────────────────────────────────────────────────────────────────┐
│ DESAFIOS                                                               │
├────────────────────────────────────────────────────────────────────────┤
│ [PK] id_desafio                  INT                                   │
│      titulo                      VARCHAR(200) [NN]                     │
│      categoria                   VARCHAR(100) [NN] [IDX]               │
│      nivel                       VARCHAR(20) [NN] [IDX]                │
│      descripcion                 TEXT                                  │
│      objetivo_aprendizaje        TEXT                                  │
│      puntos                      INT [NN]                              │
│      tiempo_estimado_min         INT                                   │
│      requiere_conexion           VARCHAR(2) (Sí/No)                    │
│      orden_sugerido              INT                                   │
│      fecha_creacion              DATE [NN]                             │
│      estado                      VARCHAR(20) (Activo/Inactivo)         │
└────────────────────────────────────────────────────────────────────────┘
                              │
                              │ 1
                              │
                              │ tiene
                              │
                              │ N
                              ▼
┌────────────────────────────────────────────────────────────────────────┐
│ PROGRESO_ESTUDIANTE                                                    │
├────────────────────────────────────────────────────────────────────────┤
│ [PK] id_progreso                 INT                                   │
│ [FK] id_estudiante               INT [NN] [IDX]                        │
│ [FK] id_desafio                  INT [NN] [IDX]                        │
│      fecha_inicio                DATE [NN]                             │
│      fecha_ultima_actividad      DATE [NN]                             │
│      fecha_finalizacion          DATE                                  │
│      estado                      VARCHAR(20) [NN] [IDX]                │
│                                  (Pendiente/En progreso/               │
│                                   Completado/Abandonado)               │
│      intentos                    INT DEFAULT 0                         │
│      puntos_obtenidos            INT DEFAULT 0                         │
│      porcentaje_completado       INT DEFAULT 0                         │
│      tiempo_total_minutos        INT DEFAULT 0                         │
│      mejor_prompt_generado       VARCHAR(2) (Sí/No)                    │
│      requirio_pistas             VARCHAR(2) (Sí/No)                    │
│      numero_pistas_usadas        INT DEFAULT 0                         │
└────────────────────────────────────────────────────────────────────────┘
                              │
                              │ 1
                              │
                              │ recibe
                              │
                              │ N
                              ▼
┌────────────────────────────────────────────────────────────────────────┐
│ RETROALIMENTACION_TUTOR                                                │
├────────────────────────────────────────────────────────────────────────┤
│ [PK] id_retroalimentacion        INT                                   │
│ [FK] id_progreso                 INT [NN] [IDX]                        │
│ [FK] id_estudiante               INT [NN] [IDX]                        │
│ [FK] id_desafio                  INT [NN]                              │
│      fecha_retroalimentacion     DATE [NN]                             │
│      tipo_retroalimentacion      VARCHAR(50) [NN] [IDX]                │
│      mensaje                     TEXT [NN]                             │
│      puntaje_prompt              INT (1-10)                            │
│      aspectos_positivos          INT DEFAULT 0                         │
│      aspectos_mejorar            INT DEFAULT 0                         │
│      sugirio_pista               VARCHAR(2) (Sí/No)                    │
│      estudiante_acepto_pista     VARCHAR(5) (Sí/No/N/A)                │
│      prompt_mejorado_despues     VARCHAR(2) (Sí/No)                    │
│      tiempo_respuesta_ms         INT                                   │
│      util_para_estudiante        VARCHAR(20)                           │
│                                  (Sí/No/Parcialmente)                  │
└────────────────────────────────────────────────────────────────────────┘

================================================================================
RELACIONES DETALLADAS
================================================================================

1. INSTITUCIONES ──(1:N)── ESTUDIANTES
   └─ Una institución tiene muchos estudiantes
   └─ Un estudiante pertenece a una institución
   └─ FK: estudiantes.id_institucion → instituciones.id_institucion
   └─ ON DELETE: RESTRICT (no se puede eliminar institución con estudiantes)

2. ESTUDIANTES ──(1:N)── DISPOSITIVOS
   └─ Un estudiante puede tener múltiples dispositivos
   └─ Un dispositivo pertenece a un estudiante
   └─ FK: dispositivos.id_estudiante → estudiantes.id_estudiante
   └─ ON DELETE: CASCADE (eliminar dispositivos si se elimina estudiante)

3. ESTUDIANTES ──(1:N)── SESIONES_USO
   └─ Un estudiante tiene múltiples sesiones de uso
   └─ Una sesión pertenece a un estudiante
   └─ FK: sesiones_uso.id_estudiante → estudiantes.id_estudiante
   └─ ON DELETE: CASCADE

4. DISPOSITIVOS ──(1:N)── SESIONES_USO
   └─ Un dispositivo puede usarse en múltiples sesiones
   └─ Una sesión se realiza en un dispositivo (puede ser NULL)
   └─ FK: sesiones_uso.id_dispositivo → dispositivos.id_dispositivo
   └─ ON DELETE: SET NULL (mantener sesión si se elimina dispositivo)

5. ESTUDIANTES ──(N:M)── DESAFIOS (a través de PROGRESO_ESTUDIANTE)
   └─ Un estudiante puede intentar múltiples desafíos
   └─ Un desafío puede ser intentado por múltiples estudiantes
   └─ Tabla puente: PROGRESO_ESTUDIANTE

6. PROGRESO_ESTUDIANTE
   ├─ FK: progreso_estudiante.id_estudiante → estudiantes.id_estudiante
   │  └─ ON DELETE: CASCADE
   └─ FK: progreso_estudiante.id_desafio → desafios.id_desafio
      └─ ON DELETE: RESTRICT (no eliminar desafíos con progreso registrado)

7. PROGRESO_ESTUDIANTE ──(1:N)── RETROALIMENTACION_TUTOR
   └─ Un registro de progreso puede tener múltiples retroalimentaciones
   └─ Una retroalimentación pertenece a un progreso específico
   └─ FK: retroalimentacion_tutor.id_progreso → progreso_estudiante.id_progreso
   └─ ON DELETE: CASCADE

8. ESTUDIANTES ──(1:N)── RETROALIMENTACION_TUTOR
   └─ Un estudiante recibe múltiples retroalimentaciones
   └─ FK: retroalimentacion_tutor.id_estudiante → estudiantes.id_estudiante
   └─ ON DELETE: CASCADE

9. DESAFIOS ──(1:N)── RETROALIMENTACION_TUTOR
   └─ Un desafío genera múltiples retroalimentaciones
   └─ FK: retroalimentacion_tutor.id_desafio → desafios.id_desafio
   └─ ON DELETE: RESTRICT

================================================================================
ÍNDICES RECOMENDADOS (Además de PKs y FKs)
================================================================================

INSTITUCIONES:
  - IDX_instituciones_departamento (departamento)
  - IDX_instituciones_ciudad (ciudad)
  - IDX_instituciones_zona (zona)

ESTUDIANTES:
  - IDX_estudiantes_ciudad (ciudad)
  - IDX_estudiantes_grado (grado_escolar)
  - IDX_estudiantes_zona (zona)
  - IDX_estudiantes_institucion (id_institucion)

DESAFIOS:
  - IDX_desafios_categoria (categoria)
  - IDX_desafios_nivel (nivel)
  - IDX_desafios_categoria_nivel (categoria, nivel)

PROGRESO_ESTUDIANTE:
  - IDX_progreso_estudiante (id_estudiante)
  - IDX_progreso_desafio (id_desafio)
  - IDX_progreso_estado (estado)
  - IDX_progreso_estudiante_desafio (id_estudiante, id_desafio)

SESIONES_USO:
  - IDX_sesiones_estudiante (id_estudiante)
  - IDX_sesiones_fecha (fecha_sesion)
  - IDX_sesiones_conectividad (tipo_conectividad)

RETROALIMENTACION_TUTOR:
  - IDX_retroalimentacion_progreso (id_progreso)
  - IDX_retroalimentacion_estudiante (id_estudiante)
  - IDX_retroalimentacion_tipo (tipo_retroalimentacion)
  - IDX_retroalimentacion_fecha (fecha_retroalimentacion)

DISPOSITIVOS:
  - IDX_dispositivos_estudiante (id_estudiante)
  - IDX_dispositivos_marca (marca)

================================================================================
RESTRICCIONES Y REGLAS DE NEGOCIO
================================================================================

1. ESTUDIANTES:
   - edad debe estar entre 10 y 25 años
   - estrato debe estar entre 1 y 6
   - documento_identidad debe ser único
   - email debe ser único si no es NULL

2. DESAFIOS:
   - puntos debe ser mayor que 0
   - tiempo_estimado_min debe ser mayor que 0
   - nivel debe ser: 'Principiante', 'Intermedio' o 'Avanzado'

3. PROGRESO_ESTUDIANTE:
   - porcentaje_completado debe estar entre 0 y 100
   - puntos_obtenidos no puede exceder desafios.puntos
   - fecha_finalizacion debe ser >= fecha_inicio
   - Un estudiante no puede tener múltiples progresos activos del mismo desafío

4. SESIONES_USO:
   - duracion_minutos debe ser mayor que 0
   - consumo_datos_mb debe ser >= 0
   - satisfaccion_usuario debe estar entre 1 y 5

5. RETROALIMENTACION_TUTOR:
   - puntaje_prompt debe estar entre 1 y 10
   - tiempo_respuesta_ms debe ser mayor que 0
   - fecha_retroalimentacion debe estar entre fecha_inicio y fecha_ultima_actividad
     del progreso correspondiente

6. DISPOSITIVOS:
   - ram_gb debe ser mayor que 0
   - almacenamiento_gb debe ser mayor que 0
   - anio_fabricacion debe estar entre 2015 y año actual

================================================================================
CONSULTAS TÍPICAS SOPORTADAS
================================================================================

1. Estudiantes por zona geográfica y estrato
2. Progreso de aprendizaje por estudiante
3. Desafíos más difíciles (mayor abandono)
4. Consumo de datos por tipo de conectividad
5. Efectividad de retroalimentación del tutor
6. Análisis de dispositivos más utilizados
7. Patrones de uso por horario y día
8. Instituciones con mayor/menor participación
9. Estudiantes con mejor rendimiento
10. Análisis de brecha digital (rural vs urbana)

================================================================================
FIN DEL DIAGRAMA ENTIDAD-RELACIÓN
================================================================================