.section .text
.global __asc_move_pages

__asc_move_pages:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 317: move_pages
   movl $317, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret