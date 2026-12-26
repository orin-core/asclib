.section .text
.global __asc_acct

__asc_acct:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 51: acct
   movl $51, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret