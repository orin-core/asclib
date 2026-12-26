.section .text
.global __asc_sync_file_range

__asc_sync_file_range:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 314: sync_file_range
   movl $314, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret