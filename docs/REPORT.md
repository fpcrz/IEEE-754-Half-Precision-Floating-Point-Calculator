# Term Project — Short Report

**Course:** CSE 3341 / CSE 5357 — Fall 2026  
**Project:** IEEE 754 Half-Precision Floating-Point Adder  
**Student name:** Fredy Pena-Cruz  
**Student ID / NetID:** 1001937827

## 1. Project summary

This project implements a 16-bit IEEE 754 half-precision floating-point adder calculator in SystemVerilog on the DE10-Lite. The system accepts two 16-bit hexadecimal operands entered with the HexBoard keypad, stores each operand into dedicated registers using the `loadA` and `loadB` control keys. The floating-point sum is calculated and displayed when the `loadSum` key is pressed. The 16-bit half-precision sum is then displayed onto a multiplexed seven-segment display.

## 2. Architecture / organization diagram

![Top-Level Calculator RTL Block Diagram](./floating_point_adder_calc_rtl.png)

![Floating Point Adder RTL Diagram](./floating_point_adder_rtl.png)

## 3. Testing and results

The floating_point_adder module was verified using a verilog testbench in Questa across six tests.
Every single decimal number was converted to IEEE 754 half-precision format in hexadecimal. These inputs are fed into the DUT and the resuslt is compared to the expected output.
If the result from the DUT matches the expected output, then the test case passes. If it doesn't match then a fail error message is displayed along with the failure timestamp.
All six test cases passed during testing. 

| Test case | Simulation result | Hardware result |
| --- | --- | --- |
| 3.75 + 5.125 | 0x4870 | 0x4870 |
| 9.5 + 0.5625 | 0x4908 | 0x4908 |
| 6.25 + 3.375 | 0x48D0 | 0x48D0 |
| 15.5 + 1.125 | 0x4C28 | 0x4C28 |
| 7.75 + 2.35 | 0x490C | 0x490C |
| 1000 + 1049 | 0x6800 | 0x6800 |

## 4. Evidence

[Link the screenshots/photos stored in `screenshots/` that support your results.]
![Floating Point Adder Waveform Results](../Screenshots/floating_point_adder_tb_waveform.png)

## 5. Brief conclusion

My implementation of the 16-bit IEEE 754 half-precision floating point adder calculator met all the design requirements and passed all six simulation test cases.
