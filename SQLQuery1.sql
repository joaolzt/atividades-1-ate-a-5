CREATE TABLE Condutores (
IdCondutor INT IDENTITY(1,1) PRIMARY KEY,
NomeCompleto NVARCHAR(100) NOT NULL,
NumeroCNH NVARCHAR(20) NOT NULL
);

CREATE TABLE Percursos (
IdPercurso INT IDENTITY(1,1) PRIMARY KEY,
CondutorRef INT NOT NULL,
CidadeOrigem NVARCHAR(100) NOT NULL,
CidadeDestino NVARCHAR(100) NOT NULL,
DataPartida DATE NOT NULL,
KmTotal DECIMAL(10,2) NOT NULL,
FOREIGN KEY (CondutorRef) REFERENCES Condutores(IdCondutor)
);

INSERT INTO Condutores (NomeCompleto, NumeroCNH) VALUES
('João','12345678900'),
('Emily','98765432100'),
('Isadora','45678912300'),
('Isabelle','74185296300'),
('Fernando','85296374100');

INSERT INTO Percursos (CondutorRef, CidadeOrigem, CidadeDestino, DataPartida, KmTotal) VALUES
(1,'Porto Alegre','Caxias do Sul','2025-08-01',125),
(1,'Caxias do Sul','Gramado','2025-08-05',70),
(2,'Pelotas','Rio Grande','2025-08-02',55),
(2,'Santa Maria','Bagé','2025-08-06',220),
(3,'Uruguaiana','Santana do Livramento','2025-08-03',280),
(4,'Novo Hamburgo','Canoas','2025-08-04',45);

SELECT P.IdPercurso, C.NomeCompleto, P.CidadeOrigem, P.CidadeDestino, P.DataPartida, P.KmTotal
FROM Percursos P
JOIN Condutores C ON P.CondutorRef = C.IdCondutor
WHERE C.IdCondutor = 1;

SELECT C.NomeCompleto, SUM(P.KmTotal) AS DistanciaTotal
FROM Condutores C
JOIN Percursos P ON C.IdCondutor = P.CondutorRef
GROUP BY C.NomeCompleto;

SELECT P.IdPercurso, C.NomeCompleto, P.CidadeOrigem, P.CidadeDestino, P.KmTotal
FROM Percursos P
JOIN Condutores C ON P.CondutorRef = C.IdCondutor
WHERE P.KmTotal > 100;

SELECT C.NomeCompleto
FROM Condutores C
LEFT JOIN Percursos P ON C.IdCondutor = P.CondutorRef
WHERE P.IdPercurso IS NULL;