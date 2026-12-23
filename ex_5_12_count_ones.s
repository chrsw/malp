#########################################################################
# Exercise 5.12  Write a function that accepts a binary value in $a0
# and returns the count of the number of ones in that value in $a0.
#########################################################################
# This a complete program rather than a single function, but can be
# turned into a single function with a main wrapper.
# The number to processed is passed into the main program in $v0.
# The number of ones is stored in $a0.
#########################################################################

#########################################################################
# Pseudocode:
# Get a number N
# Run 32 times:
# Test to see if LSB is one or zero.
# If one, add one to the 1's counter
# Shift all bits to the right
# Repeat
#########################################################################
        .data
prompt: .asciiz "\n   Input a value: "
ones:   .asciiz "\n   The number of 1s is: "
bye:    .asciiz "\n   Bye"
        .globl  main
        .text
main:
        li      $t2, 0          # 1's counter
        li      $t4, 0          # shift position
        li      $v0, 4          # system call code for Print String
        la      $a0, prompt     # load address of prompt int $a0
        syscall                 # print the prompt message
        li      $v0, 5          # system call code for Read Integer
        syscall                 # reads the value in $v0
        li      $t3, 32         # 32-bit values will have their bits counted
loop:
        li      $t0, 0          # for a copy of the input
        add     $t0, $t0, $v0
        srlv    $t0, $t0, $t4   # shift the next position in to LSB
        addi    $t4, $t4, 1
        li      $t1, 1          # the mask to test for zero
        and     $t1, $v0, $t0   # keep the LSB only
        addi    $t3, $t3, -1
        bltz    $t3, end
        beqz    $t1, found0     # branch to end if $v0 equals 0
found1:
        addi    $t2, $t2, 1
        b       loop 
found0:
        b       loop
end:    
        li      $v0, 4          # system call code for Print String
        la      $a0, ones       # load address of message into $a0
        syscall
        li      $v0, 1          # print number of ones
        move    $a0, $t2
        syscall
        li      $v0, 4          # system call code for Print String
        la      $a0, bye        # load address of message into $a0
        syscall                 # print the string
        li      $v0, 10         # terminal program run and
        syscall                 # return control to system
        
