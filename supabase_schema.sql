-- Roles del sistema
CREATE TYPE user_role AS ENUM (
  'student',
  'parent',
  'teacher',
  'academic_coordinator',
  'discipline_coordinator',
  'principal',
  'secretary'
);

-- Estados de asistencia
CREATE TYPE attendance_status AS ENUM (
  'presente',
  'ausente',
  'tardanza',
  'excusado'
);

-- Estados de permiso
CREATE TYPE permission_status AS ENUM (
  'pendiente',
  'aprobado',
  'rechazado'
);

-- Tabla central
CREATE TABLE usuarios (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  cedula           VARCHAR(20) UNIQUE NOT NULL,
  nombre_completo  VARCHAR(150) NOT NULL,
  email            VARCHAR(150) UNIQUE NOT NULL,
  rol              user_role NOT NULL,
  codigo_institucional VARCHAR(30) UNIQUE NOT NULL,
  foto_url         TEXT,
  telefono         VARCHAR(20),
  direccion        VARCHAR(250),
  activo           BOOLEAN DEFAULT TRUE,
  anio_lectivo     VARCHAR(9) DEFAULT '2025-2026',
  created_at       TIMESTAMPTZ DEFAULT NOW(),
  updated_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Grupos
CREATE TABLE grupos (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre           VARCHAR(20) NOT NULL,
  grado            VARCHAR(10) NOT NULL,
  director_id      UUID REFERENCES usuarios(id),
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Estudiantes
CREATE TABLE estudiantes (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id       UUID UNIQUE NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  grupo_id         UUID REFERENCES grupos(id),
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Acudientes
CREATE TABLE acudientes (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id       UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  estudiante_id    UUID NOT NULL REFERENCES estudiantes(id) ON DELETE CASCADE,
  created_at       TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(usuario_id, estudiante_id)
);

-- Docentes
CREATE TABLE docentes (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id          UUID UNIQUE NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  es_director_grupo   BOOLEAN DEFAULT FALSE,
  grupo_director_id   UUID REFERENCES grupos(id),
  created_at          TIMESTAMPTZ DEFAULT NOW()
);

-- Materias
CREATE TABLE materias (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre           VARCHAR(100) NOT NULL,
  grupo_id         UUID NOT NULL REFERENCES grupos(id),
  docente_id       UUID NOT NULL REFERENCES docentes(id),
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Horarios
CREATE TABLE horarios (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  materia_id       UUID NOT NULL REFERENCES materias(id) ON DELETE CASCADE,
  dia              VARCHAR(10) NOT NULL CHECK (dia IN ('lunes','martes','miercoles','jueves','viernes')),
  hora_inicio      TIME NOT NULL,
  hora_fin         TIME NOT NULL,
  salon            VARCHAR(50),
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Asistencias
CREATE TABLE asistencias (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estudiante_id    UUID NOT NULL REFERENCES estudiantes(id),
  materia_id       UUID NOT NULL REFERENCES materias(id),
  docente_id       UUID NOT NULL REFERENCES docentes(id),
  fecha            DATE NOT NULL,
  estado           attendance_status NOT NULL,
  observacion      TEXT,
  created_at       TIMESTAMPTZ DEFAULT NOW(),
  updated_at       TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(estudiante_id, materia_id, fecha)
);

-- Actividades
CREATE TABLE actividades (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  materia_id       UUID NOT NULL REFERENCES materias(id) ON DELETE CASCADE,
  nombre           VARCHAR(100) NOT NULL,
  periodo          SMALLINT NOT NULL CHECK (periodo BETWEEN 1 AND 4),
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Notas
CREATE TABLE notas (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estudiante_id    UUID NOT NULL REFERENCES estudiantes(id),
  actividad_id     UUID NOT NULL REFERENCES actividades(id) ON DELETE CASCADE,
  docente_id       UUID NOT NULL REFERENCES docentes(id),
  valor            NUMERIC(3,1) NOT NULL CHECK (valor BETWEEN 1.0 AND 5.0),
  created_at       TIMESTAMPTZ DEFAULT NOW(),
  updated_at       TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(estudiante_id, actividad_id)
);

-- Comunicados
CREATE TABLE comunicados (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  autor_id         UUID NOT NULL REFERENCES usuarios(id),
  titulo           VARCHAR(200) NOT NULL,
  contenido        TEXT NOT NULL,
  dirigido_a       user_role[],
  fecha_publicacion TIMESTAMPTZ DEFAULT NOW(),
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Permisos
CREATE TABLE permisos (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estudiante_id       UUID NOT NULL REFERENCES estudiantes(id),
  solicitante_id      UUID NOT NULL REFERENCES usuarios(id),
  fecha_ausencia      DATE NOT NULL,
  motivo              VARCHAR(500) NOT NULL,
  observaciones       TEXT,
  evidencia_url       TEXT,
  cedula_solicitante  VARCHAR(20) NOT NULL,
  nombre_solicitante  VARCHAR(150) NOT NULL,
  telefono_solicitante VARCHAR(20) NOT NULL,
  estado              permission_status DEFAULT 'pendiente',
  revisado_por        UUID REFERENCES usuarios(id),
  fecha_revision      TIMESTAMPTZ,
  observacion_revision TEXT,
  notificado_padre    BOOLEAN DEFAULT FALSE,
  notificado_director BOOLEAN DEFAULT FALSE,
  created_at          TIMESTAMPTZ DEFAULT NOW(),
  updated_at          TIMESTAMPTZ DEFAULT NOW()
);

-- Convivencias
CREATE TABLE convivencias (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estudiante_id    UUID NOT NULL REFERENCES estudiantes(id),
  registrado_por   UUID NOT NULL REFERENCES usuarios(id),
  tipo             VARCHAR(50) NOT NULL,
  descripcion      TEXT NOT NULL,
  fecha            DATE NOT NULL,
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Compromisos
CREATE TABLE compromisos (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estudiante_id    UUID NOT NULL REFERENCES estudiantes(id),
  registrado_por   UUID NOT NULL REFERENCES usuarios(id),
  titulo           VARCHAR(200) NOT NULL,
  descripcion      TEXT NOT NULL,
  fecha_inicio     DATE NOT NULL,
  estado           VARCHAR(20) DEFAULT 'activo' CHECK (estado IN ('activo','cumplido','incumplido')),
  created_at       TIMESTAMPTZ DEFAULT NOW(),
  updated_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Seguimientos
CREATE TABLE seguimientos (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estudiante_id    UUID NOT NULL REFERENCES estudiantes(id),
  docente_id       UUID NOT NULL REFERENCES docentes(id),
  tipo             VARCHAR(50) NOT NULL,
  descripcion      TEXT NOT NULL,
  fecha            DATE NOT NULL,
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Citaciones
CREATE TABLE citaciones (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estudiante_id    UUID NOT NULL REFERENCES estudiantes(id),
  padre_id         UUID NOT NULL REFERENCES usuarios(id),
  creado_por       UUID NOT NULL REFERENCES usuarios(id),
  motivo           VARCHAR(500) NOT NULL,
  fecha_citacion   DATE NOT NULL,
  hora_citacion    TIME NOT NULL,
  asistio          BOOLEAN,
  observaciones    TEXT,
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Generar código
CREATE OR REPLACE FUNCTION generar_codigo_institucional(rol user_role)
RETURNS VARCHAR AS $$
DECLARE
  prefijo VARCHAR(5);
  anio    VARCHAR(4);
  secuencia INT;
  codigo  VARCHAR(30);
BEGIN
  anio := TO_CHAR(NOW(), 'YYYY');

  CASE rol
    WHEN 'student'                THEN prefijo := 'EST';
    WHEN 'parent'                 THEN prefijo := 'ACU';
    WHEN 'teacher'                THEN prefijo := 'DOC';
    WHEN 'academic_coordinator'   THEN prefijo := 'CAC';
    WHEN 'discipline_coordinator' THEN prefijo := 'CDC';
    WHEN 'principal'              THEN prefijo := 'REC';
    WHEN 'secretary'              THEN prefijo := 'SEC';
    ELSE prefijo := 'USR';
  END CASE;

  SELECT COUNT(*) + 1 INTO secuencia
  FROM usuarios
  WHERE rol = generar_codigo_institucional.rol;

  codigo := prefijo || '-' || anio || '-' || LPAD(secuencia::TEXT, 3, '0');
  RETURN codigo;
END;
$$ LANGUAGE plpgsql;
