.section .text
.global __asc_get_thread_area

__asc_get_thread_area:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 244: get_thread_area
   movl $244, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret