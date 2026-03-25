-- Tabela de Auditoria para rastrear tentativas
CREATE TABLE Log_Reservas (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    Usuario VARCHAR(100),
    Mensagem VARCHAR(255),
    DataHora DATETIME DEFAULT GETDATE()
);

-- Tabela de Salas (Adicionando status)
CREATE TABLE Salas (
    SalaID INT PRIMARY KEY,
    NomeSala VARCHAR(50),
    Capacidade INT,
    Ativa BIT DEFAULT 1
);

-- Tabela de Reservas (Com IDs automáticos)
CREATE TABLE Reservas (
    ReservaID INT IDENTITY(1,1) PRIMARY KEY,
    SalaID INT,
    DataInicio DATETIME,
    DataFim DATETIME, -- Adicionado para controle de intervalo
    Usuario VARCHAR(100),
    FOREIGN KEY (SalaID) REFERENCES Salas(SalaID)
);
