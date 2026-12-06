# Title ideas

1. (Totally|Extremely) Normal
2. Head over heels
3. That Time I Was Reincarnated As An (Unstable) First Date
4. You Got That Awkward Game
5. Rizz Them All With Your Awkard Game

## Button Input

There's input map actions for the two buttons. We'll need someone with the device to register them to the button input.
* button_a (Spacebar for testing)
* button_b (Shift for testing)

You can query them in scripts with `Input.is_action_pressed(&"button_a")` or `Input.is_action_pressed(&"button_a")`

## Mouse Velocity Handling

There's a custom node called `Cursor` that should handle the mouse velocity in a pretty simple way.
It's basically just a `RigidBody2D` that moves around based on the mouse velocity.

It also has an `Area2D` inside of it that watches for any overlapping bodies and areas and will forward
button clicks to those objects if they've defined methods for `button_a_clicked()` or `button_b_clicked()`.

*Debugging without a physical device?* Then use the arrow keys to simulate mouse velocity changes.
It'll be easy to support gamepads too but just adding to the `move_<direction>` input map actions.

# Story Structure

Scene flow

(optional) Knocking game
Door dialogue (at_the_door_scene)
(optional? needs design) Driving game
Restaurant dialogue
Eating game
Ending dialogue
Kissing game

# Character moods

1. default
2. tired
3. angry
4. skeptical
5. bloodshot
