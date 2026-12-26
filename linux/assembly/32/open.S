.section .text
.global __asc_open

__asc_open:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 5: open
   movl $5, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret