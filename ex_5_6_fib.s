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
#   Use the simulator to find the values of the resulting
#   array.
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

        la      $a1, array  # Initialize address Parameter
        li      $a0, 10     # Initialize length Parameter
        jal     FIB         # Call Sum function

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
#       li      $a0, 10
#       la      $a1, array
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
#   a1(0) = 1;
#   a1(1) = 1;
#   Start calculations with a1(2) = a1(1) + a1(0)
#   a0 = N;
#   a1 = &array;
#   a2 = 0;
#   while( a2 < a1) do
#   {
#       a2 = a2 + 1;
#       array(a2) = array(a2-1) + array(a2-2);
#   }
#   Return
##############################################################
FIB:    li      $t0, 1          # Initialize Fibonacci sequence
        sb      $a1, $t0
        addi    $a1, $a1, 1
        sb      $a1, $t0
        xor     $t0, $t0, $t0
        move    $t1, a0
Loop:
        blez    $a0, Return     # If (a1 <= 0) branch to Return
        add     $t0, $t0, -1($a1)
        add     $t0, $t0, -2($a1)
        sb      $a1, $t0
        addi    $a1, $a1, 1    # Decrement loop count
        b       Loop
Return: jr      $ra             # Return

