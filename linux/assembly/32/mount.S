.section .text
.global __asc_mount

__asc_mount:
   # rc a1 a2 a3 a4 a5
   # .  0 0 12 16 20

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edi
    movl 16(%esp), %esi
    movl 20(%esp), %edi

   # syscall 21: mount
   movl $21, %eax

   # syscall
   int $0x80

   # return
   ret
