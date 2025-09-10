
use db_survey_app;


-- Orden de drops para recreación limpia
DROP TABLE IF EXISTS `response_item`;
DROP TABLE IF EXISTS `response_status_history`;
DROP TABLE IF EXISTS `response`;
DROP TABLE IF EXISTS `response_status`;

DROP TABLE IF EXISTS `survey_question_option`;
DROP TABLE IF EXISTS `survey_question`;
DROP TABLE IF EXISTS `survey_section`;
DROP TABLE IF EXISTS `survey_version_status_history`;
DROP TABLE IF EXISTS `survey_version_status`;
DROP TABLE IF EXISTS `survey_version`;
DROP TABLE IF EXISTS `survey_status_history`;
DROP TABLE IF EXISTS `survey_status`;
DROP TABLE IF EXISTS `survey`;

DROP TABLE IF EXISTS `question_option`;
DROP TABLE IF EXISTS `question`;
DROP TABLE IF EXISTS `question_type`;
DROP TABLE IF EXISTS `question_bank`;

DROP TABLE IF EXISTS `survey_type`;



-- ===========================
-- CATÁLOGOS
-- ===========================

CREATE TABLE IF NOT EXISTS `survey_type` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(64) NOT NULL UNIQUE,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1=activo, 0=inactivo',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Tipos de encuesta (PRODUCT_SERVICE, CLIMATE, CX, etc.)';

CREATE TABLE IF NOT EXISTS `survey_status` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(64) NOT NULL UNIQUE,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Estados de encuesta (DRAFT, PUBLISHED, ARCHIVED, CLOSED)';

CREATE TABLE IF NOT EXISTS `survey_version_status` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(64) NOT NULL UNIQUE,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Estados de versión (EDITING, ACTIVE, RETIRED)';

CREATE TABLE IF NOT EXISTS `response_status` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(64) NOT NULL UNIQUE,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Estados de respuesta (IN_PROGRESS, SUBMITTED, TERMINATED, DISQUALIFIED)';

CREATE TABLE IF NOT EXISTS `question_type` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(64) NOT NULL UNIQUE,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Tipos de pregunta (SINGLE_CHOICE, MULTI_CHOICE, TEXT_LONG, etc.)';

-- ===========================
-- BANCO DE PREGUNTAS
-- ===========================

CREATE TABLE IF NOT EXISTS `question_bank` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1=activo, 0=inactivo',
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Bancos de preguntas reutilizables';

CREATE TABLE IF NOT EXISTS `question` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `question_bank_id` BIGINT NOT NULL,
    `code` VARCHAR(64),
    `value_text` TEXT NOT NULL,
    `help_text` TEXT,
    `question_type_id` INT NOT NULL,
    `is_required` TINYINT(1) NOT NULL DEFAULT 0,
    `randomize_options` TINYINT(1) NOT NULL DEFAULT 0,
    `validation_rules` JSON,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1=activo, 0=inactivo',
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_question_bank` (`question_bank_id`),
    KEY `idx_question_type` (`question_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Pregunta base del banco';

CREATE TABLE IF NOT EXISTS `question_option` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `question_id` BIGINT NOT NULL,
    `value` LONGTEXT NOT NULL,
    `label` VARCHAR(255) NOT NULL,
    `order_index` INT NOT NULL DEFAULT 0,
    `is_other` TINYINT(1) NOT NULL DEFAULT 0,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1=activo, 0=inactivo',
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_qopt_question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Opciones maestras de la pregunta del banco';

-- ===========================
-- ENCUESTA / VERSIONADO
-- ===========================

