USE brqzuiqbpm6sqlrg0op7

/* Comandos DDL */

CREATE TABLE gerente(
    id_gerente INT AUTO_INCREMENT PRIMARY KEY,
    nome_gerente VARCHAR(20) NOT NULL
);

CREATE TABLE departamento(
    cod_departamento INT AUTO_INCREMENT PRIMARY KEY,
    local_departamento VARCHAR(40) NOT NULL,
    id_gerente INT NOT NULL,
    FOREIGN KEY (id_gerente) REFERENCES gerente(id_gerente)
);

CREATE TABLE telefone(
    id_telefone INT AUTO_INCREMENT PRIMARY KEY,
    numero_telefone VARCHAR(20) NOT NULL,
    cod_area INT NOT NULL,
    tipo_telefone VARCHAR(25) NOT NULL,
    cod_departamento INT NOT NULL,
    FOREIGN KEY (cod_departamento) REFERENCES departamento(cod_departamento)
)

ALTER TABLE gerente
RENAME TO supervisor;

ALTER TABLE supervisor
ADD COLUMN principal_especializacao VARCHAR(40) NOT NULL;

ALTER TABLE supervisor
MODIFY COLUMN principal_especializacao VARCHAR(50) NOT NULL;

ALTER TABLE supervisor
DROP COLUMN principal_especializacao;

/* Comandos DML */

INSERT INTO supervisor (nome_gerente) 
VALUES 
('João Vitor'),   /* id = 1 */
('Eduardo Luiz'),   /* id = 2 */
('Leonardo Rodrigues'),   /* id = 3 */
('Kauã de Oliveira'),   /* id = 4 */
('Reinaldo José');   /* id = 5 */

INSERT INTO departamento (local_departamento, id_gerente)
VALUES
('Paraná', 1),   /* cod_departamento = 1, id_gerente = 1 */
('Santa Catarina', 2),   /* cod_departamento = 2, id_gerente = 2 */
('Rio Grande do Sul', 3),   /* cod_departamento = 3, id_gerente = 3 */
('Minas Gerais', 4),   /* cod_departamento = 4, id_gerente = 4 */
('Amazonas', 5);   /* cod_departamento = 5, id_gerente = 5 */

INSERT INTO telefone (numero_telefone, cod_area, tipo_telefone, cod_departamento)
VALUES
('99869-1668', 1, 'celular', 1),
('98424-9807', 2, 'celular', 2),
('98777-7491', 3, 'celular', 3),
('96666-6666', 4, 'fixo', 4),
('95555-5555', 5, 'celular', 5);

UPDATE departamento
SET id_gerente = 4
WHERE cod_departamento = 3;


DELETE FROM supervisor
WHERE id_gerente = 3;

SELECT * FROM supervisor;
SELECT * FROM departamento;

SELECT * FROM telefone;