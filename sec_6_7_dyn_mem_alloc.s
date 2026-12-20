######################################################################
# Functional Description: Testing Dynamic Storage Allocation
######################################################################


        .data               #
        .byte   -1:8        # Eight bytes sacrificed to get around bug.
msg:    .asciiz "**Hello*World**"
        .text
main:                           # DYNAMICALLY ALLOCATE SPACE
        li      $a0, 16         # $a0 = string length including null
        li      $v0, 9          # Upon return $v0 will point to dynamically
        syscall                 # allocated string for 16 characters
        move    $a0, $v0        # Save Ptr to dynamically allocated string
        la      $a1, msg        # $a1 = source pointer
loop:
        lb      $t9, 0($a1)     # Get a character.
        sb      $t9, 0($v0)     # Store in dynamically allocated space.
        addi    $a1, $a1, 1     # Increment pointers.
        addi    $v0, $v0, 1
        bnez    $t9, loop       # Branch to loop if not at end of string.
        li      $v0, 4          # Print contents of dynamically allocated
        syscall                 # string.
        li      $v0, 10         # Exit
        syscall                 
