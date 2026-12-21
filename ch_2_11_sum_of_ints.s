#########################################################################
#   Program Name: Sum of Integers
#   Programmer:
#   Date last modified:
#########################################################################
# Functional Description:
# A program to find the sum of the integers from 1 to N, where N is
# a value read in from the keyboard.
#########################################################################
# Psuedocode description of algorithm:
# main:     count << "\n Please input a va lue for N = "
#           cin >> v0
#           if (v0 > 0)
#               { t0 = 0;
#               while (v0 > 0) do
#                   {t0 = t0 + v0;
#                   v0 = v0 - 1}
#               cout << "   The sum of the integers from 1 to N
#                           is ", t0;
#               go to main
#               }
#           else
#               cout << "\n **** Adios Amigo - Have a good day ****"

#########################################################################
# Cross References:
# v0: N
# t0: sum
#########################################################################
        .data
Prompt: .asciiz     "\n  Please input a value for N = "
Result: .asciiz     "The sum of the integers from 1 to N is"
Bye:    .asciiz     "\n **** Adios Amigo - Have a good day ****"
        .globl      main
        .text
main:
        li          $v0, 4              # system call for Print String
        la          $a0, Prompt         # load address of Prompt into $a0
        syscall                         # print the prompt message
        li          $v0, 5              # system call code for Read Integer 
        syscall                         # reads the value of N into $v0
        blez        $v0, end            # branch to end if $v0 <= 0
        li          $t0, 0              # clear register $t0 to 0

loop:
        add         $t0, $t0, $v0       # sum of integers into register $t0
        addi        $v0, $v0, -1        # summing integers in reverse order
        bnez        $v0, loop           # branch to loop if $v0 != 0

        li          $v0, 4              # system call for Print String
        la          $a0, Result         # load address of Result into $a0
        syscall                         # print the string
        
        li          $v0, 1              # system call code for Print Integer
        move        $a0, $t0            # move value t9o be printed to $a0
        syscall                         # print sum of integers
        b           main                # branch to main

end:
        li          $v0, 4              # system call code for Print String
        la          $a0, Bye            # load address of message into $a0
        syscall                         # print the string
        li          $v0, 10             # terminal program run and
        syscall                         # return control to system
    
