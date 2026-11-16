################ Example Main Program Header #################
# Program       : Fibonacci       Programmer : chrsw
# Due Date      : mm dd yyyy        Course: N/A
# Last Modified : month day hour: minute
##############################################################
# Write a function FIB(N,&array) to store the first N elements
# of the Fibonacci sequence into an array in memory. The value
# N is passed in $a0, and the address of the array is passed in
# register $a1. The first few numbers of the Fibonacci sequence
# are 1,1,2,3,5,8. 
##############################################################
#   Register Usage in Main:
#       $a0:    The value for N, the number of Fibonacci
#               sequence numbers to generate.
#       $a1:    Contains the address of the array where the
#               Fibonacci numbers will be stored.
##############################################################
#   Main will print all the values of the array
#
##############################################################

        .data
msg1:   .asciiz     "\n The first 10 of the Fibonacci sequence = "
array:  .space      40
        .globl      main
        .text
main:
        li      $v0, 4      # system call for Print String
        la      $a0, msg1   # load address of msg1 into $a0
        syscall             # print the string

        la      $a0, chico  # Initialize address Parameter
        li      $a1, 10     # Initialize length Parameter
        jal     Sum         # Call Sum function

        move    $a0, $v0    # Sum of returned in $v0
        li      $v0, 1      # system call code for Print Integer
        syscall

        li      $v0, 10     # terminate program run and
        syscall



#################### FIB Function Header #####################
# Function Name: FIB(N, &array)
# Last Modified: month day hour: minute
##############################################################
#   Functional Description:
#   This function will find the first N values in the
#   Fibonacci sequence 
##############################################################
#
#   "N" is the number of Fibonacci numbers to generate, in $a0.
#   "&array" is the address of an array passed to the function
#    in $a1.
#
##############################################################
#   Example calling sequence:
#       la      $a0, FIB
#       li      $a1, &array
#       jal     FIB
#
##############################################################
#   Register Usage in Function:
#   a0 = Number of Fib numbers to calculate
#   a1 = Address of where to store the Fib numbers
##############################################################
#   Fibonacci sequence formula
#   FIB(N) = FIB(N-1) + FIB(N-2)
#   Basically the next term in the Fibonacci sequence is the
#   sum of the two previous sums.
#   Algorithmic Description in Pseudocode:
#   a0 = N;
#   a1 = &array;
#   a2 = 0;
#   while( a2 < 10) do
#   {
#       a2 = a2 + 1;
#       array(a2) = array(a2-1) + array(a2-2);
#   }
#   Return
##############################################################
FIB:    li      $v0, 0          # Initialize v0 to zero
Loop:
        blez    $a0, Return     # If (a1 <= 0) branch to Return
        addi    $a1, $a1, -1    # Decrement loop count
        lw      $t0, 0($a0)     # Get a value from the array
        addi    $a0, $a0, 4     # Increment array pointer to next word
        add     $v0, $v0, $t0   # Add to sum
        b       Loop
Return: jr      $ra             # Return

