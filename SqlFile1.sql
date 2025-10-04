 
 CREATE TABLE logs_acesso (
    id_log INT PRIMARY KEY IDENTITY(1,1),
    usuarios VARCHAR(100) NOT NULL,
    acao VARCHAR(200) NOT NULL,
    data_hora DATATIME DEFAULT GETDATE(),
    ip VARCHAR(45),
    user_agent TEXT
);

CREATE TABLE tecnicos (
    id_tecnicos INT PRIMARY KEY IDENTITY(1,1),
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    senha VARCHAR(255) NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT GETDATE(),
    updated_at TIMESTAMP DEFAULT GETDATE()
);

CREATE TABLE especialidades (
    id_especialidades INT PRIMARY KEY IDENTITY(1,1),
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    created_at TIMESTAMP DEFAULT GETDATE()
);

CREATE TABLE tecnico_especialidades (
    id_tecnico INT,
    id_especialidade INT,
    created_at TIMESTAMP DEFAULT GETDATE(),
    PRIMARY KEY (id_tecnico, id_especialidade),
    FOREIGN KEY (id_tecnico) REFERENCES tecnicos(id_tecnico),
    FOREIGN KEY (id_especialidade) REFERENCES especialidade(id_especialidade)
);

CREATE TABLE clientes (
    id_clientes INT PRIMARY KEY IDENTITY(1,1),
    nome_razao VARCHAR(200) NOT NULL,
    cpf_cnpj VARCHAR(20) UNIQUE,
    tipo VARCHAR(10) CHECK (prioridade IN ( 'PF' , 'PJ')) NOT NULL,
    email VARCHAR(150) UNIQUE,
    telefone VARCHAR(20),
    created_at TIMESTAMP DEFAULT GETDATE(),
    updated_at TIMESTAMP DEFAULT GETDATE()
);

CREATE TABLE contratos (
    id_contrato INT PRIMARY KEY IDENTITY(1,1),
    id_clientes INT NOT NULL,
    tipo_cobranca VARCHAR(50),
    data_inicio DATE,
    valor DECIMAL(10,2),
    descricao TEXT,
    created_at TIMESTAMP DEFAULT GETDATE(),
    updated_at TIMESTAMP DEFAULT GETDATE(),
    FOREIGN KEY (id_clientes) REFERENCES clientes(id_clientes)
);

CREATE TABLE chamados (
    id_chamado INT PRIMARY KEY IDENTITY(1,1),
    id_clientes INT NOT NULL,
    id_tecnico INT,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    prioridades VARCHAR(10) CHECK (prioridade IN('Baixa', 'Média' , 'Alta' , 'Crítica')),
    status VARCHAR(20) CHECK (status IN('Aberto' , 'Em andamento' , 'Resolvido' , 'Fechado')) DEFAULT 'Aberto' ,
    tipo_atendimento VARCHAR(100),
    categoria VARCHAR(100),
    data_abertura TIMESTAMP DEFAULT GETDATE(),
    data_fechamento TIMESTAMP NULL,
    tempo_resolucao INT,
    sla_maximo INT,
    created_at TIMESTAMP DEFAULT GETDATE(),
    updated_at TIMESTAMP DEFAULT GETDATE(),
    FOREIGN KEY (id_clientes) REFERENCES clientes(id_clientes),
    FOREIGN KEY (id_tecnico) REFERENCES tecnicos(id_tecnico)
);

CREATE TABLE contratos (
    id_contrato INT PRIMARY KEY IDENTITY(1,1),
    id_clientes INT NOT NULL,
    tipo_cobranca VARCHAR(50),
    data_inicio DATE NOT NULL,
    data_fim DATE,
    valor DECIMAL(10,2),
    descricao TEXT,
    created_at TIMESTAMP DEFAULT GETDATE(),
    created_at TIMESTAMP DEFAULT GETDATE(),
    FOREIGN KEY (id_clientes) REFERENCES clientes(id_clientes)
);

CREATE TABLE chamados (
    id_chamado INT PRIMARY KEY IDENTITY(1,1),
    id_clientes INT NOT NULL,
    id_tecnico INT,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    prioridade VARCHAR(10) CHECK (prioridade IN ('Baixa' , 'Média' , 'Alta' , 'Crítica')),
    status VARCHAR(20) CHECK (status IN('Aberto' , 'Em andamento' , 'Resolvido' , 'Fechado')) DEFAULT 'Aberto',
    tipo_atendimento VARCHAR(100),
    categoria VARCHAR(100),
    data_abertura TIMESTAMP DEFAULT GETDATE(),
    data_fechamento  TIMESTAMP NULL,
    tempo_resolucao INT,
    sla_maximo INT,
    created_at TIMESTAMP DEFAULT GETDATE(),
    updated_at TIMESTAMP DEFAULT GETDATE(),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_tecnico) REFERENCES tecnicos(id_tecnico)

);

CREATE TABLE atendimentos (
    id_atendimento INT PRIMARY KEY IDENTITY(1,1),
    id_chamado INT NOT NULL,
    data_inicio TIMESTAMP DEFAULT GETDATE(),
    data_fim TIMESTAMP NULL,
    descricao TEXT,
    solucao TEXT,
    created_at TIMESTAMP DEFAULT GETDATE(),
    updated_at TIMESTAMP DEFAULT GETDATE(),
    FOREIGN KEY (id_chamado) REFERENCES chamados(id_chamado)
);
 
 CREATE TABLE avaliacoes (
    id_avaliacao INT PRIMARY KEY IDENTITY(1,1),
    id_chamado INT NOT NULL,
    nota INT CHECK (nota BETWEEN 1 AND 5),
    comentario TEXT,
    data_avaliacao TIMESTAMP DEFAULT GETDATE(),
    FOREIGN KEY (id_chamado) REFERENCES chamados(id_chamado)
 );

 CREATE TABLE relatorios (
    id_relatorio INT PRIMARY KEY IDENTITY(1,1),
    mes_referencia VARCHAR(7) NOT NULL,
    id_cliente INT,
    id_tecnico INT,
    tipo_problema VARCHAR(200),
    quantidade_chamados INT,
    tempo_medio_resolucao DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT GETDATE(),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_tecnico) REFERENCES tecnicos(id_tecnico)
 );
