.section .text
.global __asc_file_setattr

__asc_file_setattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 469: file_setattr
   movl $469, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret