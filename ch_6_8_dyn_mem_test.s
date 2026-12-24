#########################################################################
# Functional Description: A main program to test dynamic string
# allocation functions.
# For syscall 9 - we must specify size of dynamic string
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
            move        $a0, $v0            # Returned pointer to new string
            jal         print
            li          $v0, 10
            syscall

#########################################################################
# Functional Description: Create ($v0, $a0)
# Involved a nested call to `length`,
# $v0:points to a dynamically allocated string
# $a0:points to the source string that fills the dynamically allocated
# string
#########################################################################
create:
            addi        $sp, $sp, -8        # Allocate space
            sw          $ra, 0($sp)
            sw          $a0, 4($sp)         # Save source pointer
            jal         length
            addi        $a0, $v0, 1         # $a0 = length N + 1
            addi        $a0, $a0, 4
            srl         $a0, $a0, 2
            sll         $a0, $a0, 2
            li          $v0, 9
            syscall                         # $v0 now points to string with
                                            # space for N+1 characters
            move        $t0, $v0            # t0 gets copy of destination
                                            # pointer
            lw          $t1, 4($sp)         # Get source pointer
createloop:
            lb          $t9, 0($t1)         # Transfer character
            sb          $t9, 0($t0)
            addi        $t1, $t1, 1         # Increment temp pointers
            addi        $t0, $t0, 1
            bnez        $t9, createloop
            lw          $ra, 0($sp)
            lw          $a0, 4($sp)         # Save source pointer
            addi        $sp, $sp, 8         # Deallocate space
            jr          $ra
 
#########################################################################
# Functional Description: Length ($v0, $a0) returns a value in $v0
# corresponding to the length of the string pointed to by $a0.
# Length does not include null at the end of string.
#########################################################################
length:
            li          $v0, -1
            move        $t1, $a0
lengthloop:
            lb          $t0, 0($t1)
            addi        $t1, $t1, 1
            addi        $v0, $v0, 1
            bnez        $t0, lengthloop
            jr          $ra

#########################################################################
# Functional Description: Append ($v0, $a0, $a1)
# Involved a nested call to `length`. Must save $a0, $a1, & $ra
# $a0: points to the first source string
# $a1: points to the second source string
# $v0: points to a dynamically allocated string containing above two
# strings concatenated
#########################################################################
append:
            addi        $sp, $sp, -16       # Allocate space
            sw          $ra, 0($sp)
            sw          $a0, 4($sp)         # source1 pointer
            sw          $a1, 8($sp)         # source2 pointer
            jal         length
            addi        $t3, $v0, 1         # $t3 = length first string + 1
            sw          $t3, 12($sp)        # Save on stack
            lw          $a0, 8($sp)
            jal         length              # Get length of second string
            lw          $t3, 12($sp)        # Get length of first string + 1
            add         $a0, $v0, $t3       # a0 is length of both strings + 1
            addi        $a0, $a0, 4
            srl         $a0, $a0, 2
            sll         $a0, $a0, 2
            li          $v0, 9
            syscall                         # $v0 now points to a string with
                                            # space for both strings
            move        $t3, $v0            # $t3 is temp pointer to
                                            # destination
            lw          $t1, 4($sp)         # Get source 1 pointer
 xferfirst:
            lb          $t9, 0($t1)         # Transfer character
            sb          $t9, 0($t3)
            addi        $t1, $t1, 1         # Increment temp pointers
            addi        $t3, $t3, 1
            bnez        $t9, xferfirst
            addi        $t3, $t3, -1        # To write over null character
            lw          $t2, 8($sp)         # Pointer to second string
 xfersecond:
            lb          $t9, 0($t2)         # Transfer character
            sb          $t9, 0($t3)
            addi        $t2, $t2, 1         # Increment temp pointers
            addi        $t3, $t3, 1
            bnez        $t9, xfersecond
            lw          $ra, 0($sp)         
            addi        $sp, $sp, 16        # Deallocate space
            jr          $ra

#########################################################################
# Functional Description: Print ($a0) Prints string pointed to by $a0
#########################################################################
print:
            li          $v0, 4
            syscall
            jr          $ra

