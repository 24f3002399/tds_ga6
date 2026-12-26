% Instance: FG-FD0A86D548
% Meridian Logistics -- Night Shift Assignment (Reconciled Brief: Sections A-G)

enum JOB = {J1, J2, J3, J4, J5, J6, J7, J8, J9, J10, J11, J12, J13, J14, J15, J16, J17, J18};
enum LINE = {M1, M2, M3, M4, M5, M6};

array[JOB, LINE] of int: cost = [|
   9,  1,  7, 13,  9, 12 | % J1
   2,  7,  9,  7, 13, 10 | % J2
   7,  1,  9, 12, 12,  9 | % J3
   3, 12,  8, 13,  9,  8 | % J4
  11, 13,  8,  9,  8,  3 | % J5
  11,  1,  2, 12, 12, 12 | % J6
   8, 11,  8,  8,  3, 11 | % J7
   1,  8,  8, 10, 12,  8 | % J8
  10,  1, 11, 13,  9,  9 | % J9
  12,  7,  7,  8, 13,  1 | % J10
  11, 12, 13, 10,  2, 12 | % J11
  11, 12,  9,  3,  8,  8 | % J12
  13,  9,  1,  7, 11,  7 | % J13
  12,  9, 10,  2, 13,  7 | % J14
  11, 11,  1, 13, 13, 12 | % J15
  11,  1, 10,  7,  9,  7 | % J16
  12, 10, 11,  9,  3, 10 | % J17
   9, 11, 12,  3, 11, 10 | % J18
|];

array[JOB] of var LINE: assign;

% Section A: Line capacity (at most 4 jobs per line)
constraint forall(m in LINE)(sum(j in JOB)(bool2int(assign[j] == m)) <= 4);

% Section E2: Audit staffing (M1 runs exactly 3 jobs)
constraint sum(j in JOB)(bool2int(assign[j] == M1)) == 3;

% Section B & Section G: Reconciled clearances (Section G waives Section F bar on J3/M2)
constraint assign[J1]  in {M2, M3, M4, M6};
constraint assign[J2]  in {M1, M5};
constraint assign[J3]  in {M1, M2};
constraint assign[J4]  in {M1, M2, M3, M5};
constraint assign[J5]  in {M1, M6};
constraint assign[J6]  in {M2, M3};
constraint assign[J7]  in {M2, M3, M5, M6};
constraint assign[J8]  in {M1, M3};
constraint assign[J9]  in {M1, M2, M3, M6};
constraint assign[J10] in {M3, M6};
constraint assign[J11] in {M4, M5, M6};
constraint assign[J12] in {M4, M5, M6};
constraint assign[J13] in {M1, M3, M5, M6};
constraint assign[J14] in {M1, M3, M4};
constraint assign[J15] in {M1, M3, M6};
constraint assign[J16] in {M1, M2};
constraint assign[J17] in {M1, M2, M3, M5};
constraint assign[J18] in {M1, M3, M4, M6};

% Section C: Separations
constraint assign[J12] != assign[J16];
constraint assign[J16] != assign[J7];
constraint assign[J11] != assign[J16];
constraint assign[J13] != assign[J7];
constraint assign[J1]  != assign[J7];

% Section D: Tier precedence (lower tier number = higher priority)
constraint assign[J2] < assign[J3];
constraint assign[J3] < assign[J11];
constraint assign[J1] < assign[J10];
constraint assign[J4] < assign[J3];

var int: total_cost = sum(j in JOB)(cost[j, assign[j]]);
solve minimize total_cost;
