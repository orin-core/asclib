.section .text
.global __asc_ioprio_set

__asc_ioprio_set:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 289: ioprio_set
   movl $289, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret