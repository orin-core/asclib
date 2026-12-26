.section .text
.global __asc_inotify_init1

__asc_inotify_init1:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 332: inotify_init1
   movl $332, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret