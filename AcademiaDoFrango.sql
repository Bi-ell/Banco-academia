create database Academia;
use Academia;

create table Endereco(
	id int auto_increment unique,
    cep int primary key not null,
    rua varchar(90) not null,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado VARCHAR(2) NOT NULL
    );
    
create table Aluno(
    id int primary key auto_increment,
    nome varchar(100) not null,
    cep int(9),
    telefone int(11) not null,
    data_nasc date not null,
    altura decimal(3,2) not null,
    peso decimal(5,2) not null,
    data_matricula timestamp default current_timestamp,
    cod_matricula int unique not null,
    foreign key (cep) references Endereco(cep)
);

create table Instrutor(
	id int primary key auto_increment,
    nome varchar(100) not null,
    cep int(9),
    telefone int(11) not null,
    data_nasc date not null,
    rg int(9) not null,
    titulacao varchar(30),
    foreign key (cep) references Endereco(cep)
);

create table Turma(
	id int auto_increment unique,
    quant_aluno int not null,
    horario time not null,
    duracao time default(45) not null,
    dataInicial date not null,
    dataFinal date not null,
    atividade varchar(25) primary key not null,
    serie varchar(1) not null
);

create table instrutorTurma(
	id int primary key auto_increment,
    fk_instrutor int,
    fk_turma varchar(25),
    foreign key (fk_instrutor) references Instrutor(id),
    foreign key (fk_turma) references Turma(atividade)
);

create table alunoMonitor(
	id int primary key auto_increment,
    fk_aluno int,
    fk_turma varchar(25),
    foreign key (fk_aluno) references Aluno(id),
    foreign key (fk_turma) references Turma(atividade)
);

create table alunoTurma(
	id int primary key auto_increment,
    fk_aluno int,
    fk_turma varchar(25),
    fk_serie varchar(1),
    foreign key (fk_aluno) references Aluno(id),
    foreign key (fk_turma) references Turma(atividade)
);

create table Ausencia(
	id int primary key auto_increment,
    data datetime,
    fk_aluno int,
    fk_turma varchar(25),
    fk_serie varchar(1),
    foreign key (fk_aluno) references Aluno(id),
    foreign key (fk_turma) references Turma(atividade)
);