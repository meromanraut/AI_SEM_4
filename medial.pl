% ----- Facts: symptoms -----
symptom(patient, fever).
symptom(patient, cough).
symptom(patient, headache).
symptom(patient, tiredness).
symptom(patient, runny_nose).

% ----- Rules: diseases -----
disease(patient, flu) :-
    symptom(patient, fever),
    symptom(patient, cough),
    symptom(patient, headache),
    symptom(patient, tiredness).

disease(patient, cold) :-
    symptom(patient, cough),
    symptom(patient, runny_nose),
    \+ symptom(patient, fever).

disease(patient, covid19) :-
    symptom(patient, fever),
    symptom(patient, cough),
    symptom(patient, tiredness),
    symptom(patient, headache).

disease(patient, malaria) :-
    symptom(patient, fever),
    symptom(patient, headache),
    \+ symptom(patient, runny_nose).

