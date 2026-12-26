.section .text
.global __asc_move_mount

__asc_move_mount:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 429: move_mount
   movl $429, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret