.section .text
.global __asc_io_submit

__asc_io_submit:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 248: io_submit
   movl $248, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret