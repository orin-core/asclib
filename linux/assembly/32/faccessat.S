.section .text
.global __asc_faccessat

__asc_faccessat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 307: faccessat
   movl $307, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret