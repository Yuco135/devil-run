extends CharacterBody2D

var SPEED = 400.0
const JUMP_VELOCITY = -700.0

var amount_abilities = 0

#Dash variables
const DASH_SPEED = 1300.0
var dashing = false
var has_dash = false

#Smash variables 
const SMASH_SPEED = 1500
var using_smash = false
var has_smash = false

#Rise variables
var using_rise = false
var has_rise = false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("Up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		if dashing:
			velocity.x = direction * DASH_SPEED
		else:
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	#Card Abilities:
	if Input.is_action_just_pressed("Discard") and has_dash:
		$"Dash Timer".start()
		dashing = true
		has_dash = false
		amount_abilities -= 1
		
	if has_smash and not is_on_floor() and not using_smash:
		if Input.is_action_just_pressed("Discard"):
			amount_abilities -= 1
			start_fall()
	
	if using_smash:
		velocity.y = SMASH_SPEED
	elif not is_on_floor():
		velocity += get_gravity() * delta
	
	if using_smash and is_on_floor():
		end_fall()
	
	if Input.is_action_just_pressed("Discard") and has_rise:
		amount_abilities -= 1
		using_rise = true
		has_rise = false
		rising()
		
	
	move_and_slide()

#Card Functions

#Smash Functions
func pick_up_smash():
	has_smash = true
	amount_abilities += 1

	
func start_fall():
	using_smash = true
	velocity.y = SMASH_SPEED
	has_smash = false
	
func end_fall():
	using_smash = false
	velocity.y = 0.0
	
#Dash Functions
func pick_up_dash():
	has_dash = true
	amount_abilities += 1

func _on_dash_timer_timeout() -> void:
	dashing = false
	has_dash = false
	
#Rise Functions
func pick_up_rise():
	has_rise = true
	amount_abilities += 1
	
func rising():
	velocity.y = JUMP_VELOCITY
