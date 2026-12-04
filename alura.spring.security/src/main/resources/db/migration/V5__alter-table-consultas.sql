-- Remover a coluna paciente
ALTER TABLE consultas
DROP COLUMN paciente;
GO

-- Adicionar a coluna paciente_id
ALTER TABLE consultas
ADD paciente_id BIGINT NOT NULL;
GO

-- Criar a chave estrangeira
ALTER TABLE consultas
ADD CONSTRAINT FK_consultas_paciente_id
    FOREIGN KEY (paciente_id)
    REFERENCES pacientes(id);
GO