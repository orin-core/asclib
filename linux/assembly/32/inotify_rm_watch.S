.section .text
.global __asc_inotify_rm_watch

__asc_inotify_rm_watch:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 293: inotify_rm_watch
   movl $293, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret