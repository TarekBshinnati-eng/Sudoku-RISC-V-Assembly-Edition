# Sudoku - RISC-V Assembly Edition

A fully functional Sudoku puzzle game implemented in RISC-V Assembly language, developed as a project for EECE 321 (Computer Architecture).

## Course Information

- **Course:** EECE 321 - Computer Architecture
- **Authors:** Tarek Bshinnati, Soheil Haroun, Lana El Rajab
- **Project:** Sudoku Puzzle Game in RISC-V Assembly

## Features

- **Multiple Difficulty Levels:** Choose from Easy, Medium, or Hard puzzles
- **Lives System:** Start with 12 lives; lose one for each incorrect answer
- **Input Validation:** Comprehensive validation for all user inputs
- **Smart Grid Display:** Formatted 9x9 grid with visual separators
- **Pre-filled Cell Protection:** Prevents modification of original puzzle cells
- **Duplicate Entry Prevention:** Warns when trying to fill already-filled cells
- **Win/Loss Detection:** Automatic game state checking
- **Exit Anytime:** Type 'exit' to quit the game at any prompt

## How to Run

### Prerequisites
- RARS (RISC-V Assembler and Runtime Simulator) or similar RISC-V simulator
- Alternatively, any RISC-V assembler that supports RV32I instruction set

### Steps
1. Open your RISC-V simulator (e.g., RARS)
2. Load the file `src/sudoku.asm`
3. Assemble the program
4. Run the program

## How to Play

1. **Select Difficulty:**
   - Press `E` for Easy
   - Press `M` for Medium
   - Press `H` for Hard

2. **Input Format:** `RowColumnNumber`
   - **Row:** Letter A-I (A=row 1, I=row 9)
   - **Column:** Number 1-9
   - **Value:** Number 1-9
   - **Example:** `A51` places 1 in row A, column 5

3. **Special Commands:**
   - Type `exit` to quit the game at any time

4. **Game Rules:**
   - Each row must contain digits 1-9 without repetition
   - Each column must contain digits 1-9 without repetition
   - Each 3x3 box must contain digits 1-9 without repetition
   - You start with 12 lives
   - Wrong answers reduce your lives by 1
   - Fill all empty cells correctly to win!

## Project Structure

```
Sudoku-RISC-V-Assembly-Edition/
├── src/
│   └── sudoku.asm              # Main assembly source code
├── docs/
│   └── project_report.pdf      # Detailed project documentation
├── screenshots/
│   ├── exiting from the game.png
│   ├── loosing the game.png
│   ├── putting a wrong answer in a cell.png
│   ├── putting more invalid inputs.png
│   ├── trying correct numbers in their corresponding cells.png
│   ├── trying the diffculty option and putting an invalid input.png
│   └── winning the game.png
└── README.md                   # This file
```

## Technical Implementation

### Memory Organization
- **Grid Storage:** 81 bytes (9x9 grid, 1 byte per cell)
- **Initial Grid:** 81 bytes (stores original puzzle)
- **Solution Grid:** 81 bytes (stores correct solution)
- **Lives Counter:** Word-sized memory location

### Key Functions
1. **initialize_game:** Loads selected difficulty puzzle into memory
2. **display_grid:** Renders the formatted Sudoku grid
3. **process_input:** Validates and processes user moves
4. **update_grid:** Updates game state with valid moves
5. **check_win:** Determines if puzzle is solved

### Data Structures
- Three pre-defined puzzles for each difficulty level
- Corresponding solution grids for answer verification
- User input buffer for command parsing

## Game Screenshots

The `screenshots/` directory contains visual demonstrations of:
- Difficulty selection with invalid input handling
- Correct number placement
- Invalid input error messages
- Wrong answer penalties
- Winning the game
- Losing the game
- Exiting the game

## Implementation Details

- **Instruction Set:** RV32I (32-bit RISC-V Integer)
- **System Calls:** Uses RISC-V environment calls (ecall) for I/O
- **Input Method:** String-based input parsing
- **Grid Representation:** Row-major order (1D array of 81 bytes)
- **Validation Layers:**
  1. Format validation (3-character input)
  2. Range validation (A-I, 1-9)
  3. Pre-filled cell check
  4. Already-filled cell check
  5. Correctness verification against solution

## Error Handling

The game handles various error conditions:
- Invalid input format
- Out-of-range characters
- Attempts to modify pre-filled cells
- Attempts to modify already-filled cells
- Incorrect number placement (with life penalty)
- Invalid difficulty selection

## Learning Outcomes

This project demonstrates:
- Low-level memory management
- String parsing and manipulation in assembly
- Control flow and branching logic
- Subroutine design and stack management
- User interface implementation at the assembly level
- Game state management

## License

This is an educational project developed for EECE 321. Feel free to use it for learning purposes.

## Acknowledgments

Developed as part of the Computer Architecture course curriculum to demonstrate practical application of RISC-V assembly programming concepts.
