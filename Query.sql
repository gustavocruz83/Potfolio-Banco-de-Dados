create database Loja;

Use Loja;

CREATE TABLE Estado (
    IdEstado INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    UF CHAR(2) NOT NULL 
);
select * from Estado;


CREATE TABLE Municipio(
    idMunicipio INT NOT NULL AUTO_INCREMENT,
    Nome VARCHAR(80) NOT NULL,
    codIBGE INT NOT NULL,
    Estado_IdEstado INT NOT NULL,
    PRIMARY KEY(idMunicipio),
    CONSTRAINT fk_Municipio_Estado
        FOREIGN KEY (Estado_IdEstado)
        REFERENCES Estado (IdEstado)
        ON DELETE NO ACTION
       
);	 	
select * from Municipio;

CREATE TABLE Cliente (
    idCliente INT NOT NULL AUTO_INCREMENT,
    Nome VARCHAR(50) NOT NULL, 
    CPF CHAR(11) NOT NULL, 
    Celular CHAR(11), -- VÍRGULA AQUI
    EndLogradouro VARCHAR(100) NOT NULL, 
    EndNumero VARCHAR(10) NOT NULL, 
    EndMunicipio INT NOT NULL,
    EndCEP CHAR(8), 
    Municipio_id INT NOT NULL, 
    
    PRIMARY KEY (idCliente),
    CONSTRAINT fk_Cliente_Municipio
        FOREIGN KEY (Municipio_ID)
        REFERENCES Municipio (idMunicipio)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
Select * from Cliente;

CREATE TABLE ContasReceber (
    IDContasReceber INT NOT NULL AUTO_INCREMENT, 
    FaturaVenda INT, 
    DataConta DATE NOT NULL,
    DataVencimento DATE NOT NULL,
    Valor DECIMAL(18,2) NOT NULL,
    Situacao ENUM('1', '2', '3'),
    Cliente_ID INT NOT NULL,
    PRIMARY KEY (IDContasReceber),
    CONSTRAINT fk_Contas_Receber_clientes
        FOREIGN KEY (Cliente_ID)
        REFERENCES Cliente (idCliente)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);

select * from ContasReceber;
