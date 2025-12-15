.data
grid:          .space 81      # 9x9 grid (1 byte per cell, 0 = empty cell)
initial_grid:  .space 81      # Copy of initial grid to know which cells are prefilled
solution_grid: .space 81      # Complete solution grid for checking correct answers
temp_buffer:   .space 8       # Buffer for user input (increased size for "exit")
lives:         .word 12       # Player lives counter

# --- Difficulty Puzzles and Solutions ---

# Easy Sudoku Puzzle
easy_initial_puzzle:
    .byte 0, 7, 1, 9, 2, 0, 0, 4, 3
    .byte 0, 4, 0, 8, 0, 1, 6, 0, 0
    .byte 2, 0, 0, 0, 0, 3, 1, 0, 8
    .byte 5, 0, 0, 7, 3, 4, 0, 6, 1
    .byte 0, 0, 0, 0, 1, 0, 8, 3, 0
    .byte 1, 0, 0, 0, 8, 5, 0, 7, 4
    .byte 9, 1, 0, 3, 0, 2, 0, 8, 0
    .byte 0, 0, 7, 5, 0, 0, 0, 1, 0
    .byte 6, 8, 3, 0, 0, 0, 0, 0, 0

# Solution to the easy puzzle
easy_solution_puzzle:
    .byte 8, 7, 1, 9, 2, 6, 5, 4, 3
    .byte 3, 4, 9, 8, 5, 1, 6, 2, 7
    .byte 2, 5, 6, 4, 7, 3, 1, 9, 8
    .byte 5, 9, 8, 7, 3, 4, 2, 6, 1
    .byte 7, 6, 4, 2, 1, 9, 8, 3, 5
    .byte 1, 3, 2, 6, 8, 5, 9, 7, 4
    .byte 9, 1, 5, 3, 4, 2, 7, 8, 6
    .byte 4, 2, 7, 5, 6, 8, 3, 1, 9
    .byte 6, 8, 3, 1, 9, 7, 4, 5, 2

# Medium Sudoku Puzzle
medium_initial_puzzle:
    .byte 5, 3, 0, 0, 7, 0, 0, 0, 0
    .byte 6, 0, 0, 1, 9, 5, 0, 0, 0
    .byte 0, 9, 8, 0, 0, 0, 0, 6, 0
    .byte 8, 0, 0, 0, 6, 0, 0, 0, 3
    .byte 4, 0, 0, 8, 0, 3, 0, 0, 1
    .byte 7, 0, 0, 0, 2, 0, 0, 0, 6
    .byte 0, 6, 0, 0, 0, 0, 2, 8, 0
    .byte 0, 0, 0, 4, 1, 9, 0, 0, 5
    .byte 0, 0, 0, 0, 8, 0, 0, 7, 9

# Solution to the medium puzzle
medium_solution_puzzle:
    .byte 5, 3, 4, 6, 7, 8, 9, 1, 2
    .byte 6, 7, 2, 1, 9, 5, 3, 4, 8
    .byte 1, 9, 8, 3, 4, 2, 5, 6, 7
    .byte 8, 5, 9, 7, 6, 1, 4, 2, 3
    .byte 4, 2, 6, 8, 5, 3, 7, 9, 1
    .byte 7, 1, 3, 9, 2, 4, 8, 5, 6
    .byte 9, 6, 1, 5, 3, 7, 2, 8, 4
    .byte 2, 8, 7, 4, 1, 9, 6, 3, 5
    .byte 3, 4, 5, 2, 8, 6, 1, 7, 9

# Hard Sudoku Puzzle
hard_initial_puzzle:
    .byte 0, 0, 0, 0, 6, 0, 0, 0, 5
    .byte 3, 5, 0, 0, 0, 0, 1, 0, 7
    .byte 9, 0, 4, 0, 0, 1, 8, 0, 0
    .byte 0, 0, 0, 4, 0, 5, 0, 0, 8
    .byte 0, 4, 0, 0, 0, 0, 9, 0, 0
    .byte 7, 0, 5, 6, 8, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 7, 0, 0, 3, 9
    .byte 2, 7, 9, 5, 0, 3, 0, 8, 1
    .byte 5, 8, 0, 1, 9, 6, 0, 4, 2

# Solution to the hard puzzle
hard_solution_puzzle:
    .byte 1, 2, 7, 3, 6, 8, 4, 9, 5
    .byte 3, 5, 8, 9, 2, 4, 1, 6, 7
    .byte 9, 6, 4, 7, 5, 1, 8, 2, 3
    .byte 6, 9, 2, 4, 1, 5, 3, 7, 8
    .byte 8, 4, 1, 2, 3, 7, 9, 5, 6
    .byte 7, 3, 5, 6, 8, 9, 2, 1, 4
    .byte 4, 1, 6, 8, 7, 2, 5, 3, 9
    .byte 2, 7, 9, 5, 4, 3, 6, 8, 1
    .byte 5, 8, 3, 1, 9, 6, 7, 4, 2


# all Messages/strings to be pritned
difficulty_prompt: .string "\nSelect Difficulty (E=Easy, M=Medium, H=Hard): "
invalid_difficulty_msg: .string "\nInvalid selection. Please type E, M, or H.\n"
welcome_msg:   .string "\n=== SUDOKU GAME ===\n"
prompt_msg:    .string "\nEnter move (RowColumn-Number, e.g. A51 or type 'exit' to quit): "
invalid_fmt:   .string "\nInvalid format! Use RowColNum (e.g. A51) or 'exit'. Check input length.\n"
invalid_range: .string "\nInvalid character range! Row A-I, Col 1-9, Num 1-9.\n"
prefilled_err: .string "\nCannot modify a pre-filled cell!\n"
already_filled_err: .string "\nCell is already filled!\n"
incorrect_num: .string "\nIncorrect number for this cell! Try again.\n"
win_msg:       .string "\nCongratulations! You've solved the Sudoku puzzle!\n"
game_over_msg: .string "\nGame Over! You ran out of lives.\n"
lives_msg:     .string "\nLives remaining: "
exit_msg:      .string "\nExiting game.\n"
exit_cmd:      .string "exit"   # String to compare against for exit command
row_labels:    .string "   1 2 3 | 4 5 6 | 7 8 9 \n"
row_sep:       .string "  ------+-------+------\n"


.text
main:
    # Save ra and s registers used for puzzle pointers
    addi sp, sp, -12
    sw ra, 0(sp)
    sw s0, 4(sp) # Will hold selected initial puzzle address
    sw s1, 8(sp) # Will hold selected solution puzzle address

difficulty_selection_loop:
    # Prompt for difficulty
    la a0, difficulty_prompt
    li a7, 4
    ecall

    # Read a single character
    li a7, 12
    ecall
    # a0 now holds the character ASCII value

    # Check input
    li t0, 'E'
    beq a0, t0, select_easy
    li t0, 'e'
    beq a0, t0, select_easy

    li t0, 'M'
    beq a0, t0, select_medium
    li t0, 'm'
    beq a0, t0, select_medium

    li t0, 'H'
    beq a0, t0, select_hard
    li t0, 'h'
    beq a0, t0, select_hard

    # Invalid input
    la a0, invalid_difficulty_msg
    li a7, 4
    ecall
    j difficulty_selection_loop

select_easy:
    la s0, easy_initial_puzzle
    la s1, easy_solution_puzzle
    j difficulty_selected

select_medium:
    la s0, medium_initial_puzzle
    la s1, medium_solution_puzzle
    j difficulty_selected

select_hard:
    la s0, hard_initial_puzzle
    la s1, hard_solution_puzzle
    # Fall through to difficulty_selected

difficulty_selected:
    # s0 holds initial puzzle address, s1 holds solution address

    # Initialize the game using selected difficulty
    mv a0, s0 # Pass initial puzzle address
    mv a1, s1 # Pass solution puzzle address
    jal ra, initialize_game

    # Display welcome message
    la a0, welcome_msg
    li a7, 4
    ecall

    # Display initial grid
    jal ra, display_grid

    # Main game loop
game_loop:
    # Display current lives
    la a0, lives_msg
    li a7, 4
    ecall
    la t0, lives
    lw a0, 0(t0)
    li a7, 1
    ecall

    # Ask for user input
    la a0, prompt_msg
    li a7, 4
    ecall

    # Read user input (string)
    li a7, 8
    la a0, temp_buffer
    li a1, 8     # Max 8 chars (to accommodate "exit\n\0")
    ecall

    # Check for exit command
    la t0, temp_buffer # User input
    la t1, exit_cmd    # "exit" string
    li t2, 0           # Index/Counter

check_exit_loop:
    lb t3, 0(t0)       # Load char from user input
    lb t4, 0(t1)       # Load char from "exit"
    beq t3, t4, check_exit_match # If chars match, continue check
    j process_normally # Chars don't match, not "exit"

check_exit_match:
    beqz t4, exit_command_found # If "exit" char is null, we matched the whole word
    li t5, '\n'
    beq t3, t5, exit_command_found # User might have pressed enter after exit
    addi t0, t0, 1
    addi t1, t1, 1
    addi t2, t2, 1
    li t5, 4
    blt t2, t5, check_exit_loop
    j exit_command_found

exit_command_found:
    la a0, exit_msg
    li a7, 4
    ecall
    j exit_program

process_normally:
    jal ra, process_input
    beqz a0, game_loop # Loop if input invalid/incorrect

    # Input was valid and correct
    jal ra, update_grid
    jal ra, display_grid
    jal ra, check_win
    beq a0, zero, game_loop # Loop if not won

    # Game won
    la a0, win_msg
    li a7, 4
    ecall

exit_program:
    # Restore registers
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    addi sp, sp, 12
    # Exit program
    li a7, 10
    ecall


# Initialize game by copying the selected puzzle to the grid
# Expects: a0 = address of initial puzzle data
#          a1 = address of solution puzzle data

initialize_game:
    # No need to save ra here as we don't call other functions
    # We assume caller saved necessary registers if needed

    # Copy initial puzzle to grid and initial_grid
    mv t0, a0       # Use address passed in a0 as source
    la t1, grid
    la t2, initial_grid
    li t3, 81      # 9x9 = 81 cells
init_loop:
    lb t4, 0(t0)     # Load byte from selected initial_puzzle
    sb t4, 0(t1)     # Store to grid
    sb t4, 0(t2)     # Store to initial_grid
    addi t0, t0, 1
    addi t1, t1, 1
    addi t2, t2, 1
    addi t3, t3, -1
    bnez t3, init_loop

    # Copy solution puzzle to solution_grid
    mv t0, a1       # Use address passed in a1 as source
    la t1, solution_grid
    li t3, 81      # 9x9 = 81 cells
solution_init_loop:
    lb t4, 0(t0)     # Load byte from selected solution_puzzle
    sb t4, 0(t1)     # Store to solution_grid
    addi t0, t0, 1
    addi t1, t1, 1
    addi t3, t3, -1
    bnez t3, solution_init_loop

    ret # Return to caller (main)


# Display the Sudoku grid 

display_grid:
    addi sp, sp, -24
    sw ra, 0(sp)
    sw s0, 4(sp)  # row
    sw s1, 8(sp)  # col
    sw s2, 12(sp) # temp index/rem
    sw s3, 16(sp) # temp grid value
    sw s4, 20(sp) # temp rem

    la a0, row_labels
    li a7, 4
    ecall
    li s0, 0 # row = 0
row_loop:
    li t0, 3
    rem s2, s0, t0
    bnez s2, skip_sep
    beqz s0, skip_sep
    la a0, row_sep
    li a7, 4
    ecall
skip_sep:
    li t0, 'A'
    add a0, t0, s0
    li a7, 11
    ecall
    li a0, ' '
    li a7, 11
    ecall
    li s1, 0 # col = 0
col_loop:
    li t0, 9
    mul s2, s0, t0
    add s2, s2, s1 # index = row*9 + col
    la t1, grid
    add t1, t1, s2
    lb s3, 0(t1) # grid value

    li t0, 3
    rem s4, s1, t0
    bnez s4, skip_col_sep
    beqz s1, skip_col_sep # Don't print | before col 0
    li a0, ' '
    li a7, 11
    ecall
    li a0, '|'
    li a7, 11
    ecall
    li a0, ' '
    li a7, 11
    ecall
    j after_col_sep
skip_col_sep:
    li a0, ' '
    li a7, 11
    ecall
after_col_sep:
    beqz s3, print_empty
    mv a0, s3
    li a7, 1
    ecall
    j after_print
print_empty:
    li a0, '.'
    li a7, 11
    ecall
after_print:
    addi s1, s1, 1
    li t0, 9
    bne s1, t0, col_loop # Next col
    li a0, '\n'
    li a7, 11
    ecall
    addi s0, s0, 1
    li t0, 9
    bne s0, t0, row_loop # Next row
    li a0, '\n'
    li a7, 11
    ecall

    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    addi sp, sp, 24
    ret


# Process input from user 

process_input:
    addi sp, sp, -16
    sw ra, 0(sp)
    sw s0, 4(sp)  # row idx
    sw s1, 8(sp)  # col idx
    sw s2, 12(sp) # number value

    la t0, temp_buffer

    # Check input length (4th char should be newline or null)
    lb t1, 3(t0)
    li t2, '\n'
    beq t1, t2, length_ok
    beqz t1, length_ok
    j invalid_input_fmt

length_ok:
    # Parse Row (A-I -> 0-8)
    lb t1, 0(t0)
    beqz t1, invalid_input_fmt
    li t2, '\n'
    beq t1, t2, invalid_input_fmt
    li t2, 'a'
    blt t1, t2, not_lowercase_row
    li t2, 'z'
    bgt t1, t2, not_lowercase_row
    li t3, 32
    sub t1, t1, t3
not_lowercase_row:
    li t2, 'A'
    blt t1, t2, invalid_input_range
    li t2, 'I'
    bgt t1, t2, invalid_input_range
    li t2, 'A'
    sub s0, t1, t2

    # Parse Column (1-9 -> 0-8)
    lb t1, 1(t0)
    li t2, '1'
    blt t1, t2, invalid_input_range
    li t2, '9'
    bgt t1, t2, invalid_input_range
    li t2, '1'
    sub s1, t1, t2

    # Parse Number (1-9 -> 1-9)
    lb t1, 2(t0)
    li t2, '1'
    blt t1, t2, invalid_input_range
    li t2, '9'
    bgt t1, t2, invalid_input_range
    li t2, '0'
    sub s2, t1, t2

    # Calculate index: t0 = row*9 + col
    li t0, 9
    mul t0, s0, t0
    add t0, t0, s1

    # 1. Check if cell is pre-filled (from initial_grid)
    la t1, initial_grid
    add t1, t1, t0
    lb t2, 0(t1)
    bnez t2, prefilled_cell # Jump if initial value wasn't 0

    # 2. Check if cell is already filled by user (in current grid)
    la t1, grid
    add t1, t1, t0
    lb t2, 0(t1)
    bnez t2, already_filled_cell # Jump if current value isn't 0

    # --- Cell is currently empty and not pre-filled ---

    # 3. Check if user's number matches the solution
    la t1, solution_grid
    add t1, t1, t0
    lb t2, 0(t1) # t2 = correct number from solution
    bne t2, s2, incorrect_number # Jump if user's number (s2) is wrong

    # --- All checks passed: Input is valid and correct for an empty cell ---
    la t0, temp_buffer
    sb s0, 0(t0) # Store row index for update_grid
    sb s1, 1(t0) # Store col index for update_grid
    sb s2, 2(t0) # Store number value for update_grid
    li a0, 1      # Return valid (1)
    j process_input_end

invalid_input_fmt:
    la a0, invalid_fmt
    li a7, 4
    ecall
    li a0, 0
    j process_input_end

invalid_input_range:
    la a0, invalid_range
    li a7, 4
    ecall
    li a0, 0
    j process_input_end

prefilled_cell:
    la a0, prefilled_err
    li a7, 4
    ecall
    jal ra, display_grid
    li a0, 0
    j process_input_end

already_filled_cell:
    la a0, already_filled_err
    li a7, 4
    ecall
    jal ra, display_grid
    li a0, 0
    j process_input_end

incorrect_number:
    la t0, lives
    lw t1, 0(t0)
    addi t1, t1, -1
    sw t1, 0(t0)
    blez t1, game_over
    la a0, incorrect_num
    li a7, 4
    ecall
    jal ra, display_grid
    li a0, 0
    j process_input_end

game_over:
    la a0, game_over_msg
    li a7, 4
    ecall
    li a7, 10
    ecall
    li a0, 0
    j process_input_end


process_input_end:
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    addi sp, sp, 16
    ret


# Update grid with new value 
update_grid:
    addi sp, sp, -4
    sw ra, 0(sp)
    la t0, temp_buffer
    lb t1, 0(t0)
    lb t2, 1(t0)
    lb t3, 2(t0)
    li t0, 9
    mul t0, t1, t0
    add t0, t0, t2
    la t1, grid
    add t1, t1, t0
    sb t3, 0(t1)
    lw ra, 0(sp)
    addi sp, sp, 4
    ret


# Check if game is won

check_win:
    addi sp, sp, -4
    sw ra, 0(sp)
    la t0, grid
    li t1, 0
win_check_loop:
    lb t2, 0(t0)
    beqz t2, not_won
    addi t0, t0, 1
    addi t1, t1, 1
    li t2, 81
    bne t1, t2, win_check_loop
    li a0, 1
    j win_check_done
not_won:
    li a0, 0
win_check_done:
    lw ra, 0(sp)
    addi sp, sp, 4
    ret