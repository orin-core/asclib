.section .text
.global __asc_rename

__asc_rename:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 38: rename
   movl $38, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret