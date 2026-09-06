CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL
)
ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE conta (
    id_conta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    numero_conta CHAR(8) NOT NULL UNIQUE,
    saldo DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    status ENUM('ATIVA', 'BLOQUEADA', 'ENCERRADA') NOT NULL DEFAULT 'ATIVA',
    data_abertura DATE NOT NULL,

    CONSTRAINT fk_conta_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE cartao (
    id_cartao INT AUTO_INCREMENT PRIMARY KEY,
    id_conta INT NOT NULL,
    numero_cartao CHAR(16) NOT NULL UNIQUE,
    validade DATE NOT NULL,
    cvv CHAR(3) NOT NULL,
    tipo ENUM('DEBITO', 'CREDITO') NOT NULL,
    limite_credito DECIMAL(15,2) DEFAULT 0.00,
    status ENUM('ATIVO', 'BLOQUEADO', 'CANCELADO') NOT NULL DEFAULT 'ATIVO',

    CONSTRAINT fk_cartao_conta
        FOREIGN KEY (id_conta)
        REFERENCES conta(id_conta)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE transacao (
    id_transacao BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_conta INT NOT NULL,
    id_cartao INT,
    valor DECIMAL(15,2) NOT NULL,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo ENUM('COMPRA', 'SAQUE', 'TRANSFERENCIA', 'PAGAMENTO') NOT NULL,
    canal ENUM('APP', 'SITE', 'ATM', 'POS') NOT NULL,
    cidade VARCHAR(100),
    estado CHAR(2),
    pais CHAR(2) DEFAULT 'BR',
    status ENUM('APROVADA', 'NEGADA', 'PENDENTE', 'CANCELADA') NOT NULL DEFAULT 'PENDENTE',

    CONSTRAINT fk_transacao_conta
        FOREIGN KEY (id_conta)
        REFERENCES conta(id_conta),

    CONSTRAINT fk_transacao_cartao
        FOREIGN KEY (id_cartao)
        REFERENCES cartao(id_cartao)
        
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE dispositivo (
    id_dispositivo INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    tipo ENUM('CELULAR', 'TABLET', 'COMPUTADOR') NOT NULL,
    fabricante VARCHAR(50),
    modelo VARCHAR(100),
    sistema_operacional VARCHAR(50),
    identificador CHAR(64) NOT NULL UNIQUE,
    ip_ultimo_acesso VARCHAR(45),
    data_primeiro_acesso DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_ultimo_acesso DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('ATIVO', 'BLOQUEADO') NOT NULL DEFAULT 'ATIVO',

    CONSTRAINT fk_dispositivo_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
)
ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE login (
    id_login BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_dispositivo INT NOT NULL,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip VARCHAR(45),
    localizacao VARCHAR(100),
    status ENUM('SUCESSO', 'FALHA', 'BLOQUEADO') NOT NULL DEFAULT 'SUCESSO',

    CONSTRAINT fk_login_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),

    CONSTRAINT fk_login_dispositivo
        FOREIGN KEY (id_dispositivo)
        REFERENCES dispositivo(id_dispositivo)
)
ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE beneficiario (
    id_beneficiario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    documento CHAR(14) NOT NULL,
    tipo_conta ENUM('CORRENTE', 'POUPANCA') NOT NULL,
    banco VARCHAR(100) NOT NULL,
    agencia CHAR(4),
    numero_conta VARCHAR(20),
    chave_pix VARCHAR(100),
    status ENUM('ATIVO', 'BLOQUEADO') NOT NULL DEFAULT 'ATIVO'
)
ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CCREATE TABLE cliente_beneficiario (

    id_cliente INT NOT NULL,
    id_beneficiario INT NOT NULL,

    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    status ENUM('ATIVO', 'BLOQUEADO') NOT NULL DEFAULT 'ATIVO',

    PRIMARY KEY (id_cliente, id_beneficiario),

    CONSTRAINT fk_cliente_beneficiario_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),

    CONSTRAINT fk_cliente_beneficiario_beneficiario
        FOREIGN KEY (id_beneficiario)
        REFERENCES beneficiario(id_beneficiario)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE registro (

    id_registro BIGINT AUTO_INCREMENT PRIMARY KEY,

    id_cliente INT NOT NULL,
    id_login BIGINT,
    id_dispositivo INT,
    id_transacao BIGINT,
    id_beneficiario INT,

    tipo_evento ENUM(
        'LOGIN_SUCESSO',
        'LOGIN_FALHO',
        'NOVO_DISPOSITIVO',
        'BENEFICIARIO_CADASTRADO',
        'BENEFICIARIO_BLOQUEADO',
        'TRANSACAO_REALIZADA',
        'TRANSACAO_NEGADA',
        'CONTA_BLOQUEADA'
    ) NOT NULL,

    descricao VARCHAR(255),

    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    severidade ENUM(
        'BAIXA',
        'MEDIA',
        'ALTA',
        'CRITICA'
    ) NOT NULL DEFAULT 'BAIXA',

    CONSTRAINT fk_registro_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON DELETE RESTRICT,

    CONSTRAINT fk_registro_login
        FOREIGN KEY (id_login)
        REFERENCES login(id_login)
        ON DELETE RESTRICT,

    CONSTRAINT fk_registro_dispositivo
        FOREIGN KEY (id_dispositivo)
        REFERENCES dispositivo(id_dispositivo)
        ON DELETE RESTRICT,

    CONSTRAINT fk_registro_transacao
        FOREIGN KEY (id_transacao)
        REFERENCES transacao(id_transacao)
        ON DELETE RESTRICT,

    CONSTRAINT fk_registro_beneficiario
        FOREIGN KEY (id_beneficiario)
        REFERENCES beneficiario(id_beneficiario)
        ON DELETE RESTRICT

)
ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;