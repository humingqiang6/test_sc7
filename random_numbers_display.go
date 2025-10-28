package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		go func(num int) {
			fmt.Println(num)
		}(i)
	}
	
	// 等待所有协程完成
	time.Sleep(100 * time.Millisecond)
}

func main() {
	fmt.Println("使用Go协程打印数字1到10：")
	printNumbers()
}