-- Clientes do sistema (cadastro e contato).
CREATE TABLE IF NOT EXISTS `clientes` (
	`id` int AUTO_INCREMENT NOT NULL,
	`nome` varchar(255) NOT NULL,
	`telefone` varchar(255) NOT NULL,
	`email` varchar(255) NOT NULL,
	`endereco` varchar(255) NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Clientes do sistema (cadastro e contato).';
-- Catálogo de produtos e estoque.
CREATE TABLE IF NOT EXISTS `produtos` (
	`id` int AUTO_INCREMENT NOT NULL,
	`nome` varchar(255) NOT NULL,
	`categoria` varchar(255) NOT NULL,
	`preco` decimal(10,0) NOT NULL,
	`estoque` int NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Catálogo de produtos e estoque.';
-- Pedidos realizados por clientes.
CREATE TABLE IF NOT EXISTS `pedidos` (
	`id` int AUTO_INCREMENT NOT NULL,
	`cliente_id` int NOT NULL,
	`funcionario_id` int COMMENT 'Funcionário responsável pelo pedido.',
	`data_pedido` datetime NOT NULL,
	`valor_total` decimal(10,0) NOT NULL,
	`status` varchar(255) NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Pedidos realizados por clientes.';
-- Itens (linhas) de cada pedido.
CREATE TABLE IF NOT EXISTS `itens_pedido` (
	`id` int AUTO_INCREMENT NOT NULL,
	`pedido_id` int NOT NULL,
	`produto_id` int NOT NULL,
	`quantidade` int NOT NULL,
	`subtotal` decimal(10,0) NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Itens (linhas) de cada pedido.';
-- Funcionários da padaria.
CREATE TABLE IF NOT EXISTS `funcionarios` (
	`id` int AUTO_INCREMENT NOT NULL,
	`nome` varchar(255) NOT NULL,
	`cargo` varchar(255) NOT NULL,
	`telefone` varchar(255) NOT NULL,
	`salario` decimal(10,0) NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Funcionários da padaria.';
ALTER TABLE `pedidos` ADD CONSTRAINT `pedidos_fk1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes`(`id`);
ALTER TABLE `pedidos` ADD CONSTRAINT `pedidos_fk2` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios`(`id`);
ALTER TABLE `itens_pedido` ADD CONSTRAINT `itens_pedido_fk1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos`(`id`);
ALTER TABLE `itens_pedido` ADD CONSTRAINT `itens_pedido_fk2` FOREIGN KEY (`produto_id`) REFERENCES `produtos`(`id`);