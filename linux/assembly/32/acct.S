.section .text
.global __asc_acct

__asc_acct:
   # rc a1 a2 a3 a4 a5 a6
   # .  0 0 12 16 20 24

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edi
    movl 16(%esp), %esi
    movl 20(%esp), %edi
    movl 24(%esp), %ebp

   # syscall 51: acct
   movl $51, %eax

   # syscall
   int $0x80

   # return
   ret