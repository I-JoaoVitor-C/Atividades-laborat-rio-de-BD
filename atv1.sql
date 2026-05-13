USE brqzuiqbpm6sqlrg0op7

/* Comandos DDL */

CREATE TABLE cliente(
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(12) NOT NULL
);

CREATE TABLE pedido(
    nr_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE produto (
    cod_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(18) NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL
);

CREATE TABLE item_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    nr_pedido INT NOT NULL,
    cod_produto INT NOT NULL,
    quantidade INT NOT NULL,
    FOREIGN KEY (nr_pedido) REFERENCES pedido(nr_pedido),
    FOREIGN KEY (cod_produto) REFERENCES produto(cod_produto)
);   

CREATE TABLE pedido_produto (
    nr_pedido INT NOT NULL,
    cod_produto INT NOT NULL,
    quantidade INT NOT NULL,
    PRIMARY KEY (nr_pedido, cod_produto),
    FOREIGN KEY (nr_pedido) REFERENCES pedido(nr_pedido),
    FOREIGN KEY (cod_produto) REFERENCES produto(cod_produto)
);

ALTER TABLE produto
RENAME TO item;

ALTER TABLE item
ADD COLUMN descricao_item VARCHAR(60) NOT NULL;

ALTER TABLE item
MODIFY COLUMN descricao_item VARCHAR(150) NOT NULL;

ALTER TABLE item 
DROP COLUMN descricao_item;

TRUNCATE TABLE item;

/* Comandos DML */

INSERT INTO cliente (nome_cliente)
VALUES
('Loanny'),   /* id = 1 */
('Deyvid'),   /* id = 2 */
('João');     /* id = 3 */

INSERT INTO pedido (data_pedido, id_cliente)
VALUES
('2025-08-20', 2),   /* nr_pedido = 1 */
('2025-10-29', 3),   /* nr_pedido = 2 */
('2025-12-02', 1);   /* nr_pedido = 3 */

INSERT INTO item (nome_produto, valor_unitario)
VALUES
('Mangá OP', 27.80),   /* cod_produto = 1 */
('Memória RAM 16GB', 749.99),   /* cod_produto = 2 */
('Confissões', 28.62);   /* cod_produto = 3 */

INSERT INTO pedido_produto (nr_pedido, cod_produto, quantidade)
VALUES
(1, 2, 2),   /* nr_pedido = 1, cod_produto = 2, quantidade = 2 */
(2, 3, 1),   /* nr_pedido = 2, cod_produto = 3, quantidade = 1 */
(3, 1, 1);   /* nr_pedido = 3, cod_produto = 1, quantidade = 1 */

UPDATE item 
SET valor_unitario = 941.99
WHERE cod_produto = 2;   /* Atualiza o valor do produto com cod_produto = 2 para 941.99 */

DELETE FROM pedido_produto
WHERE nr_pedido = 2 AND cod_produto = 3;   /* Deleta o registro da tabela pedido_produto onde nr_pedido = 2 e cod_produto = 3 */

SELECT * FROM pedido_produto;
SELECT * FROM item;
SELECT * FROM pedido;
SELECT * FROM cliente;