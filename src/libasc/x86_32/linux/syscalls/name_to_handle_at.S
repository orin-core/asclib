.section .text
.global __asc_name_to_handle_at

__asc_name_to_handle_at:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 341: name_to_handle_at
   movl $341, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret