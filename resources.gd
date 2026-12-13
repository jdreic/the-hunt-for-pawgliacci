extends Node

const CATS: Array[Cat] = [
	preload("res://cats/bumi.tres"),
	preload("res://cats/collette.tres"),
	preload("res://cats/macario.tres"),
	preload("res://cats/mara.tres"),
	preload("res://cats/melquiades.tres"),
	preload("res://cats/mouse.tres"),
	preload("res://cats/pawgliacci.tres"),
	preload("res://cats/popsicle.tres"),
	preload("res://cats/tony.tres"),
	preload("res://cats/twinkle.tres"),
]

const TREATS: Array[Treat] = [
	preload("res://treats/resources/barbecue.tres"),
	preload("res://treats/resources/cheese.tres"),
	preload("res://treats/resources/cheesecake.tres"),
	preload("res://treats/resources/chicken.tres"),
	preload("res://treats/resources/cream.tres"),
	preload("res://treats/resources/croissant.tres"),
	preload("res://treats/resources/milk.tres"),
	preload("res://treats/resources/pie.tres"),
	preload("res://treats/resources/potato.tres"),
	preload("res://treats/resources/sausage.tres")
]

func get_king() -> Cat:
	return CATS.filter(func (c: Cat): return c.is_king)[0]
