CREATE TABLE tbl_autores (
	id_autor SERIAL PRIMARY KEY,
	nome VARCHAR(25) NOT NULL,
	nacionalidade VARCHAR(25) NOT NULL
);

CREATE TABLE tbl_livros(
	id_livro SERIAL PRIMARY KEY, 
	titulo VARCHAR(15) NOT NULL, 
	ano_publicacao DATE NOT NULL,
	genero VARCHAR(15) NOT NULL, 
	fk_autor INT NOT NULL,
	CONSTRAINT fk_autor FOREIGN KEY (fk_autor) 
        REFERENCES tbl_autores(id_autor)
);

CREATE TABLE tbl_alunos(
	id_aluno SERIAL PRIMARY KEY,
	nome VARCHAR(15) NOT NULL,
	curso VARCHAR(45) NOT NULL,
	matricula VARCHAR (20) NOT NULL
); 

CREATE TABLE tbl_emprestimos(
	id_emprestimos SERIAL PRIMARY KEY, 
	fk_aluno INT NOT NULL, 
	fk_livro INT NOT NULL, 
	data_emprestimo DATE DEFAULT CURRENT_DATE, 
	data_devolucao DATE NOT NULL,
	CONSTRAINT fk_aluno FOREIGN KEY (fk_aluno) 
        REFERENCES tbl_alunos(id_aluno),
    CONSTRAINT fk_livro FOREIGN KEY (fk_livro) 
        REFERENCES tbl_livros(id_livro)
);

INSERT INTO tbl_autores (nome,nacionalidade) VALUES
('Ariano Suassuna', 'Brasileiro'), 
('Dante Aliguieri', 'Italiano'),
('Gilka Machado', 'Brasileira');

SELECT * FROM tbl_autores; 

INSERT INTO tbl_alunos (nome, curso, matricula) VALUES
('Jeremias', 'Formação em Python', '123456789'),
('Gabriel', 'Ciencias da Computação', '234567890'),
('Marcos', 'Educação Fisica', '345678901');

SELECT * FROM tbl_alunos; 

INSERT INTO tbl_livros (titulo,ano_publicacao,genero,fk_autor) VALUES
('A Pena e a Lei', '1958-01-01', 'Comédia', 1),
('Divina Comédia', '1321-01-01', 'Drama, Ficção', 2),
('Ser Mulher', '1915-01-01', 'Romance', 3);

SELECT * FROM tbl_livros;

INSERT INTO tbl_emprestimos(fk_aluno, fk_livro, data_devolucao) VALUES 
(1,1,'2025-12-12'),
(2,2,'2025-12-12'),
(3,3,'2025-12-12');

SELECT * FROM tbl_emprestimos; 



