class_name TypingSession
extends RefCounted

var snippet_text := ""
var target_counts: Dictionary = {}
var remaining_counts: Dictionary = {}
var completed_counts: Dictionary = {}
var total_targets := 0
var completed_targets := 0


func load_from_file(path: String, fallback_text: String) -> void:
	snippet_text = FileAccess.get_file_as_string(path)
	if snippet_text.is_empty():
		snippet_text = fallback_text

	_rebuild_targets()


func apply_character(character: String) -> Dictionary:
	if is_ignored_layout_character(character):
		return {
			"accepted": false,
			"reason": "layout_character",
			"completed": is_complete(),
		}

	if not remaining_counts.has(character) or int(remaining_counts[character]) <= 0:
		return {
			"accepted": false,
			"reason": "missing_target",
			"completed": is_complete(),
		}

	remaining_counts[character] = int(remaining_counts[character]) - 1
	completed_counts[character] = int(completed_counts.get(character, 0)) + 1
	completed_targets += 1

	return {
		"accepted": true,
		"reason": "accepted",
		"completed": is_complete(),
	}


func is_complete() -> bool:
	return total_targets > 0 and completed_targets >= total_targets


func is_ignored_layout_character(value: String) -> bool:
	return value == " " or value == "\t" or value == "\n" or value == "\r"


func get_target_pool_summary() -> String:
	if remaining_counts.is_empty():
		return "complete"

	var keys := remaining_counts.keys()
	keys.sort()
	var parts: Array[String] = []

	for key in keys:
		var remaining := int(remaining_counts[key])
		if remaining <= 0:
			continue

		parts.append("%s x%d" % [_escape_pool_label(str(key)), remaining])

	if parts.is_empty():
		return "complete"

	return ", ".join(parts)


func get_formatted_snippet(state_label: String) -> String:
	var display_used_counts := {}
	var output := "> "

	for i in snippet_text.length():
		var current_char := snippet_text.substr(i, 1)
		if is_ignored_layout_character(current_char):
			output += _escape_bbcode(current_char)
			continue

		var used_for_char := int(display_used_counts.get(current_char, 0))
		var completed_for_char := int(completed_counts.get(current_char, 0))
		display_used_counts[current_char] = used_for_char + 1

		if used_for_char < completed_for_char:
			output += "[color=#f8f8f2]%s[/color]" % _escape_bbcode(current_char)
		else:
			output += "[color=#707070]%s[/color]" % _escape_bbcode(current_char)

	return output + " [color=#8be9fd]%s[/color]" % state_label


func _rebuild_targets() -> void:
	target_counts.clear()
	remaining_counts.clear()
	completed_counts.clear()
	total_targets = 0
	completed_targets = 0

	for i in snippet_text.length():
		var current_char := snippet_text.substr(i, 1)
		if is_ignored_layout_character(current_char):
			continue

		target_counts[current_char] = int(target_counts.get(current_char, 0)) + 1
		remaining_counts[current_char] = int(remaining_counts.get(current_char, 0)) + 1
		total_targets += 1


func _escape_bbcode(value: String) -> String:
	return value.replace("[", "[lb]").replace("]", "[rb]")


func _escape_pool_label(value: String) -> String:
	if value == "\"":
		return "\\\""

	return value
