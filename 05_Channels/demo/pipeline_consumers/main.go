package main

import (
	"fmt"
	"time"
)

func main() {
	queue1 := make(chan int, 2)
	queue2 := make(chan int, 2)

	go producer(queue1)
	go transformer(queue1, queue2)
	go consumer(queue2)

	time.Sleep(10 * time.Second)
}

func producer(queue1 chan int) {
	for i := 0; i < 5; i++ {
		queue1 <- i
	}
	close(queue1)
}

func transformer(queue1, queue2 chan int) {
	for {
		value, ok := <-queue1
		if !ok {
			break
		}
		queue2 <- value + 1
	}
	close(queue2)
}

func consumer(queue2 chan int) {
	for value := range queue2 {
		fmt.Println(value)
	}
}
