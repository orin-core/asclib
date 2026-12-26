.section .text
.global __asc_sethostname

__asc_sethostname:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 74: sethostname
   movl $74, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret