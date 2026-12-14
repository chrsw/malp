Here's an example of how a _nested function call_ is accomplished in MIPS assembly language:

    addiu       $sp,    $sp, -24            # Allocate space on the stack
    sw          $t1,    0($sp)              # First in parameter "A" at Mem[Sp]
    sw          $t2,    4($sp)              # Second in parameter "B" at Mem[Sp+4]
    sw          $t3,    8($sp)              # Third in parameter "C" at Mem[Sp+8]
    sw          $ra,    20($sp)             # Save return address
    jal         JILL                        # Call the function
    lw          $ra,    20($sp)             # Restore return address to main program
    lw          $ra,    12($sp)             # Get first out parameter "D" at Mem[sp+12]
    lw          $ra,    16($sp)             # Get second out parameter "E" at Mem[sp+12]
    addiu       $sp,    $sp, 24             # Deallocate space on the stack

JILL:
    lw          $a0,    0($sp)              # Get first parameter "A" at Mem[Sp]
    lw          $a1,    4($sp)              # Get second in parameter "B" at Mem[Sp+4]
    lw          $a2,    8($sp)              # Get third in parameter "C" at Mem[Sp+8]
    sw          $v0,    12($sp)             # First out parameter "D" at Mem[Sp+12]
    sw          $a1,    4($sp)              # Second out parameter "E" at Mem[Sp+8]
    jr          $ra
