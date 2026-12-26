.section .text
.global __asc_fanotify_mark

__asc_fanotify_mark:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 339: fanotify_mark
   movl $339, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret