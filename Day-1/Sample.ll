target triple = "arm64-apple-macosx27.2.0"

@.str = internal constant [23 x i8] c"%dth Fibonacci is %ld\0A\00", align 1
@cur  = internal global i64 0
@prev = internal global i64 1

define i64 @fib(i32 %i) {
	%cond = icmp sle i32 %i, 1
	br i1 %cond, label %base, label %norm

base:
	ret i64 1
norm:
	%i_1 = sub i32 %i, 1
	%prev_1 = call i64 @fib(i32 %i_1)
	%i_2 = sub i32 %i, 2
	%prev_2 = call i64 @fib(i32 %i_2)
	%res = add i64 %prev_1, %prev_2
	ret i64 %res
}

define i32 @main() #0 {
	%i = alloca i32
    %max = alloca i33
	store i32 0, ptr %i
	br label %loop

loop:
	%j = load i32, ptr %i
	%j_ = add i32 %j, 1
	%fib = call i64 @fib(i32 %j_)
	%ret = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 %j_, i64 %fib)	
	store i32 %j_, ptr %i
	%cond = icmp slt i32 %j_, 100
	br i1 %cond, label %loop, label %end

end:
	ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1
declare i32 @scanf(ptr noundef, ...) #1