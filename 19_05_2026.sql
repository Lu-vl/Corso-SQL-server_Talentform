-- creazione del database
CREATE database ScuolaDB;
GO

-- uso del database
USE ScuolaDB;
GO

/*
	tipi di dati Sql Server
	INT => INTERO (1 A 1000000)
	CHAR => 'A' 'B' singolo carattere
	NVARCHAR(MAX, 1000) => TESTO = 64 insieme di caratteri che può avere un max caratteri
	VARCHAR(,700) = 32
	DECIMAL = 1.0
*/

/* 
creazione della TABELLA Studenti
CREATE TABLE "Nome della tabella"(
	COLONNE(ID) TIPO(VALORE)
	..
	..
	..
	)
*/



CREATE TABLE Studenti(
-- COLONNE(ID) TIPO(VALORE)
	StudenteId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Nome NVARCHAR(50) NOT NULL,
	Cognome NVARCHAR(50) NOT NULL,
	Email NVARCHAR(150) UNIQUE NULL, --posso anche non scrivere null, è così di default
	CodiceFiscale CHAR(16) UNIQUE NOT NULL,
	DataNascita DATE NULL,
	Telefono NVARCHAR(20) UNIQUE NULL,
	);

	/*
		SELECT restituisce il record di tutte le colonne della tabella
		SELECT * 
		FROM tabella (Studenti)
	*/

	SELECT 
			* 
		FROM Studenti;


		/*
			inserimento dei dati
			INSERT INTO 
				Tabelle(Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
			VALUES('Anna', 'Maria', 'a.maria@gmail.com', 'AM87TAFG67RETUI', '1985/05/12', '+393287654331')
		*/

INSERT INTO 
		Studenti(Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
			VALUES('Anna', 'Maria', 'a.maria@gmail.com', 'AM87TAFG67RET7I', '1985/05/12', '+393287654331');

INSERT INTO 
		Studenti(Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
			VALUES('Pina', 'Rossi', 'p.rossi@gmail.com', 'PR25TAFG67HJY6D', '1985/10/10', '+393407654331'),
					('Pippo', 'Verdi', 'p.verdi@gmail.com', 'PM8U65FG67RET7Y', '1990/01/05', '+393337654331'),
					('Gerry', 'Scotti', 'g.scotti@gmail.com', 'GSOTAHJ27RETU1O', '1960/11/17', '+393807654444'),
					('Homer', 'Simpson', 'h.simpson@gmail.com', 'HOSPBB5667RET3K', '1985/08/04', '+393107654666');

SELECT * FROM Studenti;

SELECT 
	nome, 
	cognome,
	email
FROM Studenti 
WHERE StudenteId = 01;