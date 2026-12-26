.section .text
.global __asc_gettid

__asc_gettid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 224: gettid
   movl $224, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret