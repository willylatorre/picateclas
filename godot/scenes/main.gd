extends Control

const LEVEL_1_SNIPPET_PATH := "res://snippets/level_001.java.txt"
const FALLBACK_LEVEL_1_SNIPPET := "public class Main {\n\tpublic static void main(String[] args) {\n\t\tSystem.out.println(\"Hello, World!\");\n\t}\n}"
const DAY_LENGTH := 30.0
const LETTER_COOLDOWN := 2.0
const TypingSessionScript := preload("res://scenes/typing_session.gd")
const TypingRuleSetScript := preload("res://scenes/typing_rule_set.gd")

@onready var code_lines: VBoxContainer = $Root/Workspace/Content/EditorPanel/EditorMargin/EditorStack/CodeLines
@onready var score_label: Label = $Root/Workspace/Content/SidePanel/SideMargin/Stats/ScoreLabel
@onready var bug_label: Label = $Root/Workspace/Content/SidePanel/SideMargin/Stats/BugLabel
@onready var target_label: Label = $Root/Workspace/Content/SidePanel/SideMargin/Stats/TargetLabel
@onready var target_pool_label: Label = $Root/Workspace/Content/SidePanel/SideMargin/Stats/TargetPoolLabel
@onready var focus_bar: ProgressBar = $Root/Workspace/Content/SidePanel/SideMargin/Stats/FocusBar
@onready var cadence_label: Label = $Root/Workspace/Content/SidePanel/SideMargin/Stats/CadenceLabel
@onready var day_label: Label = $Root/Workspace/Content/SidePanel/SideMargin/Stats/DayLabel
@onready var day_bar: ProgressBar = $Root/Workspace/Content/SidePanel/SideMargin/Stats/DayBar
@onready var status_line: Label = $Root/Workspace/StatusPanel/StatusMargin/StatusLine

var score := 0
var bugs := 0
var cooldown_timer := 0.0
var day_time_left := DAY_LENGTH
var day_complete := false
var typing_session: RefCounted = TypingSessionScript.new()
var typing_rules: RefCounted = TypingRuleSetScript.new()
var code_display_dirty := true


func _ready() -> void:
	typing_session.load_from_file(LEVEL_1_SNIPPET_PATH, FALLBACK_LEVEL_1_SNIPPET)
	_update_ui("Level 1: type any character still shown in the target pool.")


func _process(delta: float) -> void:
	cooldown_timer = maxf(0.0, cooldown_timer - delta)
	if not day_complete:
		day_time_left = maxf(0.0, day_time_left - delta)
		if day_time_left <= 0.0:
			day_complete = true
			_update_ui("Day ended. Try to finish the snippet before time runs out.")
			return

	_update_time_and_focus_ui()
	_refresh_code_display_if_needed()


func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey:
		return

	var key_event := event as InputEventKey
	if not key_event.pressed or key_event.echo:
		return
	if key_event.unicode <= 0:
		return

	var typed := char(key_event.unicode)
	_try_type_character(typed)


func _try_type_character(typed: String) -> void:
	var rule_result: Dictionary = typing_rules.check({
		"character": typed,
		"cooldown_timer": cooldown_timer,
		"day_complete": day_complete,
		"day_time_left": day_time_left,
	})
	if not bool(rule_result["passed"]):
		_update_ui(str(rule_result["message"]))
		return

	var result: Dictionary = typing_session.apply_character(typed)
	cooldown_timer = LETTER_COOLDOWN
	code_display_dirty = true

	if result["accepted"] and bool(result["completed"]):
		score = 100
		day_complete = true
		_update_ui("Day complete. Hello World shipped. +100 code points.")
	elif result["accepted"]:
		_update_ui("Good rhythm.")
	elif result["reason"] == "layout_character":
		_update_ui("Whitespace is layout only. Pick a visible target character.")
	else:
		_update_ui("'%s' is not in the remaining target pool." % typed)


func _update_ui(message := "") -> void:
	score_label.text = "Code Points: %d" % score
	bug_label.text = "Bugs: %d" % bugs
	target_label.text = "Targets: %d/%d" % [typing_session.completed_targets, typing_session.total_targets]
	target_pool_label.text = "Pool: " + typing_session.get_target_pool_summary()
	_update_time_and_focus_ui()
	if message != "":
		status_line.text = "terminal: " + message

	_refresh_code_display_if_needed()


func _update_time_and_focus_ui() -> void:
	var focus_ready := _get_focus_ready_percent()
	focus_bar.value = focus_ready
	cadence_label.text = "Focus: %s" % ("ready for next keystroke" if cooldown_timer <= 0.0 else "recovering %.2fs" % cooldown_timer)
	day_label.text = "Day Time: %.1fs" % day_time_left
	day_bar.value = day_time_left


func _refresh_code_display_if_needed() -> void:
	if not code_display_dirty:
		return

	for child in code_lines.get_children():
		child.queue_free()

	code_lines.add_child(_make_snippet_line())
	code_display_dirty = false


func _make_snippet_line() -> RichTextLabel:
	var line := RichTextLabel.new()
	line.bbcode_enabled = true
	line.fit_content = true
	line.scroll_active = false
	line.selection_enabled = false
	var state := "complete" if day_complete else "level 1"
	line.text = typing_session.get_formatted_snippet(state)
	return line


func _get_focus_ready_percent() -> float:
	if cooldown_timer <= 0.0:
		return 100.0

	return 100.0 * (1.0 - (cooldown_timer / LETTER_COOLDOWN))
