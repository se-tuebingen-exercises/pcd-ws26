package main

import "bufio"
import "net"

func main() {

	listener, _ := net.Listen("tcp", ":8080")

	clients := []net.Conn{}
	broadcast := make(chan string)

	go func() {
		for {
			connection, _ := listener.Accept()
			clients = append(clients, connection)
			scanner := bufio.NewScanner(connection)

			go func() {
				for scanner.Scan() {
					broadcast <- scanner.Text()
				}
			}()
		}
	}()

	for message := range broadcast {
		for _, client := range clients {
			writer := bufio.NewWriter(client)
			writer.WriteString(message + "\n")
			writer.Flush()
		}
	}
}
