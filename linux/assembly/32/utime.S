.section .text
.global __asc_utime

__asc_utime:
   # rc a1 a2
   # .  0 0

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

   # syscall 30: utime
   movl $30, %eax

   # syscall
   int $0x80

   # return
   ret
