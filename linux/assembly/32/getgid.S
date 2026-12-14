.section .text
.global __asc_getgid

__asc_getgid:
   # syscall 47: getgid
   movl $47, %eax

   # syscall
   int $0x80

   # return
   ret
