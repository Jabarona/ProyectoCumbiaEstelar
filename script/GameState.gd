extends Node

var nave_seleccionada = null
var nave_tutorial = "res://Escene/player1.tscn"

var puntos = 0
var energia = 100
var descuento = ""

func reset_game():
	puntos = 0
	energia= 100
	descuento = ""
