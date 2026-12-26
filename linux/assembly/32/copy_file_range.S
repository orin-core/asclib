.section .text
.global __asc_copy_file_range

__asc_copy_file_range:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 377: copy_file_range
   movl $377, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret