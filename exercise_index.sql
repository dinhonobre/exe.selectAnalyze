-- Criar tabela
CREATE TABLE test_indexing (
    id SERIAL,
    name TEXT
);

-- Inserir 500 mil registros
INSERT INTO test_indexing(name)
SELECT 'bob' FROM generate_series(1, 250000);

INSERT INTO test_indexing(name)
SELECT 'alice' FROM generate_series(1, 250000);

-- Antes do ?ndice
EXPLAIN ANALYZE
SELECT * FROM test_indexing WHERE id = 2;

-- Criar ?ndice
CREATE INDEX test_idx_ebac ON test_indexing(id);

-- Depois do ?ndice
EXPLAIN ANALYZE
SELECT * FROM test_indexing WHERE id = 2;
