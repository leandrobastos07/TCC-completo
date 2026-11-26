-- ATUALIZAÇÃO DE FOTOS — Central do Imóvel
-- 1. No phpMyAdmin, clique no banco central_imovel.
-- 2. Importe este arquivo somente nesse banco.
-- Não exclui tabelas; corrige somente referências das imagens demonstrativas.
CREATE TABLE IF NOT EXISTS fotos_imoveis (
    id_foto INT AUTO_INCREMENT PRIMARY KEY,
    id_imovel INT NOT NULL,
    arquivo VARCHAR(255) NOT NULL,
    principal TINYINT(1) NOT NULL DEFAULT 0,
    FOREIGN KEY (id_imovel) REFERENCES imoveis(id_imovel) ON DELETE CASCADE,
    INDEX idx_fotos_imovel (id_imovel)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Corrige caminhos antigos e vínculos feitos por bairro, que não é único.
UPDATE imoveis SET imagem = '06_casa_guaraituba.png' WHERE titulo = 'Casa com quintal em Colombo' AND bairro = 'Guaraituba';
UPDATE imoveis SET imagem = '05_apartamento_atuba.png' WHERE titulo = 'Apartamento prático no Atuba' AND bairro = 'Atuba';
UPDATE imoveis SET imagem = '04_terreno_campo_pequeno.png' WHERE titulo = 'Terreno em região residencial' AND bairro = 'Campo Pequeno';
UPDATE imoveis SET imagem = '03_casa_terrea_centro.png' WHERE titulo = 'Casa térrea perto do Centro' AND bairro = 'Centro';
UPDATE imoveis SET imagem = '02_apartamento_roca_grande.png' WHERE titulo = 'Apartamento compacto em Roça Grande' AND bairro = 'Roça Grande';
UPDATE imoveis SET imagem = '01_casa_sao_gabriel.png' WHERE titulo = 'Casa para alugar no São Gabriel' AND bairro = 'São Gabriel';
UPDATE imoveis
SET imagem = NULL
WHERE titulo NOT IN (
    'Casa com quintal em Colombo',
    'Apartamento prático no Atuba',
    'Terreno em região residencial',
    'Casa térrea perto do Centro',
    'Apartamento compacto em Roça Grande',
    'Casa para alugar no São Gabriel'
)
AND imagem IN (
    'uploads/01_casa_sao_gabriel.png', '01_casa_sao_gabriel.png',
    'uploads/02_apartamento_roca_grande.png', '02_apartamento_roca_grande.png',
    'uploads/03_casa_terrea_centro.png', '03_casa_terrea_centro.png',
    'uploads/04_terreno_campo_pequeno.png', '04_terreno_campo_pequeno.png',
    'uploads/05_apartamento_atuba.png', '05_apartamento_atuba.png',
    'uploads/06_casa_guaraituba.png', '06_casa_guaraituba.png'
);

-- Remove apenas referências às imagens demonstrativas; fotos enviadas pelo painel ficam intactas.
DELETE FROM fotos_imoveis
WHERE arquivo IN (
    'uploads/01_casa_sao_gabriel.png', '01_casa_sao_gabriel.png',
    'uploads/02_apartamento_roca_grande.png', '02_apartamento_roca_grande.png',
    'uploads/03_casa_terrea_centro.png', '03_casa_terrea_centro.png',
    'uploads/04_terreno_campo_pequeno.png', '04_terreno_campo_pequeno.png',
    'uploads/05_apartamento_atuba.png', '05_apartamento_atuba.png',
    'uploads/06_casa_guaraituba.png', '06_casa_guaraituba.png'
);

INSERT INTO fotos_imoveis (id_imovel, arquivo, principal)
SELECT i.id_imovel, '06_casa_guaraituba.png', 1
FROM imoveis i
WHERE i.titulo = 'Casa com quintal em Colombo' AND i.bairro = 'Guaraituba'
  AND NOT EXISTS (SELECT 1 FROM fotos_imoveis f WHERE f.id_imovel = i.id_imovel);
INSERT INTO fotos_imoveis (id_imovel, arquivo, principal)
SELECT i.id_imovel, '05_apartamento_atuba.png', 1
FROM imoveis i
WHERE i.titulo = 'Apartamento prático no Atuba' AND i.bairro = 'Atuba'
  AND NOT EXISTS (SELECT 1 FROM fotos_imoveis f WHERE f.id_imovel = i.id_imovel);
INSERT INTO fotos_imoveis (id_imovel, arquivo, principal)
SELECT i.id_imovel, '04_terreno_campo_pequeno.png', 1
FROM imoveis i
WHERE i.titulo = 'Terreno em região residencial' AND i.bairro = 'Campo Pequeno'
  AND NOT EXISTS (SELECT 1 FROM fotos_imoveis f WHERE f.id_imovel = i.id_imovel);
INSERT INTO fotos_imoveis (id_imovel, arquivo, principal)
SELECT i.id_imovel, '03_casa_terrea_centro.png', 1
FROM imoveis i
WHERE i.titulo = 'Casa térrea perto do Centro' AND i.bairro = 'Centro'
  AND NOT EXISTS (SELECT 1 FROM fotos_imoveis f WHERE f.id_imovel = i.id_imovel);
INSERT INTO fotos_imoveis (id_imovel, arquivo, principal)
SELECT i.id_imovel, '02_apartamento_roca_grande.png', 1
FROM imoveis i
WHERE i.titulo = 'Apartamento compacto em Roça Grande' AND i.bairro = 'Roça Grande'
  AND NOT EXISTS (SELECT 1 FROM fotos_imoveis f WHERE f.id_imovel = i.id_imovel);
INSERT INTO fotos_imoveis (id_imovel, arquivo, principal)
SELECT i.id_imovel, '01_casa_sao_gabriel.png', 1
FROM imoveis i
WHERE i.titulo = 'Casa para alugar no São Gabriel' AND i.bairro = 'São Gabriel'
  AND NOT EXISTS (SELECT 1 FROM fotos_imoveis f WHERE f.id_imovel = i.id_imovel);
