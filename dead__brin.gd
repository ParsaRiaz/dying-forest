extends Area2D

@onready var animated_sprite = $AnimatedSprite2D
var has_been_activated = false

func _ready():
	# Connect to detect when player enters
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D):
	if body.name == "knight" and not has_been_activated:
		trigger_animation()

func trigger_animation():
	has_been_activated = true
	
	if animated_sprite:
		animated_sprite.play("interact_animation")
	# No dialogue - just the animation!
