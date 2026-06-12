options obs=100;

/* Mock data matching sashelp.demographics column structure */
data work.demographics;
  length Cont $2 ISO $3 ISOName $40;
  input Cont $ ISO $ ISOName $ pop popUrban PopPovertypct
        MaleSchoolpct FemaleSchoolpct;
  datalines;
AF DZA Algeria 44616624 0.74 0.06 0.95 0.87
AF EGY Egypt 102334404 0.43 0.10 0.90 0.75
AF ETH Ethiopia 114963588 0.22 0.24 0.51 0.41
AS CHN China 1439323776 0.61 0.01 0.98 0.95
AS IND India 1380004385 0.35 0.22 0.87 0.70
AS IDN Indonesia 273523615 0.57 0.10 0.93 0.89
EU DEU Germany 83783942 0.77 0.01 0.99 0.99
EU FRA France 65273511 0.82 0.01 0.99 0.99
AM USA UnitedStates 331002651 0.83 0.11 0.96 0.95
AM BRA Brazil 212559417 0.87 0.09 0.94 0.95
;
run;
