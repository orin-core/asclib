.section .text
.global __asc_getpriority

__asc_getpriority:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 96: getpriority
   movl $96, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret