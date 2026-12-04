CREATE TABLE pacientes
(
    id BIGINT IDENTITY(1,1) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL,

    CONSTRAINT PK_pacientes
        PRIMARY KEY (id),

    CONSTRAINT UQ_pacientes_email
        UNIQUE (email),

    CONSTRAINT UQ_pacientes_telefone
        UNIQUE (telefone),

    CONSTRAINT UQ_pacientes_cpf
        UNIQUE (cpf)
);