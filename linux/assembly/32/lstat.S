.section .text
.global __asc_lstat

__asc_lstat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 107: lstat
   movl $107, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret