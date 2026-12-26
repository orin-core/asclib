.section .text
.global __asc_getegid32

__asc_getegid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 202: getegid32
   movl $202, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret