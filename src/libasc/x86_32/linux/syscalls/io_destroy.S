.section .text
.global __asc_io_destroy

__asc_io_destroy:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 246: io_destroy
   movl $246, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret