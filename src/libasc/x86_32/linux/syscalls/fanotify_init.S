.section .text
.global __asc_fanotify_init

__asc_fanotify_init:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 338: fanotify_init
   movl $338, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret