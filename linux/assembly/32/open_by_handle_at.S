.section .text
.global __asc_open_by_handle_at

__asc_open_by_handle_at:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 342: open_by_handle_at
   movl $342, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret