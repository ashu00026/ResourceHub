-- Created automatically on first startup (see DatabaseInitializer).
-- Only runs when the `members` table does not exist yet.

CREATE TABLE IF NOT EXISTS members (
    user_id VARCHAR(50)  NOT NULL,
    pw      VARCHAR(100) NOT NULL,
    active  INT          NOT NULL DEFAULT 1,
    PRIMARY KEY (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS roles (
    id      INT          NOT NULL AUTO_INCREMENT,
    user_id VARCHAR(50)  NOT NULL,
    role    VARCHAR(50)  NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_roles_user_role (user_id, role),
    CONSTRAINT fk_roles_member FOREIGN KEY (user_id) REFERENCES members (user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS resource (
    id      INT          NOT NULL AUTO_INCREMENT,
    subject VARCHAR(255),
    docs    VARCHAR(1000),
    github  VARCHAR(1000),
    drive   VARCHAR(1000),
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
