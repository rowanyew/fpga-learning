# FPGA Learning

I design digital circuits in Verilog, simulate them in XSim, and verify their behavior on an Artix-7 FPGA.

- Board: ACX720-V3 35T
- FPGA: AMD Artix-7 xc7a35tfgg484-2
- Tools: Vivado 2026.2 and XSim
- Language: Verilog-2001

## Labs

| Design | Files | Verification |
| --- | --- | --- |
| 2-to-1 multiplexer | [RTL](mux2to1/mux2to1.srcs/sources_1/new/mux2to1.v) · [Testbench](mux2to1/mux2to1.srcs/sim_1/new/mux2to1_tb.v) · [XDC](mux2to1/mux2to1.srcs/constrs_1/new/mux2to1.xdc) | All 8 input combinations passed in XSim. Verified on hardware. |
| 3-to-8 one-hot decoder | [RTL](decoder3to8/decoder3to8.srcs/sources_1/new/decoder3to8.v) · [Testbench](decoder3to8/decoder3to8.srcs/sim_1/new/decoder3to8_tb.v) · [XDC](decoder3to8/decoder3to8.srcs/constrs_1/new/decoder3to8.xdc) | All 8 input combinations passed in XSim. Verified on hardware. |

## Project setup

Create a separate Vivado RTL project for each lab and select xc7a35tfgg484-2.

- Add the RTL file to Design Sources.
- Add the testbench to Simulation Sources.
- Add the XDC file to Constraints.

## Behavioral simulation

Set the design and simulation top modules for each lab, then run Behavioral Simulation in XSim.

### 1. 2-to-1 multiplexer

![2-to-1 multiplexer block diagram](mux2to1/doc/mux2to1.drawio.svg)

| Parameter | Value |
| --- | --- |
| Design top | mux2to1 |
| Simulation top | mux2to1_tb |
| Input sequence | {sel, a, b} from 000 to 111 |
| Duration per combination | 20 ns |
| Simulation stop time | 160 ns |

| {sel, a, b} | 000 | 001 | 010 | 011 | 100 | 101 | 110 | 111 |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Expected out | 0 | 0 | 1 | 1 | 0 | 1 | 0 | 1 |

### 2. 3-to-8 one-hot decoder

![3-to-8 one-hot decoder block diagram](decoder3to8/doc/decoder3to8.drawio.svg)

| Parameter | Value |
| --- | --- |
| Design top | decoder3to8 |
| Simulation top | decoder3to8_tb |
| Input sequence | in[2:0] from 000 to 111 |
| Duration per combination | 20 ns |
| Simulation stop time | 160 ns |

| in[2:0] | 000 | 001 | 010 | 011 | 100 | 101 | 110 | 111 |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Expected out (hex) | 01 | 02 | 04 | 08 | 10 | 20 | 40 | 80 |

## Implementation and board checks

Run synthesis and implementation. Open Report Utilization to inspect LUT usage, then generate the bitstream and program the FPGA using Hardware Manager.

- 2-to-1 multiplexer — Set SW0 and SW1 to opposite values. With SW2 = 0, LED0 follows SW0. With SW2 = 1, it follows SW1. Swap the two input values and repeat.
- 3-to-8 one-hot decoder — Set {SW2, SW1, SW0} to 101. Only LED5 should light. Step through input values 0 to 7 and check that only the LED with the matching index lights up.

## LUT utilization

| Top module | Logical LUT3 cells | Physical LUTs | Slices | Slice registers |
| --- | ---: | ---: | ---: | ---: |
| mux2to1 | 1 | 1 | 1 | 0 |
| decoder3to8 | 8 | 4 | 1 | 0 |

These counts come from Vivado's post-placement utilization reports.