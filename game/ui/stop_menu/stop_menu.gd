extends Control


signal continue_game()
signal restart_game()
signal back_home()


func _on_continue_game_button_pressed() -> void:
	continue_game.emit()
