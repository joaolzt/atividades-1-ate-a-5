CREATE TABLE Pacientes(
	IdPaciente INT PRIMARY KEY,
	Nome NVARCHAR(100) NOT NULL,
	DataNascimento DATE
);

CREATE TABLE Consultas(
	IdConsulta INT PRIMARY KEY,
	IdPaciente INT,
	FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente),
	DataConsulta DATE,
	Medico NVARCHAR(100)
);

INSERT INTO Pacientes(IdPaciente, Nome, DataNascimento)
VALUES 
(1, 'Joao', '2008-01-15'),
(2, 'Emily', '2007-06-22'),
(3, 'Eduardo', '2008-03-30'),
(4, 'Isabelle', '2007-12-10'),
(5, 'Fernando', '2008-09-05');

INSERT INTO Consultas(IdConsulta, IdPaciente, DataConsulta, Medico)
VALUES (101, 1, '2025-08-01', 'Dr. Lazarotto'),(102, 2, '2025-08-01', 'Dr. Lazarotto'),(103, 3, '2025-08-02', 'Dr. Lazarotto'),(104, 1, '2025-08-03', 'Dr. Lazarotto');

SELECT P.IdPaciente, P.Nome, C.Medico
FROM Pacientes P
JOIN Consultas C ON P.IdPaciente = C.IdPaciente
WHERE C.Medico = 'Dr. Lazarotto';

SELECT DataConsulta, COUNT(*) AS TotalConsultas
FROM Consultas
GROUP BY DataConsulta;

SELECT P.IdPaciente, P.Nome
FROM Pacientes P
LEFT JOIN Consultas C ON P.IdPaciente = C.IdPaciente
WHERE C.IdConsulta IS NULL;

SELECT TOP 1 IdPaciente, Nome, DataNascimento
FROM Pacientes
ORDER BY DataNascimento ASC;
