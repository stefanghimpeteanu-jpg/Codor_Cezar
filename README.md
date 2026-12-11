# Codor Hardware Cezar pe 8 biți (SystemVerilog / FPGA)

Circuit digital RTL proiectat și verificat în SystemVerilog care implementează algoritmul de criptare Cezar pe 8 biți, realizând deplasarea caracterelor ASCII cu verificare de depășire a intervalului alfabetic.

## Ierarhia Modulelor

- top.sv — Modulul principal care conectează blocul de preprocesare, unitățile aritmetice și logica de selecție.
- preprocesare.sv — Modul de pregătire și validare a datelor de intrare înainte de aplicarea deplasării.
- sum_8b.sv — Sumator pe 8 biți utilizat pentru deplasarea caracterelor cu cheia de criptare.
- sub_8b.sv — Scăzător pe 8 biți pentru ajustarea valorilor care depășesc limita superioară a alfabetului.
- comp_greater.sv — Comparator de magnitudine care detectează depășirea intervalului de caractere valide.
- mux2_8b.sv — Multiplexor 2-la-1 pe 8 biți pentru selectarea rezultatului final corectat.
- demux2_8b.sv — Demultiplexor 1-la-2 pe 8 biți pentru dirijarea fluxului de date între ramurile de procesare.
- testbench.sv — Modul de simulare pentru verificarea criptării pe diverse caractere și chei de deplasare.

## Tehnologii Utilizate

- Limbaj HDL: SystemVerilog (Design RTL și Verificare)
- Mediu de dezvoltare și simulare: Xilinx Vivado (XSim)
