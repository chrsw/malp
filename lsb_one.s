#########################################################################
# Short program to print if a value's LSB is one or zero
#########################################################################

        .data
prompt: .asciiz "\n   Input a value (0 to quit): "
one:    .asciiz "\n   LSB is 1\n"
zero:   .asciiz "\n   LSB is 0\n"
bye:    .asciiz "\n   Bye"
        .globl  main
        .text
main:
        li      $v0, 4          # system call code for Print String
        la      $a0, prompt     # load address of prompt int $a0
        syscall                 # print the prompt message
        li      $v0, 5          # system call code for Read Integer
        syscall                 # reads the value in $v0
        li      $t0, 1          # the mask to test for zero
        li      $t1, 0          # the mask to test for zero
        and     $t1, $v0, $t0   # keep the LSB only
        beqz    $t1, found0     # branch to end if $v0 equals 0
found1:
        li      $v0, 4          # system call code for Print String
        la      $a0, one        # load address of prompt int $a0
        syscall                 # print the prompt message
        b       end 
found0:
        li      $v0, 4          # system call code for Print String
        la      $a0, zero       # load address of prompt int $a0
        syscall                 # print the prompt message
        b       end 
end:    li      $v0, 4          # system call code for Print String
        la      $a0, bye        # load address of message into $a0
        syscall                 # print the string
        li      $v0, 10         # terminal program run and
        syscall                 # return control to system
        
        
