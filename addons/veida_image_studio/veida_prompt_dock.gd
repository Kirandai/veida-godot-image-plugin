@tool
extends EditorPlugin

const VEIDA_URL := "https://veida.ai/"
const VEIDA_MCP_URL := "https://veida.ai/api/mcp"

var _dock: VBoxContainer

func _enter_tree() -> void:
	_dock = VBoxContainer.new()
	_dock.name = "Veida Image Studio"

	var title := Label.new()
	title.text = "Veida AI — 4-Layer Game Art Prompt Builder"
	_dock.add_child(title)

	var prompt_out := TextEdit.new()
	prompt_out.custom_minimum_size = Vector2(0, 140)
	prompt_out.text = build_four_layer_prompt(
		"Isometric stylized blacksmith forge tile, crisp readable silhouette, 1:1",
		"Hand-painted mossy stone courtyard with warm anvil glow",
		"Soft top-left directional daylight with subtle rim light",
		"Centered asset with clean negative space, zero UI text or watermark"
	)
	_dock.add_child(prompt_out)

	var open_btn := Button.new()
	open_btn.text = "Open Veida AI"
	open_btn.pressed.connect(func(): OS.shell_open(VEIDA_URL))
	_dock.add_child(open_btn)

	add_control_to_dock(DOCK_SLOT_RIGHT_UL, _dock)

func _exit_tree() -> void:
	if _dock:
		remove_control_from_docks(_dock)
		_dock.queue_free()

static func build_four_layer_prompt(subject: String, scene: String, lighting: String, constraints: String) -> String:
	var parts := PackedStringArray()
	if not subject.strip_edges().is_empty():
		parts.append("Subject & Framing: " + subject.strip_edges())
	if not scene.strip_edges().is_empty():
		parts.append("Scene & Materials: " + scene.strip_edges())
	if not lighting.strip_edges().is_empty():
		parts.append("Lighting & Color: " + lighting.strip_edges())
	if not constraints.strip_edges().is_empty():
		parts.append("Composition Constraints: " + constraints.strip_edges())
	return "\n".join(parts)
