Sprite :: struct {
    texture     : Texture;
    active      : bool;
    first_frame : int; // 1-based (as opposed to 0-based)
    color       : Color;
    rotation    : float;
}

AnimatedSprite :: struct {
    #as using sprite  : Sprite;
    frame_count       : int;
    frame_duration_ms : int;
    timer_ms          : int;
    loops             : bool;
}

sprite_animation_get_current_frame :: (sprite: $T/Sprite) -> int {
    // if this is not an AnimatedSprite, just use the first "frame"
    #if type_of(sprite) == Sprite { 
        return sprite.first_frame;
    } else {
        if sprite.frame_duration_ms == 0 return 0;
        return ((sprite.timer_ms / sprite.frame_duration_ms) % sprite.frame_count) + sprite.first_frame;
    }
}

// Returns the duration of one full playing of the animation. So, if there are 10 frames, each 50 ms long, the
// duration would be 500ms
sprite_animation_get_total_duration_ms :: (animation: AnimatedSprite) -> int {
    return animation.frame_count * animation.frame_duration_ms;
}

sprite_draw :: (
    sprite: $T/Sprite,
    pos: Vector2,
    sprite_width: int,
    sprite_height: int,
    texture_map_tile_width: int,
    texture_map_tile_height: int,
    flip_vertically: bool = false,
    origin_offset_x: float = 0.5,
    origin_offset_y: float = 0.5,
) {
    assert(texture_map_tile_width > 0,  "You probably want a positive width. If not, delete this assertion");
    assert(texture_map_tile_height > 0, "You probably want a positive height. If not, delete this assertion");
    if !sprite.active return;

    frame        := sprite_animation_get_current_frame(sprite) - 1;
    source_rect  := Rectangle.{xx (frame * texture_map_tile_width), 0.0, xx (ifx flip_vertically then -texture_map_tile_width else texture_map_tile_width), xx texture_map_tile_height};
    dest_rect    := Rectangle.{ pos.x + sprite_width * origin_offset_x, pos.y + sprite_height * origin_offset_y, xx sprite_width, xx sprite_height }; 

    DrawTexturePro(sprite.texture, source_rect, dest_rect, Vector2.{ xx sprite_width * origin_offset_x, xx sprite_height * origin_offset_y }, sprite.rotation, sprite.color);
}

sprite_update :: (sprite: *AnimatedSprite, dt_seconds: float) -> reset_anim: bool {
    assert(sprite.active);

    sprite.timer_ms += xx (dt_seconds * 1000);

    if sprite.timer_ms > sprite_animation_get_total_duration_ms(sprite) {
        sprite.timer_ms = 0;
        sprite.active = sprite.loops;
        return true;
    }
    
    return false;
}

/**
 * Generate the source rectangle that is used to pick a tile off of a tilemap.
 * Row and column are 0-indexed, so, if there is a tile you want to select that
 * is in the first row and second column, you would call
 * DWARF_WARRIOR_SOURCE_RECT := sprite_source_rect_generate(0, 1);
 */
sprite_source_rect_generate :: (row: int, col: int, tilemap_tile_width: float, tilemap_tile_height: float, row_span: int = 1, col_span: int = 1) -> Rectangle {
    return Rectangle.{
        col * tilemap_tile_width,
        row * tilemap_tile_height,
        tilemap_tile_width * col_span,
        tilemap_tile_height * row_span,
    };
}