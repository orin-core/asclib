.section .text
.global __asc_inotify_add_watch

__asc_inotify_add_watch:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 292: inotify_add_watch
   movl $292, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret