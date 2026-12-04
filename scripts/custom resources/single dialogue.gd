@tool
extends Resource
class_name Dialogue_single

@export var Speaker_name : Speaker_Name:
	set(value):
		Speaker_name = value
		_ensure_expression_valid()
		notify_property_list_changed()

@export var Dialogue_text : Dialogue_Text
@export var expression : String = ""
@export var Voice_line : VoiceLine_dialogue
#@export var spriteframe_character _broken

func _validate_property(property: Dictionary) -> void:

	if property.name == "expression":

		property["hint"] = PROPERTY_HINT_ENUM
		property["hint_string"] = _get_expression_options()
func _get_expression_options() -> String:

	var options := PackedStringArray()

	if Speaker_name == null:
		return ""

	for expression_data in Speaker_name.expressions:

		if expression_data == null:
			continue

		if expression_data.expression_name.is_empty():
			continue

		options.append(expression_data.expression_name)

	return ",".join(options)

func _ensure_expression_valid() -> void:

	if Speaker_name == null:
		expression = ""
		return

	# Keep the current expression if the new speaker has it.
	for expression_data in Speaker_name.expressions:

		if expression_data == null:
			continue

		if expression_data.expression_name == expression:
			return

	# Otherwise select the first available expression.
	for expression_data in Speaker_name.expressions:

		if expression_data == null:
			continue

		if not expression_data.expression_name.is_empty():
			expression = expression_data.expression_name
			return

	expression = ""

func get_selected_sprite_frames() -> SpriteFrames:

	if Speaker_name == null:
		return null

	for expression_data in Speaker_name.expressions:

		if expression_data == null:
			continue

		if expression_data.expression_name == expression:
			return expression_data.sprite_frames

	return null

#added ai assted function to study it for now
