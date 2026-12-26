.section .text
.global __asc_nanosleep

__asc_nanosleep:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 162: nanosleep
   movl $162, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret