extends Node2D

@export var default_crossfade_speed := 1.0
@export var sfx_pitch_variance := 0.25

@onready var music_bus := AudioServer.get_bus_index(&"Music")
@onready var sfx_bus := AudioServer.get_bus_index(&"SFX")

@onready var music_player_a: AudioStreamPlayer = $MusicPlayerA
@onready var music_player_b: AudioStreamPlayer = $MusicPlayerB
@onready var last_music_player: AudioStreamPlayer = music_player_a
@onready var curr_music_player: AudioStreamPlayer = music_player_b

@export var sfx_player_count := 8
@onready var sfx_players_node: Node2D = $SFXPlayers
var sfx_players: Array[AudioStreamPlayer2D] = []
var sfx_players_3d: Array[AudioStreamPlayer3D] = []
var curr_sfx_player := 0

@onready var default_sfx_position := Vector2.ZERO
@onready var default_sfx_position_3d := Vector3.ZERO

func _ready() -> void:
	_init_sfx()
	_init_music()

func _init_sfx() -> void:
	for i in sfx_player_count:
		var player = AudioStreamPlayer2D.new()
		player.bus = &"SFX"
		sfx_players_node.add_child(player)
		sfx_players.push_back(player)
	for i in sfx_player_count:
		var player = AudioStreamPlayer3D.new()
		player.bus = &"SFX"
		sfx_players_node.add_child(player)
		sfx_players_3d.push_back(player)

func _init_music() -> void:
	crossfade_music(load("res://resources/audio/music/menu_theme.wav"), 0)

func crossfade_music(stream: AudioStream, duration: float = default_crossfade_speed) -> void:
	last_music_player = curr_music_player
	curr_music_player = last_music_player
	
	curr_music_player.stream = stream
	if !curr_music_player.playing:
		curr_music_player.play()
	
	var music_tween := create_tween()
	music_tween.tween_property(last_music_player, ^"volume_db", -80, duration)
	music_tween.tween_property(curr_music_player, ^"volume_db", 0.0, duration)
	music_tween.play()
	await music_tween.finished

func _play_sfx_common(player_array: Variant, stream: AudioStream, audio_position: Variant, volume_linear: float):
	var curr_player = player_array[curr_sfx_player]
	curr_player.pitch_scale = 1.0 + randf_range(-sfx_pitch_variance, sfx_pitch_variance)
	curr_player.position = audio_position
	curr_player.stream = stream
	curr_player.volume_linear = volume_linear
	curr_player.play()
	# Mostly assumes that you don't play 2d and 3d at the same time
	curr_sfx_player = (curr_sfx_player + 1) % sfx_player_count

func play_sfx(stream: AudioStream, audio_position: Vector2 = default_sfx_position, volume_linear: float = 1.0) -> void:
	_play_sfx_common(sfx_players, stream, audio_position, volume_linear)

func play_sfx_3d(stream: AudioStream, audio_position: Vector3 = default_sfx_position_3d, volume_linear: float = 1.0) -> void:
	_play_sfx_common(sfx_players_3d, stream, audio_position, volume_linear)
