.section .text
.global __asc_close_range

__asc_close_range:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 436: close_range
   movl $436, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret