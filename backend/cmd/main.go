package main

import (
	"log"
	"net/http"

	"github.com/gin-gonic/gin"
)

func main() {
	router := gin.Default()

	// ping koneksi
	router.GET("/ping", func(ctx *gin.Context) {
		ctx.JSON(http.StatusOK, gin.H{
			"success": true,
			"message": "Koneksi api berhasil.",
			"results": "Pong",
		})
	})

	if err := router.Run(":8888"); err != nil {
		log.Printf("Gagal menjalankan server: %v", err)
	}
}
