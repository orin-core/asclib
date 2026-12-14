.section .text
.global __asc_geteuid

__asc_geteuid:
   # syscall 49: geteuid
   movl $49, %eax

   # syscall
   int $0x80

   # return
   ret
