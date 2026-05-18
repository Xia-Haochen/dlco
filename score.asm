 .data
 msg_in1:    .byte 69,110,116,101,114,32,78,111,46,32,0      # "Enter No. "，用于提示输入学生编号
 msg_in2:    .byte 32,115,99,111,114,101,58,32,0             # " score: "，用于提示输入分数
 msg_max:    .byte 10,77,97,120,32,115,99,111,114,101,58,32,0 # "\nMax score: "，输出最大分数
 msg_avg:    .byte 32,32,65,118,101,114,97,103,101,32,115,99,111,114,101,58,32,0 # "  Average score: "，输出平均分
 newline:    .byte 10,0                                      # 换行符
 colon:      .byte 58,0                                      # 冒号
 
 .text
 .globl main
 main:
     li s0, 0                # s0 = 0，累计总分
     li s1, -2147483648      # s1 = 最小32位整数，初始化最大分数
     li t0, 8                # t0 = 8，循环计数器，表示8个学生
     li t2, 1                # t2 = 1，学生编号
 
 read_loop:
     beqz t0, calc_result    # 如果t0为0，跳转到calc_result，结束输入
 
     li a7, 4                # a7 = 4，syscall号，打印字符串
     la a0, msg_in1          # a0 = msg_in1，提示输入编号
     ecall
 
     li a7, 1                # a7 = 1，syscall号，打印整数
     mv a0, t2               # a0 = t2，当前学生编号
     ecall
 
     li a7, 11               # a7 = 11，syscall号，打印字符
     lb a0, colon            # a0 = colon，冒号字符
     ecall
 
     li a7, 4                # a7 = 4，syscall号，打印字符串
     la a0, msg_in2          # a0 = msg_in2，提示输入分数
     ecall
 
     li a7, 5                # a7 = 5，syscall号，读取整数
     ecall                   # a0 = 输入的分数
 
     add s0, s0, a0          # s0 += a0，累计总分
 
     blt s1, a0, update_max  # 如果a0 > s1，跳转到update_max，更新最大分数
 continue_loop:
     addi t0, t0, -1         # t0 -= 1，学生数减一
     addi t2, t2, 1          # t2 += 1，学生编号加一
     j read_loop             # 跳回循环
 
 update_max:
     mv s1, a0               # s1 = a0，更新最大分数
     j continue_loop         # 跳回循环
 
 calc_result:
     srli s2, s0, 3          # s2 = s0 >> 3，相当于s0/8，计算平均分（右移3位）
 
     li a7, 4
     la a0, msg_max
     ecall                   # 打印最大分数提示
     li a7, 1
     mv a0, s1
     ecall                   # 打印最大分数
 
     li a7, 4
     la a0, msg_avg
     ecall                   # 打印平均分提示
     li a7, 1
     mv a0, s2
     ecall                   # 打印平均分
 
     li a7, 4
     la a0, newline
     ecall                   # 换行
 
     li a7, 10
     ecall                   # 程序结束