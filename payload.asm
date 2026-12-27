; moves eax into xmm0, lane 0 default, then pushes secondary values to lane 1 and adds in one clock cycle i think
global asmVar
section .text
asmVar:
mov eax, 42
movd xmm0, eax
mov eax, 51
pinsrd xmm0, eax, 1
mov eax, 10
movd xmm1, eax
mov eax, 20
pinsrd xmm1, eax, 1
paddd xmm0, xmm1
movd eax, xmm0
ret
section .note.GNU-stack noalloc noexec nowrite progbits