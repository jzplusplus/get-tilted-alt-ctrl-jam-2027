extends Node

class_name CharacterManager_

signal love_interest_changed()

enum Character {
	ANDROS,
	VICTORIA,
	TREE,
	DOOR,
	CUTIE,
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
			'mouth': preload("uid://cvvdvuq1r3olj"),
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
			'alarm': preload("uid://c8x5vde6kj0kg"),
			'angry': preload("uid://dxecvsif45t2x"),
			'approval': preload("uid://d4ix6bfm3w8xo"),
			'bloodshot': preload("uid://dxndak6p26343"),
			'disgust': preload("uid://cfk08k8nlsyxc"),
			'kissing': preload("uid://dlvxtpiufhsu5"),
			'love': preload("uid://bw8nl1torl7ow"),
			'neutral': preload("uid://ccci5xyv12vt2"),
			'skeptical': preload("uid://dh72fysuebtd"),
			'tired': preload("uid://dsi20hq6jx7j2"),
			'mouth': preload("uid://d4nc1bvn5a4g4"),
		}
	},
	Character.TREE: {
		'first_name': 'Tree',
		'last_name': 'Brancherton',
		'utterance_streams': [ # M
			#preload("uid://da33ijha4tjw3"),
			#preload("uid://ccv4w2ylxpndo"),
			#preload("uid://biveetmj6go34"),
			#preload("uid://70qarlgrbknc"),
			# K
			preload("uid://ctomoce2bhc0o"),
			preload("uid://dqr7ub21k0iaf"),
			preload("uid://c230dokjfckf6"),
			preload("uid://cpqe8b1ea64tl"),
			preload("uid://c4pelxxy88j5"),
			preload("uid://w5fbn0k8n6u2"),
			preload("uid://brigxh3e3qn5x"),
			
		],
		'mood_textures': {
			'alarm': preload("uid://dbjrky1875tqh"),
			'angry': preload("uid://ddt7ky36b3njk"),
			'approval': preload("uid://1g54cmrp1khu"),
			'bloodshot': preload("uid://b4ucfytepoxsf"),
			'disgust': preload("uid://7gufe00tt1qj"),
			'kissing': preload("uid://botixaxosfda5"),
			'love': preload("uid://dc3q5gkryal1g"),
			'neutral': preload("uid://bmbfeyhrc5ld3"),
			'skeptical': preload("uid://cb6ypxnhc6ifl"),
			'tired': preload("uid://cflgxckrhdioo"),
			'mouth': preload("uid://cf6qski04xl1m"),
		}
	},
	Character.DOOR: {
		'first_name': 'Door',
		'utterance_streams': [
			preload("uid://bos27c75yroca")
		],
		'mood_textures': {
			'neutral': preload("uid://g7p2lb55mbjq"),
		}
	},
	Character.CUTIE: {
		'first_name': 'Cutie',
		'last_name': 'Pie',
		'utterance_streams': [ # J
			preload("uid://chmmcir1lk6cm"),
			preload("uid://bx20ocw851wo"),
			preload("uid://lbbusc13kw4v"),
			preload("uid://bswnkr4y5lq7h"),
			preload("uid://d3ul00on4c80e"),
			preload("uid://bj28bpgyxacmk"),
		],
		'mood_textures': {
			'alarm': preload("uid://dauj65eqtibnd"),
			'angry': preload("uid://vmpfmjejwy6i"),
			'approval': preload("uid://jg0k6hb3xucn"),
			'bloodshot': preload("uid://crsmhnvk2kcft"),
			'disgust': preload("uid://dauj65eqtibnd"),
			'kissing': preload("uid://ddw6ibfreuquw"),
			'love': preload("uid://jg0k6hb3xucn"),
			'neutral': preload("uid://jg0k6hb3xucn"),
			'skeptical': preload("uid://dauj65eqtibnd"),
			'tired': preload("uid://dauj65eqtibnd"),
		}
	}
}

@onready var love_interest: Character = Character.ANDROS:
	set(value):
		if value != love_interest:
			love_interest = value
			curr_mood = 'neutral'
			love_interest_changed.emit()

var curr_mood := 'neutral'

func _ready() -> void:
	love_interest = [
		Character.ANDROS, 
		Character.VICTORIA, 
		Character.TREE,
	].pick_random()

func get_info(character: Character = love_interest) -> Dictionary:
	return info.get(character)

func get_texture(character: Character = love_interest, mood: String = curr_mood) -> Texture2D:
	return get_info(character)['mood_textures'].get(mood, get_info(character)['mood_textures']['neutral'])

func get_character_by_first_name(first_name: String) -> Character:
	for ch in Character.values():
		if get_info(ch).get('first_name') == first_name:
			return ch
	return love_interest
