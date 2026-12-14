.global __ASC_ARGC
.global __ASC_ARGV
.global __ASC_ENVP
.global __ASC_AUXV

.section .bss
__ASC_ARGC:
    .long 0

__ASC_ARGV:
    .long 0

__ASC_ENVP:
    .long 0

__ASC_AUXV:
    .long 0

__ASC_ENVP_END:
    .long 0

.section .text 
.global _start

_start:
    xorl %ebp, %ebp
    movl %esp, %ebp
    
    movl (%esp), %eax
    movl %eax, __ASC_ARGC

    leal 4(%esp), %eax
    movl %eax, __ASC_ARGV

    movl $2, %eax
    addl __ASC_ARGC, %eax
    imull $4 , %eax
    addl %esp, %eax

    movl %eax, __ASC_ENVP

continue:
    leal 4(%eax), %eax
    movl %eax, __ASC_AUXV

    andl $-16, %esp
    call __asc_entry_main

    # apparenntly ebx is the first syscall argument register
    # apparenntly that is a thing too 
    movl %eax, %ebx
    movl $1, %eax
    int $0x80

ENVP_CALC:
    cmpl $0, (%eax)
    je continue
    leal 4(%eax), %eax

    jmp ENVP_CALC
