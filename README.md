# Logic hospital

## Relatório

[Relatório](descricao.pdf)

## Prolog

``` prolog
paciente(joao). % João é um paciente.
paciente(maria). % Maria é uma paciente.
medico(silva). % Silva é um medico
enfermeiro(paulo). % Paulo é um enfermeiro
leito(leito_1). % Leito 1 é um leito.
leito(leito_2). % Leito 2 é um leito.
sintoma(joao,febre). % João tem o sintoma Febre.
sintoma(maria,baixa). % Maria tem o sintoma Pressão Baixa.
designado(silva,joao). % Silva esta designado a João
designado(maria,leito_1). % Maria esta designada ao leito 1
designado(paulo,leito_1). % Paulo esta designado ao leito 1

% $ \forall x \forall y \forall z ((M(x) \lor E(x)) \land P(y) \land L(z) \land D(x,z) \land D(y,z) \implies D(x,y) )  = $\\
% Qualquer medico ou enfermeiro que esteja designado a um leito e um paciente esteja designado ao mesmo leito
% então o medico ou enfermeiro esta designado a esse paciente\\

designado(Pessoa, Paciente) :-
    (medico(Pessoa) ; enfermeiro(Pessoa)),
    paciente(Paciente),
    leito(Leito),
    designado(Pessoa, Leito),
    designado(Paciente, Leito).

% t_1 é um tratamento
tratamento(t_1). 

% Todo paciente que tem Febre está em Risco e Todo paciente que tem Pressão Baixa está em Risco
risco(X) :- paciente(X),(sintoma(X,febre);sintoma(X,baixa)).

% NOT \+ 

% Todo paciente que esta em risco necessita um tratamento
necessita_tratamento(X) :-
    paciente(X),
    risco(X),
    tratamento(_Y).

% Todo paciente tem um medico ou um enfermeiro designado a ele

designacao_valida(X) :-
    paciente(X),
    (
        (medico(Y); enfermeiro(Y)), % Existe Y tal que é Médico OU Enfermeiro
        designado(Y, X)            % E Y está designado a X
    ).

% Existe pelo menos um leito desocupado por um paciente

leito_desocupado(X) :-
    leito(X), % L(x) - X é um leito
    \+ (
        paciente(Y), % P(y) - Existe um paciente Y
        designado(Y, X) % D(y,x) - E esse paciente está designado a X
    ).

% Existe pelo menos um paciente em risco
% ?- paciente(X), risco(X).

% Existe pelo menos um medico e um enfermeiro
% ?- medico(X), enfermeiro(Y).

% João necessita de tratamento
% ?- necessita_tratamento(joao).

% Paulo esta designado o joão
% ?- designado(paulo, joao).

```

![designado](designado.gif)

![tratamento](tratamento.gif)
