USE banco_digital;

INSERT INTO cliente (
    nome,
    cpf,
    data_nascimento,
    email,
    telefone
)
VALUES
(
    'Lucas Almeida',
    '11111111111',
    '1995-04-12',
    'lucas.almeida@email.com',
    '11988881111'
),
(
    'Mariana Santos',
    '22222222222',
    '1998-09-23',
    'mariana.santos@email.com',
    '11988882222'
),
(
    'Rafael Oliveira',
    '33333333333',
    '1992-01-15',
    'rafael.oliveira@email.com',
    '11988883333'
),
(
    'Camila Ferreira',
    '44444444444',
    '2000-06-30',
    'camila.ferreira@email.com',
    '11988884444'
),
(
    'André Martins',
    '55555555555',
    '1988-11-08',
    'andre.martins@email.com',
    '11988885555'
);


INSERT INTO conta (
    id_cliente,
    numero_conta,
    saldo,
    status,
    data_abertura
)
VALUES
(
    1,
    '10000001',
    3250.75,
    'ATIVA',
    '2024-02-10'
),
(
    2,
    '10000002',
    12850.40,
    'ATIVA',
    '2023-08-21'
),
(
    3,
    '10000003',
    540.20,
    'ATIVA',
    '2025-01-15'
),
(
    4,
    '10000004',
    7820.90,
    'ATIVA',
    '2024-11-03'
),
(
    5,
    '10000005',
    45200.00,
    'ATIVA',
    '2022-06-18'
);


INSERT INTO cartao (
    id_conta,
    numero_cartao,
    validade,
    cvv,
    tipo,
    limite_credito,
    status
)
VALUES
(
    1,
    '4111111111111111',
    '2029-05-31',
    '123',
    'DEBITO',
    0.00,
    'ATIVO'
),
(
    2,
    '4222222222222222',
    '2028-08-31',
    '234',
    'CREDITO',
    5000.00,
    'ATIVO'
),
(
    2,
    '4333333333333333',
    '2029-02-28',
    '345',
    'DEBITO',
    0.00,
    'ATIVO'
),
(
    3,
    '4444444444444444',
    '2027-11-30',
    '456',
    'DEBITO',
    0.00,
    'ATIVO'
),
(
    4,
    '4555555555555555',
    '2030-01-31',
    '567',
    'CREDITO',
    8000.00,
    'ATIVO'
),
(
    4,
    '4666666666666666',
    '2029-07-31',
    '678',
    'DEBITO',
    0.00,
    'ATIVO'
),
(
    5,
    '4777777777777777',
    '2031-03-31',
    '789',
    'CREDITO',
    10000.00,
    'ATIVO'
);


INSERT INTO login (
    id_cliente,
    id_dispositivo,
    data_hora,
    ip,
    localizacao,
    status
)
VALUES
(
    1,
    1,
    '2026-09-18 08:15:00',
    '189.40.10.25',
    'FORTALEZA, CE',
    'SUCESSO'
),
(
    1,
    2,
    '2026-09-19 19:42:00',
    '189.40.10.26',
    'FORTALEZA, CE',
    'SUCESSO'
),
(
    2,
    3,
    '2026-09-18 09:10:00',
    '187.20.50.10',
    'FORTALEZA, CE',
    'SUCESSO'
),
(
    2,
    3,
    '2026-09-19 09:25:00',
    '187.20.50.11',
    'FORTALEZA, CE',
    'SUCESSO'
),
(
    3,
    5,
    '2026-09-17 07:50:00',
    '200.100.30.15',
    'MARACANAU, CE',
    'SUCESSO'
),
(
    3,
    5,
    '2026-09-18 22:30:00',
    '200.100.30.16',
    'MARACANAU, CE',
    'SUCESSO'
),
(
    4,
    6,
    '2026-09-19 10:05:00',
    '191.80.40.20',
    'FORTALEZA, CE',
    'SUCESSO'
),
(
    4,
    7,
    '2026-09-19 18:20:00',
    '191.80.40.21',
    'FORTALEZA, CE',
    'SUCESSO'
),
(
    5,
    8,
    '2026-09-18 11:40:00',
    '179.90.60.30',
    'CAUCAIA, CE',
    'SUCESSO'
),
(
    5,
    8,
    '2026-09-19 12:15:00',
    '179.90.60.31',
    'CAUCAIA, CE',
    'SUCESSO'
);

-- =====================================================
-- LOGINS SUSPEITOS
-- Cliente 2 - Dispositivo 4
-- Três tentativas consecutivas de autenticação
-- =====================================================

INSERT INTO login (
    id_cliente,
    id_dispositivo,
    ip,
    localizacao,
    data_hora,
    status
)
VALUES
(
    2,
    4,
    '187.20.60.50',
    'FORTALEZA, CE',
    '2026-09-20 09:30:00',
    'FALHA'
),
(
    2,
    4,
    '187.20.60.50',
    'FORTALEZA, CE',
    '2026-09-20 09:32:00',
    'FALHA'
),
(
    2,
    4,
    '187.20.60.50',
    'FORTALEZA, CE',
    '2026-09-20 09:34:00',
    'BLOQUEADO'
);

-- =====================================================
-- REGISTROS DE AUDITORIA
-- Histórico das tentativas suspeitas de login
-- =====================================================

INSERT INTO registro (
    id_cliente,
    id_login,
    id_dispositivo,
    tipo_evento,
    descricao,
    data_hora,
    severidade
)
VALUES
(
    2,
    11,
    4,
    'LOGIN_FALHO',
    'Primeira tentativa de login com falha.',
    '2026-09-20 09:30:00',
    'MEDIA'
),
(
    2,
    12,
    4,
    'LOGIN_FALHO',
    'Segunda tentativa consecutiva de login com falha.',
    '2026-09-20 09:32:00',
    'MEDIA'
),
(
    2,
    13,
    4,
    'LOGIN_BLOQUEADO',
    'Tentativa de login bloqueada após falhas consecutivas.',
    '2026-09-20 09:34:00',
    'ALTA'
);

INSERT INTO cliente_beneficiario (
    id_cliente,
    id_beneficiario,
    data_cadastro,
    status
)
VALUES
(1, 1, '2026-09-10 10:00:00', 'ATIVO'),
(1, 2, '2026-09-11 11:00:00', 'ATIVO'),
(2, 2, '2026-09-12 12:00:00', 'ATIVO'),
(2, 3, '2026-09-13 13:00:00', 'ATIVO'),
(3, 3, '2026-09-14 14:00:00', 'ATIVO'),
(3, 6, '2026-09-15 15:00:00', 'BLOQUEADO'),
(4, 4, '2026-09-16 16:00:00', 'ATIVO'),
(5, 5, '2026-09-17 17:00:00', 'ATIVO'),
(5, 6, '2026-09-18 18:00:00', 'BLOQUEADO');