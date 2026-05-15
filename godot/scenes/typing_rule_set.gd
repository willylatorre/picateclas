class_name TypingRuleSet
extends RefCounted


func check(context: Dictionary) -> Dictionary:
	if bool(context.get("day_complete", false)):
		return _reject("day_complete", "Day complete. Level 1 snippet shipped.")

	if float(context.get("day_time_left", 0.0)) <= 0.0:
		return _reject("day_ended", "Day ended. Try again tomorrow.")

	if float(context.get("cooldown_timer", 0.0)) > 0.0:
		return _reject("cooldown", "Cadence limit. Wait a beat before the next key.")

	var character := str(context.get("character", ""))
	if character.is_empty():
		return _reject("empty_input", "No typed character detected.")

	return {
		"passed": true,
		"reason": "passed",
		"message": "",
	}


func _reject(reason: String, message: String) -> Dictionary:
	return {
		"passed": false,
		"reason": reason,
		"message": message,
	}
