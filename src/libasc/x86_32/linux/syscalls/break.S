.section .text
.global __asc_break

__asc_break:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 17: break
   movl $17, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret