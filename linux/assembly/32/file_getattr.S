.section .text
.global __asc_file_getattr

__asc_file_getattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 468: file_getattr
   movl $468, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret