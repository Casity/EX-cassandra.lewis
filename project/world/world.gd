extends Node2D


@onready var _player := $Player
@onready var _timer := $Timer
@onready var _money_label := $Player/Camera2D/CanvasLayer/Hud/Money
@onready var _game_over_screen := $Player/Camera2D/CanvasLayer/Hud/GameOver
@onready var _game_over_result := $Player/Camera2D/CanvasLayer/Hud/GameOver/Result
@onready var _timer_label := $Player/Camera2D/CanvasLayer/Hud/Timer

var _money_collected := 0.0
var _COIN_ONE_VALUE := 1.0
var _COIN_TWO_VALUE := 5.25
var _COIN_THREE_VALUE := 15.50
var _JEWEL_VALUE := 25.50
var _time_left := 25.0


func _ready() -> void:
	for money in get_tree().get_nodes_in_group("money"):
		money.collected.connect(_on_money_collected)
		_timer.start()


func _process(_delta: float) -> void:
	_on_timeout()


func _on_money_collected(id:String)-> void:
	match id :
		"one":
			_money_collected += _COIN_ONE_VALUE
			$CoinOnePickup.play()
		"two":
			_money_collected += _COIN_TWO_VALUE
			$CoinTwoPickup.play()
		"three":
			_money_collected += _COIN_THREE_VALUE
			$CoinThreePickup.play()
		"jewel":
			_money_collected += _JEWEL_VALUE
			$JewelPickup.play()
	_money_label.text = "$%.2f/250.00" %_money_collected


func _on_timeout() -> void:
	if _time_left == 0:
		_game_over_screen.show()
		_player.is_playing = false
		if _money_collected >= 250:
			_game_over_result.text = "You Win"
		else:
			_game_over_result.text = "You Lose"
	elif _timer.is_stopped():
		_time_left -= 1.0
		_timer_label.text = "%.1f" %_time_left
		_timer.start()
