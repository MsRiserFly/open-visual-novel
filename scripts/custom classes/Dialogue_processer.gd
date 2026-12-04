extends Node2D

@export var current_dialogue_index : int = 0

@onready var speaker: Label = $speaker
@onready var text : = $text
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var dialogue_list_holder : Dialogue_list_holder
func _ready() -> void:

	current_dialogue_index = 0
	process_line()
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed('ui_accept'):
		current_dialogue_index += 1
		process_line()

func process_line():
	if len(dialogue_list_holder.Dialogue_list.List_of_dialogues) > current_dialogue_index:
			
		var parse_line = dialogue_list_holder.Dialogue_list.List_of_dialogues[current_dialogue_index]
		speaker.text = parse_line.Speaker_name.speaker_name
		text.text = parse_line.Dialogue_text.dialogue_text
		
		animatedsprite_based_on_expression()
		pass
func animatedsprite_based_on_expression():
	var parse_line = dialogue_list_holder.Dialogue_list.List_of_dialogues[current_dialogue_index]
	if parse_line:
		var selected_frames = parse_line.get_selected_sprite_frames()
		if selected_frames == null:
			return
		animated_sprite_2d.sprite_frames = selected_frames
		animated_sprite_2d.play()

#ai assisted on animatedsprite_based_on_expression()
