#########################################################################
# Functional Description: A main program to test dynamic string
# allocation functions.
# For syscall 9 - we must specify size of dynmaic string
# in bytes, but the number must be a multiple of 4
#########################################################################

            .data                           # Data allocation section
title:      .asciiz     "\n Dynamic Allocation of Memory Exercise\n\n"
str1:       .asciiz     "This is a test"
str2:       .asciiz     "of our string routines."
            .text
main:                                       # Start of code section
            la          $a0, title
            jal         print
            la          $a0, str1
            jal         create
            move        $s1, $v0            # Get pointer to dynamic str1

            la          $a0, str2
            jal         create
            move        $s2, $v0            # Get pointer to dynamic str2
            move        $a0, $s1
            move        $a1, $s2
            jal         append
            move        $a0, v0             # Returned pointer to new string
            jal         print
            li          $v0, 10
            syscall
