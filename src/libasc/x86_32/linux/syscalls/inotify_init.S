.section .text
.global __asc_inotify_init

__asc_inotify_init:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 291: inotify_init
   movl $291, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret