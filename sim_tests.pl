:- begin_tests(sim).

:- consult(sim).

test(patients) :-
    setof(Patient, paciente(Patient), [joao, maria]).

test(doctor) :-
    medico(silva).

test(nurse) :-
    enfermeiro(paulo).

test(beds) :-
    setof(Bed, leito(Bed), [leito_1, leito_2]).

test(symptoms) :-
    sintoma(joao, febre),
    sintoma(maria, baixa).

test(direct_assignment) :-
    once(designado(silva, joao)).

test(treatment) :-
    tratamento(t_1).

test(risk_patients) :-
    setof(Patient, risco(Patient), [joao, maria]).

test(risk_requires_treatment) :-
    once(necessita_tratamento(joao)),
    once(necessita_tratamento(maria)).

test(valid_assignments) :-
    once(designacao_valida(joao)),
    once(designacao_valida(maria)).

test(derived_assignment) :-
    setof(Staff, designado(Staff, maria), [paulo]).

test(unoccupied_bed) :-
    leito_desocupado(leito_2),
    \+ leito_desocupado(leito_1).

test(unknown_patient, [fail]) :-
    paciente(carlos).

test(patient_without_risk, [fail]) :-
    risco(carlos).

test(unknown_assignment, [fail]) :-
    designado(paulo, joao).

:- end_tests(sim).
