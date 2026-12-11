# FSM-Based Digital Lock System Using Verilog HDL

**Project Date:** June 2025  
**Domain:** Digital Electronics | RTL Design | Verilog HDL | FSM

## 1. Project Overview

The FSM-Based Digital Lock System is a digital security system designed using Verilog Hardware Description Language (HDL). The system validates a predefined sequence of binary inputs and generates an unlock signal when the correct sequence is entered.

The project uses a Finite State Machine (FSM) to track the sequence of inputs, manage state transitions, and control the locking mechanism.

The design was simulated using Icarus Verilog, and the simulation waveforms were analysed using GTKWave to verify the functionality and correctness of the sequential logic.

## 2. Objectives

- Design a digital lock system using Verilog HDL.
- Implement password validation using a Finite State Machine.
- Understand sequential logic and state transitions.
- Generate an unlock signal for a valid input sequence.
- Handle incorrect input sequences.
- Verify the design using a custom Verilog testbench.
- Analyse simulation waveforms using GTKWave.

## 3. Working Principle

The digital lock operates based on a predefined binary input sequence.

1. **Initialisation:** When reset is activated, the FSM enters its initial locked state.
2. **Input Detection:** The system accepts binary inputs from the user.
3. **Sequence Validation:** Each input is checked against the expected password sequence.
4. **State Transition:** If the input matches, the FSM moves to the next state.
5. **Unlocking:** When the complete sequence is successfully entered, the FSM enters the unlocked state and activates the unlock output.
6. **Incorrect Input:** If an incorrect input is received, the FSM follows the predefined error transition and keeps the system locked.

## 4. Finite State Machine (FSM) Architecture

The design uses an FSM to control the password verification process.

An FSM consists of three main components:

- **State Register:** Stores the current state.
- **Next-State Logic:** Determines the next state based on the current state and input.
- **Output Logic:** Generates the lock or unlock output.

### FSM Operation

The following is an illustrative five-state architecture:

| State | Description |
|---|---|
| S0 | Initial locked state |
| S1 | First input validated |
| S2 | Second input validated |
| S3 | Third input validated |
| S4 | Password validated – Unlocked |

The actual number of states and transitions depend on the implemented password sequence and Verilog design.

## 5. Technologies and Tools Used

| Technology / Tool | Purpose |
|---|---|
| Verilog HDL | RTL design and FSM implementation |
| Icarus Verilog | Compilation and simulation |
| GTKWave | Simulation waveform analysis |
| Verilog Testbench | Functional verification |

## 6. Project Structure

```text
FSM-Based-Digital-Lock/
│
├── lock.v
│   └── Main Verilog design
│
├── testbench.v
│   └── Testbench for functional verification
│
├── lock.vcd
│   └── Simulation waveform output
│
└── README.md
    └── Project documentation
```

*Note: File names above are suggested. Replace them with your actual filenames.*

## 7. Simulation and Verification

The design was simulated using Icarus Verilog with a custom testbench.

The testbench applies different input sequences to verify the behaviour of the digital lock.

### Verification Scenarios

| Test Case | Input Condition | Expected Behaviour |
|---|---|---|
| Reset | Reset activated | FSM returns to initial state |
| Correct password | Valid sequence entered | Unlock signal activated |
| Incorrect password | Invalid sequence entered | System remains locked |
| Partial password | Incomplete sequence | System remains locked |
| Reset after unlocking | Reset activated | System returns to locked state |

### Compilation

Compile the Verilog design and testbench using:

```bash
iverilog -o lock_sim lock.v testbench.v
```

### Run Simulation

Execute the compiled simulation:

```bash
vvp lock_sim
```

### Generate Waveform

Ensure the testbench contains VCD generation commands:

```verilog
$dumpfile("lock.vcd");
$dumpvars(0, testbench);
```

### View Waveform Using GTKWave

```bash
gtkwave lock.vcd
```

The generated waveforms can be analysed to observe:

- Clock transitions.
- Reset behaviour.
- Input sequence.
- FSM state transitions.
- Lock and unlock output signals.

## 8. Key Concepts Learned

- Finite State Machine design and implementation.
- Sequential and combinational logic.
- RTL design using Verilog HDL.
- State encoding and state transitions.
- Clock and reset handling.
- Verilog testbench development.
- Functional verification and simulation.
- Waveform analysis using GTKWave.

## 9. Applications

The concepts implemented in this project can be extended to:

- Electronic door locking systems.
- Password-based access control.
- Digital security systems.
- Restricted-access electronic equipment.
- Embedded security applications.

## 10. Future Enhancements

The basic digital lock system can be enhanced with:

- Keypad-based password entry.
- Password modification functionality.
- LCD or seven-segment display.
- Alarm after multiple incorrect attempts.
- Automatic relocking mechanism.
- FPGA-based hardware implementation.
- Input synchronisation and switch debouncing.

## 11. Conclusion

The FSM-Based Digital Lock System demonstrates the practical application of Finite State Machines in digital circuit design.

The project successfully explores the use of Verilog HDL for implementing sequential logic, validating input sequences, and controlling outputs based on state transitions.

Simulation using Icarus Verilog and waveform analysis using GTKWave provide a method to verify the design's functional behaviour.

This project helped develop practical understanding of RTL design, FSM architecture, Verilog programming, and digital logic verification.

---

**Project Domain:** Digital Design and Verification  
**Language:** Verilog HDL  
**Simulation Tool:** Icarus Verilog  
**Waveform Tool:** GTKWave
