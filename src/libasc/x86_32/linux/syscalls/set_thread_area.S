.section .text
.global __asc_set_thread_area

__asc_set_thread_area:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 243: set_thread_area
   movl $243, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret