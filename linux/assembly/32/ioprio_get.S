.section .text
.global __asc_ioprio_get

__asc_ioprio_get:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 290: ioprio_get
   movl $290, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret