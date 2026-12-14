.section .text
.global __asc_access

__asc_access:
   # rc a1 a2
   # .  0 0

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

   # syscall 33: access
   movl $33, %eax

   # syscall
   int $0x80

   # return
   ret
