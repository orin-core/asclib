.section .text
.global __asc_migrate_pages

__asc_migrate_pages:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 294: migrate_pages
   movl $294, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret