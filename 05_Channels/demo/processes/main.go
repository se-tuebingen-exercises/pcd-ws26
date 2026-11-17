package main

import "fmt"
import "time"

func main() {

	go func() { fmt.Print("A1 "); fmt.Print("A2 ") }()
	go func() { fmt.Print("B1 "); fmt.Print("B2 ") }()
	go func() { fmt.Print("C1 "); fmt.Print("C2 ") }()

	time.Sleep(100 * time.Millisecond)

	fmt.Println()
}
