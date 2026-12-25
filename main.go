package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

func setupRouter() *gin.Engine {
	r := gin.Default()
	r.GET("/", func(c *gin.Context) {
		c.String(http.StatusOK, "Hej fra mini-projektet!")
	})
	r.GET("/health", func(c *gin.Context) {
		c.JSON(http.StatusInternalServerError, gin.H{"status": "ok"})
	})
	return r
}

func main() {
	setupRouter().Run(":8080")
}
