extends RefCounted
## 一图全动作pro 体验版：只开放基础动作的区块识别切帧。
## 未开放动作不在体验版中保留帧区块数据。

const _ANIMS := [
	{"name": "attact", "frames": [Rect2i(56, 210, 41, 42), Rect2i(97, 210, 51, 42), Rect2i(148, 210, 51, 42), Rect2i(199, 210, 51, 42), Rect2i(199, 210, 51, 42), Rect2i(199, 210, 51, 42)], "loop": true, "speed": 5.0},
	{"name": "idleanimate", "frames": [Rect2i(21, 126, 21, 42), Rect2i(21, 126, 21, 42), Rect2i(42, 126, 21, 42), Rect2i(63, 126, 21, 42), Rect2i(63, 126, 21, 42), Rect2i(21, 126, 21, 42)], "loop": true, "speed": 5.0},
	{"name": "rundown", "frames": [Rect2i(0, 0, 21, 42), Rect2i(21, 0, 21, 42), Rect2i(42, 0, 21, 42), Rect2i(63, 0, 21, 42), Rect2i(84, 0, 21, 42), Rect2i(105, 0, 21, 42)], "loop": true, "speed": 5.0},
	{"name": "runleft", "frames": [Rect2i(0, 168, 28, 42), Rect2i(28, 168, 28, 42), Rect2i(56, 168, 28, 42), Rect2i(84, 168, 28, 42), Rect2i(112, 168, 28, 42), Rect2i(140, 168, 28, 42)], "loop": true, "speed": 5.0},
	{"name": "sit", "frames": [Rect2i(147, 84, 21, 42)], "loop": true, "speed": 5.0},
	{"name": "walkdown", "frames": [Rect2i(126, 0, 21, 42), Rect2i(147, 0, 21, 42), Rect2i(168, 0, 21, 42), Rect2i(189, 0, 21, 42), Rect2i(210, 0, 21, 42), Rect2i(231, 0, 21, 42)], "loop": true, "speed": 5.0},
	{"name": "walkleft", "frames": [Rect2i(0, 84, 21, 42), Rect2i(21, 84, 21, 42), Rect2i(42, 84, 21, 42), Rect2i(63, 84, 21, 42), Rect2i(84, 84, 21, 42), Rect2i(105, 84, 21, 42)], "loop": true, "speed": 5.0},
]


func build_sprite_frames(texture: Texture2D) -> SpriteFrames:
	var sf := SpriteFrames.new()
	var atlas_cache: Dictionary = {}

	for anim in _ANIMS:
		var anim_name := String(anim.name)
		sf.add_animation(anim_name)
		sf.set_animation_loop(anim_name, bool(anim.loop))
		sf.set_animation_speed(anim_name, float(anim.speed))
		for rect in anim.frames:
			var r: Rect2i = rect
			var cache_key := "%d,%d,%d,%d" % [r.position.x, r.position.y, r.size.x, r.size.y]
			if not atlas_cache.has(cache_key):
				var atlas := AtlasTexture.new()
				atlas.atlas = texture
				atlas.region = r
				atlas_cache[cache_key] = atlas
			sf.add_frame(anim_name, atlas_cache[cache_key], 1.0)
	return sf
