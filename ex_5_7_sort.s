################ Example Main Program Header #################
# Program       : Sort Programmer : chrsw
# Due Date      : mm dd yyyy        Course: N/A
# Last Modified : month day hour: minute
##############################################################
# Write a function that will receive three integer words in
# $a0, $a1 and $a2 and will return them sorted with the
# minimum value in $a0 and the maximum value in $a2.
##############################################################
#   Register Usage in Main:
#       $a0 - $a2:  The values to sort.
##############################################################
#   Use the simulator to find the the result.
#
##############################################################

        .data
msg1:   .asciiz     "\n Sorted numbers in $a0, $a1 and $a2" 
        .align 2
        .globl      main
        .text
main:
        li      $v0, 4      # system call for Print String
        la      $a0, msg1   # load address of msg1 into $a0
        syscall             # print the string

        li      $a0, 10     # Initialize numbers to sort
        li      $a1, 5
        li      $a2, 20
        jal     SORT        # Call sort function

        li      $v0, 10     # terminate program run and
        syscall



#################### FIB Function Header #####################
# Function Name: SORT(N, &array)
# Last Modified: month day hour: minute
##############################################################
#   Functional Description:
#   This function will sort the 3 values in the first three
#   `a` registers, according to the rule in the exercise
#   description.
##############################################################
#   The values to sort will be stored in $a0, $a1 and $a2.
#
##############################################################
#   Example calling sequence:
#       li      $a0, 10
#       li      $a1, 5
#       li      $a2, 20
#       jal     SORT
#
##############################################################
#   Register Usage in Function:
#   a0, a1, a2 = Numbers to sort.
##############################################################
#   if (a0 > a1)
#     t1 = a0;
#     a0 = a1;
#     a1 = t1;
#   if (a1 > a2)
#     t1 = a1;
#     a2 = a1;
#     a1 = t1;
#   Return
##############################################################
SORT:   sub     $t0, $a0, $a1
        blez    $t0, else1
        move    $t1, $a0
        move    $a0, $a1
        move    $a1, $t1
else1:
        sub     $t0, $a1, $a2
        bgez    $t1, else2
        move    $t1, $a1
        move    $a1, $a2
        move    $a2, $t1
else2:
Return: jr      $ra             # Return

