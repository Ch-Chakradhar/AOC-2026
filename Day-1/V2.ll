target triple = "arm64-apple-macosx27.2.0"

@.df = internal constant [3 x i8] c"%d\00", align 1
@.dnf = internal constant [4 x i8] c"%d\0A\00", align 1
@freqarr = global [1000 x i32] zeroinitializer

define i32 @main() #0 {
    %i = alloca i32
    %start_var = alloca i1
	store i1 1, ptr %start_var
    br label %loop

loop:
    %start = load i1, ptr %start_var
    br i1 %start, label %loop_cont, label %print_var

print_var:
    %inter = load i32, ptr %i
    ; %tmp = call i32 (ptr, ...) @printf(ptr noundef @.dnf, i32 %inter)
    %elem_ptr = getelementptr [1000 x i32], ptr @freqarr, i32 0, i32 %inter
    %elem_freq_p = load i32, ptr %elem_ptr
    %new_freq = add i32 %elem_freq_p, 1
    store i32 %new_freq, ptr %elem_ptr
    br label %loop_cont

loop_cont:
    store i1 0, ptr %start_var
    %ret = call i32 (ptr, ...) @scanf(ptr noundef @.df, ptr %i)
    %cond = icmp eq i32 %ret, 1
    br i1 %cond, label %loop, label %end1

end1:
    %1 = alloca i32
    %freq_1 = alloca i32
    %2 = alloca i32
    %freq_2 = alloca i32
    %3 = alloca i32
    %freq_3 = alloca i32
    store i32 0, ptr %i
    store i32 u0x7FFFFFFF, ptr %freq_1
    store i32 u0x7FFFFFFF, ptr %freq_2
    store i32 u0x7FFFFFFF, ptr %freq_3
    br label %loop1

loop1:
    %index1 = load i32, ptr %i
    %cond1 = icmp slt i32 %index1, 1000
    br i1 %cond1, label %loop1_cont, label %loop2_start

loop1_cont:
    %elem_ptr1 = getelementptr [1000 x i32], ptr @freqarr, i32 0, i32 %index1
    %elem_freq1 = load i32, ptr %elem_ptr1
    %freq_1_val = load i32, ptr %freq_1
    %index1_inc = add i32 %index1, 1
    store i32 %index1_inc, ptr %i
    %comp0_1 = icmp eq i32 %elem_freq1, 0
    br i1 %comp0_1, label %loop1, label %loop1_cont_cont

loop1_cont_cont:
    %comp1 = icmp slt i32 %elem_freq1, %freq_1_val
    br i1 %comp1, label %change1, label %loop1

change1:
    store i32 %elem_freq1, ptr %freq_1
    store i32 %index1, ptr %1
    br label %loop1

loop2_start:
    store i32 0, ptr %i
    %res1 = load i32, ptr %1
    %tmp_ = call i32 (ptr, ...) @printf(ptr noundef @.dnf, i32 %res1)
    br label %loop2

loop2:
    %index2 = load i32, ptr %i
    %cond2 = icmp slt i32 %index2, 1000
    br i1 %cond2, label %loop2_cont_check, label %loop3_start

loop2_cont_check:
    %check2 = icmp ne i32 %index2, %res1
    br i1 %check2, label %loop2_cont, label %skip2

skip2:
    %index2_inc_ = add i32 %index2, 1
    store i32 %index2_inc_, ptr %i
    br label %loop2

loop2_cont:
    %elem_ptr2 = getelementptr [1000 x i32], ptr @freqarr, i32 0, i32 %index2
    %elem_freq2 = load i32, ptr %elem_ptr2
    %freq_2_val = load i32, ptr %freq_2
    %index2_inc = add i32 %index2, 1
    store i32 %index2_inc, ptr %i
    %comp0_2 = icmp eq i32 %elem_freq2, 0
    br i1 %comp0_2, label %loop2, label %loop2_cont_cont

loop2_cont_cont:
    %comp2 = icmp slt i32 %elem_freq2, %freq_2_val
    br i1 %comp2, label %change2, label %loop2

change2:
    store i32 %elem_freq2, ptr %freq_2
    store i32 %index2, ptr %2
    br label %loop2

loop3_start:
    store i32 0, ptr %i
    %res2 = load i32, ptr %2
    %tmp1_ = call i32 (ptr, ...) @printf(ptr noundef @.dnf, i32 %res2)
    br label %loop3

loop3:
    %index3 = load i32, ptr %i
    %cond3 = icmp slt i32 %index3, 1000
    br i1 %cond3, label %loop3_cont_check, label %end2

loop3_cont_check:
    %check3 = icmp ne i32 %index3, %res1
    %check4 = icmp ne i32 %index3, %res2
    %check5 = and i1 %check3, %check4
    br i1 %check5, label %loop3_cont, label %skip3

skip3:
    %index3_inc_ = add i32 %index3, 1
    store i32 %index3_inc_, ptr %i
    br label %loop3

loop3_cont:
    %elem_ptr3 = getelementptr [1000 x i32], ptr @freqarr, i32 0, i32 %index3
    %elem_freq3 = load i32, ptr %elem_ptr3
    %freq_3_val = load i32, ptr %freq_3
    %index3_inc = add i32 %index3, 1
    store i32 %index3_inc, ptr %i
    %comp0_3 = icmp eq i32 %elem_freq3, 0
    br i1 %comp0_3, label %loop3, label %loop3_cont_cont

loop3_cont_cont:
    %comp3 = icmp slt i32 %elem_freq3, %freq_3_val
    br i1 %comp3, label %change3, label %loop3

change3:
    store i32 %elem_freq3, ptr %freq_3
    store i32 %index3, ptr %3
    br label %loop3

end2:
    %res3 = load i32, ptr %3
    %tmp2_ = call i32 (ptr, ...) @printf(ptr noundef @.dnf, i32 %res3)
    %res_i = mul i32 %res1, %res2
    %res = mul i32 %res_i, %res3
    %tmp3_ = call i32 (ptr, ...) @printf(ptr noundef @.dnf, i32 %res)
	ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1
declare i32 @scanf(ptr noundef, ...) #1