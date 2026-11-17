package main

import (
	"bufio"
	"net"
	"sync"
)

func main() {

	listener, _ := net.Listen("tcp", ":8080")

	clients := []net.Conn{}
	var mutex sync.Mutex
	broadcast := make(chan string)

	go func() {
		for {
			connection, _ := listener.Accept()
			mutex.Lock()
			clients = append(clients, connection)
			mutex.Unlock()
			scanner := bufio.NewScanner(connection)

			go func() {
				for scanner.Scan() {
					broadcast <- scanner.Text()
				}
			}()
		}
	}()

	for message := range broadcast {
		mutex.Lock()
		for _, client := range clients {
			writer := bufio.NewWriter(client)
			writer.WriteString(message + "\n")
			writer.Flush()
		}
		mutex.Unlock()
	}
}

