class_name Preference extends Resource

const WEIGHT_DESCRIPTORS: Dictionary[int, String] = {
	1: "despises",
	2: "hates",
	3: "dislikes",
	4: "tolerates",
	5: "likes",
	6: "loves",
	7: "is enchanted by",
	8: "goes coocoo bananas for",
	9: "feels touched by the divine in the presence of",
	10: "would leave it all behind and give it all up for"
}
const WEIGHTS: Array[int] = [
	10,
	9,
	8,
	7,
	6,
	5,
	4,
	3,
	2,
	1
]

signal revealed_weight

const MORE: int = 1
const LESS: int = 2

var host: Variant
var host_name: String
var cats: Array[Cat]
var known_weights: Array[bool]
var king_opinions: Array[int]

func _init() -> void:
	cats = [
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
	]
	known_weights = [
		 false,
		 false,
		 false,
		 false,
		 false,
		 false,
		 false,
		 false,
		 false,
		 false,
	]
	king_opinions = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

func get_weights() -> Dictionary[Cat, int]:
	var result: Dictionary[Cat, int] = {}
	for i in range(10):
		var cat = cats[i]
		result[cat] = WEIGHTS[i]
	return result

func is_cat_weight_known(cat: Cat) -> bool:
	return known_weights[cats.find(cat)]

func reveal_weight(cat: Cat) -> void:
	known_weights[cats.find(cat)] = true
	revealed_weight.emit()
	if host is Location:
		host_name = host.location_name
	elif host is Treat:
		host_name = host.name
	SignalBus.cat_talked.emit(\
		"%s %s %s." % [cat.name, WEIGHT_DESCRIPTORS[weight_for_cat(cat)], host_name] \
	)

func weight_for_cat(cat: Cat) -> int:
	var weights: Dictionary[Cat, int] = get_weights()
	return weights.get(cat)

func is_king_opinion_known(cat: Cat) -> bool:
	return king_opinions[cats.find(cat)] != 0

func reveal_king_opinion(cat: Cat) -> void:
	var king_weight: int = weight_for_cat(Resources.get_king())
	var cat_weight: int = weight_for_cat(cat)
	if cat_weight > king_weight:
		king_opinions[cats.find(cat)] = Preference.LESS
		SignalBus.cat_talked.emit(\
			"Pawgliacci likes %s less than I do." % [host_name] \
		)
	else:
		king_opinions[cats.find(cat)] = Preference.MORE
		SignalBus.cat_talked.emit(\
			"Pawgliacci likes %s more than I do." % [host_name] \
		)
	revealed_weight.emit()

func king_opinion_for_cat(cat: Cat) -> int:
	return king_opinions[cats.find(cat)]
