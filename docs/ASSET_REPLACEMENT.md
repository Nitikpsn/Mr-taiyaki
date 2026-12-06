# Asset Replacement Guide

This project uses placeholder shapes for now
You can replace them with your own LibreSprite PNG files later

## General rules

Keep the scene structure the same
Do not put gameplay logic inside art nodes
Replace the visual nodes and keep the scripts and collision nodes
Keep texture filtering set to Nearest
Project setting used now
rendering/textures/canvas_textures/default_texture_filter = 0

## Current placeholders

### Player
File
scenes/player/player.tscn

Current placeholder
Body is a blue ColorRect
DirectionIndicator is a yellow ColorRect

How to replace
Add your sprite as a Sprite2D or AnimatedSprite2D under the Player node
You can keep the old ColorRect nodes hidden or remove them after the new art works
Keep the CollisionShape2D the same size unless you also want to change movement feel
Keep the InteractZone node and its shape
Keep the Camera2D node

Suggested size
24x24 pixels for the character frame

If you use a spritesheet
Import the PNG into assets/characters/
Select the PNG in Godot
In Import tab set Filter to Nearest
If needed reimport
For Sprite2D turn on Region and set Hframes and Vframes
For AnimatedSprite2D create SpriteFrames and add frames from the sheet

Animations to prepare later
idle_down
idle_up
idle_left
idle_right
walk_down
walk_up
walk_left
walk_right

### Interactable sign
File
scenes/world/interactable_sign.tscn

Current placeholder
Body is a yellow ColorRect
NameLabel and MessageLabel are text labels

How to replace
Add a Sprite2D for the sign art
Keep the CollisionShape2D
Keep the script attached to the root node
Keep the root in group interactable
You can keep MessageLabel for simple messages or replace it with your UI later

Suggested size
16x16 pixels

### Test map objects
File
scenes/world/test_map.tscn

Current placeholders
Ground is a ColorRect
Walls are ColorRect plus CollisionShape2D
ShopCounter is a brown ColorRect
Tree is a green ColorRect

How to replace
For big areas you can use a TileMapLayer with a tileset made from your PNG tiles
For single objects replace the ColorRect with Sprite2D
Keep the StaticBody2D and CollisionShape2D nodes
Keep object positions the same when possible

Suggested tile size
16x16 pixels

## Import tips for LibreSprite

Export from LibreSprite as PNG
For spritesheets use a regular grid
Example 4 frames in one row means Hframes = 4

In Godot
Put files in assets/ folders
Check Import settings
Filter should be Nearest
Compression can stay default for pixel art

## Replacing without breaking gameplay

Do not rename nodes that scripts use
Player script expects these node names
InteractZone
DirectionIndicator

If you replace DirectionIndicator with art you can either
keep a hidden DirectionIndicator node
or update scripts/player/player.gd to point to the new node

Keep collision shapes as separate nodes
Do not rely on sprite size for collision
