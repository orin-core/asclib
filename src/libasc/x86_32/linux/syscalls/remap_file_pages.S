.section .text
.global __asc_remap_file_pages

__asc_remap_file_pages:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 257: remap_file_pages
   movl $257, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret