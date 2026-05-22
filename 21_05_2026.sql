USE ScuolaDB;
go

SELECT * FROM Corsi;

INSERT INTO 
	Corsi(NomeCorso, DescrizioneCorso, Crediti, Durata)
VALUES
 ('SQL SERVER', 'T-SQL Online', 50, 300),
 ('Python', 'Sviluppo Software', 80, 250),
 ('Csharp', '.Net full stack developer', 70, 150),
 ('Database', 'MongoDb/Psql/Sql/MySQL/MariaDb', 50, 180),
 ('Php', 'Sviluppo App con Laravel e Symfony', 30, 350);