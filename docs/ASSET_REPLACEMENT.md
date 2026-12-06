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
Shop building is a ColorRect with roof and windows
Farm plots are brown ColorRect squares
Paths are ColorRect strips

How to replace
For big areas you can use a TileMapLayer with a tileset made from your PNG tiles
For single objects replace the ColorRect with Sprite2D
Keep the StaticBody2D and CollisionShape2D nodes
Keep object positions the same when possible

Suggested tile size
16x16 pixels

Map size
960x640 pixels

### Tree
File
scenes/environment/tree.tscn

Current placeholder
Brown trunk ColorRect
Green leaves ColorRect
StaticBody2D collision

How to replace
Replace the ColorRect nodes with a Sprite2D
Keep the StaticBody2D and CollisionShape2D
The tree scene is instanced many times in the test map

Suggested size
24x24 pixels

### Fence segment
File
scenes/environment/fence_segment.tscn

Current placeholder
Two posts and two rails made from ColorRects
StaticBody2D collision

How to replace
Replace the ColorRects with a Sprite2D
Keep the StaticBody2D and CollisionShape2D
Vertical fences use the same scene with rotation

Suggested size
24x12 pixels

### Cow
File
scenes/environment/cow.tscn

Current placeholder
White body and head ColorRects
Black spot ColorRects
StaticBody2D collision

How to replace
Replace the ColorRects with a Sprite2D
Keep the StaticBody2D and CollisionShape2D
Keep the Label or remove it when your art is ready

Suggested size
24x16 pixels

### Pond
File
scenes/environment/pond.tscn

Current placeholder
Blue water ColorRect
Darker edge ColorRect
StaticBody2D collision

How to replace
Replace the ColorRects with a Sprite2D
Keep the StaticBody2D and CollisionShape2D

Suggested size
144x94 pixels

### Grass tuft and flower
Files
scenes/environment/grass_tuft.tscn
scenes/environment/flower.tscn

Current placeholder
Small ColorRect shapes
No collision

How to replace
Replace the ColorRects with a Sprite2D
These are visual only

Suggested size
8x8 pixels

### Shop interior
File
scenes/shop/shop_interior.tscn

Current placeholders
Floor and walls are ColorRects
Baking machine and counter are ColorRects
Shelf jars are ColorRects

How to replace
Replace each ColorRect with a Sprite2D
Keep the StaticBody2D and CollisionShape2D nodes
Keep the ExitDoor, Player, and UI nodes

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
