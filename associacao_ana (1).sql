-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 30/09/2025 às 15:27
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `associacao_ana`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `associados`
--

CREATE TABLE `associados` (
  `nome_completo` varchar(250) NOT NULL,
  `id_associados` int(11) NOT NULL,
  `e_mail` varchar(100) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `comunidade` varchar(50) NOT NULL,
  `cep_cidade` varchar(15) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `data_de_associado` date NOT NULL,
  `telefone` varchar(11) NOT NULL,
  `profissao` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `associados`
--

INSERT INTO `associados` (`nome_completo`, `id_associados`, `e_mail`, `cpf`, `comunidade`, `cep_cidade`, `cidade`, `data_de_associado`, `telefone`, `profissao`) VALUES
('gabriel', 1, 'gabrielsantoso89@gmail.com', '22345567', 'anjical', '9000300', 'sao francisco', '2009-07-18', '38995678237', 'empresario'),
('alice', 2, 'alicesantorose45@gmail.com', '12300023998', 'tabocal', '34500000', 'sao romao', '0000-00-00', '3899765427', 'enfermeira'),
('thais', 3, 'thaisricassa2354@gmail.com', '5677890977', 'boca do mato', '67800-000', 'arinos', '2009-12-09', '3899875439', 'medica'),
('breno', 4, 'brenoricasso34@gmail.com', '7890073457', 'arrozal', '78900-000', 'patos de minas', '1998-11-06', '38994567774', 'camioneiro'),
('fatima', 5, 'fatimabreu23@gmail.com', '125-567-234', 'buriti', '78900-000', 'francisco sa', '1991-05-22', '389945876', 'emprendendor');

-- --------------------------------------------------------

--
-- Estrutura para tabela `contribuicao`
--

CREATE TABLE `contribuicao` (
  `id_contribuicao` int(11) NOT NULL,
  `STATUS` varchar(30) NOT NULL,
  `data_vencimento` date NOT NULL,
  `valor_pago` float NOT NULL,
  `mes_e_ano_de_referencia` date NOT NULL,
  `pendencia` varchar(30) NOT NULL,
  `data_de_pagamento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `contribuicao`
--

INSERT INTO `contribuicao` (`id_contribuicao`, `STATUS`, `data_vencimento`, `valor_pago`, `mes_e_ano_de_referencia`, `pendencia`, `data_de_pagamento`) VALUES
(1, 'pago', '2026-07-18', 250, '2022-06-05', 'nenhuma', '2023-06-05'),
(2, 'pendente', '2026-08-29', 230, '2023-09-07', 'tres pendencias', '2026-09-08'),
(3, 'nao pago', '2025-09-12', 260, '2023-07-18', 'nenhuma', '2023-09-07'),
(4, 'nao pago', '2026-09-17', 290, '2025-03-01', 'duas pendencias', '2026-06-05'),
(5, 'pago', '2026-01-10', 209, '2021-10-19', 'nenhuma', '2023-03-01');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `associados`
--
ALTER TABLE `associados`
  ADD PRIMARY KEY (`id_associados`);

--
-- Índices de tabela `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD PRIMARY KEY (`id_contribuicao`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
