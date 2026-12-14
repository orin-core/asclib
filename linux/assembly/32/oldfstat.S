.section .text
.global __asc_oldfstat

__asc_oldfstat:
   # rc a1 a2
   # .  0 0

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

   # syscall 28: oldfstat
   movl $28, %eax

   # syscall
   int $0x80

   # return
   ret
