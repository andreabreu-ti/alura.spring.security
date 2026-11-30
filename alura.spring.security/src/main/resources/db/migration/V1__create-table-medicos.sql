CREATE TABLE medicos
(
    id BIGINT IDENTITY(1,1) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    crm VARCHAR(6) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,

    CONSTRAINT PK_medicos PRIMARY KEY (id),
    CONSTRAINT UQ_medicos_email UNIQUE (email),
    CONSTRAINT UQ_medicos_crm UNIQUE (crm)
);