CREATE TABLE IF NOT EXISTS `survey` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_type_id` INT NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `status_id` INT NOT NULL,
    `anonymized` TINYINT(1) NOT NULL DEFAULT 0,
    `start_at` DATETIME,
    `end_at` DATETIME,
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_survey_type` (`survey_type_id`),
    KEY `idx_survey_status` (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Encuestas';

CREATE TABLE IF NOT EXISTS `survey_status_history` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_id` BIGINT NOT NULL,
    `survey_status_id` INT NOT NULL,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `created_by` BIGINT,
    PRIMARY KEY (`id`),
    KEY `idx_sstat_hist_survey` (`survey_id`),
    KEY `idx_sstat_hist_status` (`survey_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Histórico de estados de encuesta';

CREATE TABLE IF NOT EXISTS `survey_version` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_id` BIGINT NOT NULL,
    `version_number` INT NOT NULL,
    `status_id` INT NOT NULL,
    `change_log` LONGTEXT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `created_by` BIGINT,
    `updated_at` DATETIME,
    `updated_by` BIGINT,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_survey_version_unique` (`survey_id`,`version_number`),
    KEY `idx_sver_survey` (`survey_id`),
    KEY `idx_sver_status` (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Versiones congeladas de estructura de encuesta';

CREATE TABLE IF NOT EXISTS `survey_version_status_history` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_version_id` BIGINT NOT NULL,
    `survey_version_status_id` INT NOT NULL,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `created_by` BIGINT,
    PRIMARY KEY (`id`),
    KEY `idx_svstat_hist_version` (`survey_version_id`),
    KEY `idx_svstat_hist_status` (`survey_version_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Histórico de estados por versión de encuesta';

CREATE TABLE IF NOT EXISTS `survey_section` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_version_id` BIGINT NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `description` TEXT,
    `order_index` INT NOT NULL DEFAULT 0,
    `randomize_questions` TINYINT(1) NOT NULL DEFAULT 0,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1=activo, 0=inactivo',
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_ssection_sver` (`survey_version_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Secciones dentro de una versión de encuesta';

CREATE TABLE IF NOT EXISTS `survey_question` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_version_id` BIGINT NOT NULL,
    `section_id` BIGINT NULL,
    `source_type` VARCHAR(16) NOT NULL COMMENT 'Origen: FROM_BANK | INLINE',
    `question_id` BIGINT NOT NULL,
    `inline_payload_json` JSON,
    `order_index` INT NOT NULL DEFAULT 0,
    `require_override` TINYINT(1) DEFAULT 0,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1=activo, 0=inactivo',
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_squest_sver` (`survey_version_id`),
    KEY `idx_squest_section` (`section_id`),
    KEY `idx_squest_question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Preguntas incluidas en la versión (snapshot o referencia)';

CREATE TABLE IF NOT EXISTS `survey_question_option` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_question_id` BIGINT NOT NULL,
    `value` LONGTEXT NOT NULL,
    `label` VARCHAR(255) NOT NULL,
    `order_index` INT NOT NULL DEFAULT 0,
    `is_other` TINYINT(1) NOT NULL DEFAULT 0,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1=activo, 0=inactivo',
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_sqopt_squest` (`survey_question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Opciones snapshot por pregunta en encuesta';

-- ===========================
-- RESPUESTAS
-- ===========================

CREATE TABLE IF NOT EXISTS `response` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `survey_version_id` BIGINT NOT NULL,
    `survey_id` BIGINT NOT NULL,
    `started_at` DATETIME NOT NULL,
    `submitted_at` DATETIME,
    `status_id` INT NOT NULL,
    `channel_snapshot` VARCHAR(64),
    `geo_ip` VARCHAR(255),
    `user_agent` VARCHAR(512),
    `time_spent_seconds` BIGINT NOT NULL DEFAULT 0,
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_resp_sver` (`survey_version_id`),
    KEY `idx_resp_survey` (`survey_id`),
    KEY `idx_resp_status` (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Respuestas (cabecera)';

CREATE TABLE IF NOT EXISTS `response_status_history` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `response_id` BIGINT NOT NULL,
    `response_status_id` INT NOT NULL,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `created_by` BIGINT,
    PRIMARY KEY (`id`),
    KEY `idx_rstat_hist_resp` (`response_id`),
    KEY `idx_rstat_hist_status` (`response_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Histórico de estados de respuesta';

CREATE TABLE IF NOT EXISTS `response_item` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `response_id` BIGINT NOT NULL,
    `survey_question_id` BIGINT NOT NULL,
    `question_type_id` INT NOT NULL,
    `value_text` LONGTEXT,
    `value_numeric` DECIMAL(18, 6),
    `value_date` DATE,
    `selected_options_json` JSON,
    `other_text` LONGTEXT,
    `time_spent_ms` BIGINT,
    `created_by` BIGINT,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_by` BIGINT,
    `updated_at` DATETIME,
    PRIMARY KEY (`id`),
    KEY `idx_ritem_response` (`response_id`),
    KEY `idx_ritem_squest` (`survey_question_id`),
    KEY `idx_ritem_qtype` (`question_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Valores respondidos por pregunta (detalle)';




/* ===========================
   FOREIGN KEYS
   =========================== */

-- Banco
ALTER TABLE `question`
  ADD CONSTRAINT `fk_question_question_bank_id`
  FOREIGN KEY (`question_bank_id`) REFERENCES `question_bank`(`id`);

ALTER TABLE `question`
  ADD CONSTRAINT `fk_question_question_type_id`
  FOREIGN KEY (`question_type_id`) REFERENCES `question_type`(`id`);

ALTER TABLE `question_option`
  ADD CONSTRAINT `fk_question_option_question_id`
  FOREIGN KEY (`question_id`) REFERENCES `question`(`id`);

-- Encuesta / versiones / estados
ALTER TABLE `survey`
  ADD CONSTRAINT `fk_survey_type_id`
  FOREIGN KEY (`survey_type_id`) REFERENCES `survey_type`(`id`);

ALTER TABLE `survey`
  ADD CONSTRAINT `fk_survey_status_id`
  FOREIGN KEY (`status_id`) REFERENCES `survey_status`(`id`);

ALTER TABLE `survey_status_history`
  ADD CONSTRAINT `fk_survey_status_history_survey_id`
  FOREIGN KEY (`survey_id`) REFERENCES `survey`(`id`);

ALTER TABLE `survey_status_history`
  ADD CONSTRAINT `fk_survey_status_history_survey_status_id`
  FOREIGN KEY (`survey_status_id`) REFERENCES `survey_status`(`id`);

ALTER TABLE `survey_version`
  ADD CONSTRAINT `fk_survey_version_survey_id`
  FOREIGN KEY (`survey_id`) REFERENCES `survey`(`id`);

ALTER TABLE `survey_version`
  ADD CONSTRAINT `fk_survey_version_status_id`
  FOREIGN KEY (`status_id`) REFERENCES `survey_version_status`(`id`);

ALTER TABLE `survey_version_status_history`
  ADD CONSTRAINT `fk_survey_version_status_history_survey_version_id`
  FOREIGN KEY (`survey_version_id`) REFERENCES `survey_version`(`id`);

ALTER TABLE `survey_version_status_history`
  ADD CONSTRAINT `fk_survey_version_status_history_status_id`
  FOREIGN KEY (`survey_version_status_id`) REFERENCES `survey_version_status`(`id`);

ALTER TABLE `survey_section`
  ADD CONSTRAINT `fk_survey_section_survey_version_id`
  FOREIGN KEY (`survey_version_id`) REFERENCES `survey_version`(`id`);

ALTER TABLE `survey_question`
  ADD CONSTRAINT `fk_survey_question_survey_version_id`
  FOREIGN KEY (`survey_version_id`) REFERENCES `survey_version`(`id`);

ALTER TABLE `survey_question`
  ADD CONSTRAINT `fk_survey_question_section_id`
  FOREIGN KEY (`section_id`) REFERENCES `survey_section`(`id`);

ALTER TABLE `survey_question`
  ADD CONSTRAINT `fk_survey_question_question_id`
  FOREIGN KEY (`question_id`) REFERENCES `question`(`id`);

ALTER TABLE `survey_question_option`
  ADD CONSTRAINT `fk_survey_question_option_survey_question_id`
  FOREIGN KEY (`survey_question_id`) REFERENCES `survey_question`(`id`);

-- Respuestas
ALTER TABLE `response`
  ADD CONSTRAINT `fk_response_survey_version_id`
  FOREIGN KEY (`survey_version_id`) REFERENCES `survey_version`(`id`);

ALTER TABLE `response`
  ADD CONSTRAINT `fk_response_survey_id`
  FOREIGN KEY (`survey_id`) REFERENCES `survey`(`id`);

ALTER TABLE `response`
  ADD CONSTRAINT `fk_response_status_id`
  FOREIGN KEY (`status_id`) REFERENCES `response_status`(`id`);

ALTER TABLE `response_status_history`
  ADD CONSTRAINT `fk_response_status_history_response_id`
  FOREIGN KEY (`response_id`) REFERENCES `response`(`id`);

ALTER TABLE `response_status_history`
  ADD CONSTRAINT `fk_response_status_history_response_status_id`
  FOREIGN KEY (`response_status_id`) REFERENCES `response_status`(`id`);

ALTER TABLE `response_item`
  ADD CONSTRAINT `fk_ritem_response`
  FOREIGN KEY (`response_id`) REFERENCES `response`(`id`);

ALTER TABLE `response_item`
  ADD CONSTRAINT `fk_ritem_squest`
  FOREIGN KEY (`survey_question_id`) REFERENCES `survey_question`(`id`);

ALTER TABLE `response_item`
  ADD CONSTRAINT `fk_ritem_qtype`
  FOREIGN KEY (`question_type_id`) REFERENCES `question_type`(`id`);



-- ============================
-- Seeds de catálogos básicos
-- ============================

-- Tipos de encuesta
INSERT INTO survey_type (code, name, description)
VALUES
  ('PRODUCT_SERVICE', 'Producto o Servicio', 'Encuestas sobre la calidad de productos o servicios'),
  ('CLIMATE', 'Clima Laboral', 'Encuestas internas de ambiente y satisfacción de empleados'),
  ('CX', 'Experiencia del Cliente', 'Encuestas post-servicio o post-compra para medir experiencia del cliente');

-- Estados de encuesta
INSERT INTO survey_status (code, name, description)
VALUES
  ('DRAFT', 'Borrador', 'Encuesta en edición, aún no publicada'),
  ('PUBLISHED', 'Publicada', 'Encuesta publicada y activa'),
  ('ARCHIVED', 'Archivada', 'Encuesta guardada, no visible al público'),
  ('CLOSED', 'Cerrada', 'Encuesta finalizada, ya no recibe respuestas');

-- Estados de versión de encuesta
INSERT INTO survey_version_status (code, name, description)
VALUES
  ('EDITING', 'En edición', 'La versión está siendo editada'),
  ('ACTIVE', 'Activa', 'Versión actual utilizada para recolección de respuestas'),
  ('RETIRED', 'Retirada', 'Versión antigua, ya no activa pero se mantiene para histórico');

-- Estados de respuesta
INSERT INTO response_status (code, name, description)
VALUES
  ('IN_PROGRESS', 'En progreso', 'El encuestado empezó pero no terminó'),
  ('SUBMITTED', 'Enviada', 'El encuestado completó y envió la encuesta'),
  ('TERMINATED', 'Terminada por lógica', 'La respuesta terminó por regla de finalización'),
  ('DISQUALIFIED', 'Descalificada', 'La respuesta no califica por criterios de filtro/cuota');

-- Tipos de pregunta
INSERT INTO question_type (code, name, description)
VALUES
  ('SINGLE_CHOICE', 'Selección única', 'Pregunta con opciones de respuesta donde solo se permite elegir una'),
  ('MULTI_CHOICE', 'Selección múltiple', 'Pregunta con opciones de respuesta donde se pueden elegir varias'),
  ('TEXT_SHORT', 'Texto corto', 'Campo abierto para respuestas cortas como una palabra o frase breve'),
  ('TEXT_LONG', 'Texto largo', 'Campo abierto para respuestas largas como comentarios o explicaciones'),
  ('NUMERIC', 'Numérica', 'Pregunta que requiere un valor numérico como respuesta'),
  ('DATE', 'Fecha', 'Pregunta que requiere seleccionar una fecha'),
  ('BOOLEAN', 'Sí/No', 'Pregunta binaria que solo permite elegir entre dos valores'),
  ('RATING', 'Escala de calificación', 'Pregunta que usa una escala simple, como 1 a 5 estrellas');