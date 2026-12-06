extends Node

signal love_interest_changed()

enum Character {
	ANDROS,
	VICTORIA,
	TREE,
}

var info := {
	Character.ANDROS: {
		'first_name': 'Andros',
		'last_name': 'Kerkylas',
		'utterance_streams': [ # Q
			preload("uid://gsafhgbg6fvf"),
			preload("uid://hixx8h31pwpx"),
			preload("uid://flhgbfii6li"),
			preload("uid://dt3al3mjl3lf2"),
			preload("uid://csx2jokj2d1ou"),
		],
		'mood_textures': {
			'alarm': preload("uid://dgwp8i1o35x0u"),
			'angry': preload("uid://c0wd8pkgokus2"),
			'approval': preload("uid://cck77mtwuxog"),
			'bloodshot': preload("uid://cpeyp4e0tk2dp"),
			'disgust': preload("uid://ce6teqvhh1ya7"),
			'kissing': preload("uid://dy62l8fa2u4hw"),
			'love': preload("uid://cf036qt085fgj"),
			'neutral': preload("uid://csso0t1kika8h"),
			'skeptical': preload("uid://bpqs25afdphms"),
			'tired': preload("uid://5qg5fism8pmv"),
		}
	},
	Character.VICTORIA: {
		'first_name': 'Victoria',
		'last_name': 'Valentine',
		'utterance_streams': [ # M
			preload("uid://da33ijha4tjw3"),
			preload("uid://ccv4w2ylxpndo"),
			preload("uid://biveetmj6go34"),
			preload("uid://70qarlgrbknc"),
		],
		'mood_textures': {
			'neutral': preload("uid://jg0k6hb3xucn"),
			'tired': preload("uid://ddw6ibfreuquw"),
			'angry': preload("uid://vmpfmjejwy6i"),
			'skeptical': preload("uid://dauj65eqtibnd"),
			'bloodshot': preload("uid://crsmhnvk2kcft"),
		}
	},
	Character.TREE: {
		'first_name': 'Tree',
		'last_name': 'Brancherton',
		'utterance_streams': [ # J
			preload("uid://chmmcir1lk6cm"),
			preload("uid://bx20ocw851wo"),
			preload("uid://lbbusc13kw4v"),
			preload("uid://bswnkr4y5lq7h"),
			preload("uid://d3ul00on4c80e"),
			preload("uid://bj28bpgyxacmk"),
		],
		'mood_textures': {
			# Placeholders. Replace later
			'neutral': preload("uid://bdhoe6clgyjpt"),
			'tired': preload("uid://ijfmhhf5b34p"),
			'angry': preload("uid://bifpptby62qxr"),
		}
	},
}

# TODO randomize initial character
#@onready var love_interest: Character = Character.values().pick_random():
@onready var love_interest: Character = Character.ANDROS:
	set(value):
		if value != love_interest:
			love_interest = value
			love_interest_changed.emit()

func get_info(character: Character = love_interest) -> Dictionary:
	return info.get(character, info[Character.ANDROS])

func get_texture(character: Character = love_interest, mood: String = 'neutral') -> Texture2D:
	return get_info(character)['mood_textures'].get(mood, get_info(character)['mood_textures']['neutral'])
