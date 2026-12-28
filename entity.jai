// TODO: infer return type or bake it or whatever
// TODO: would be cool to autogenerate these
entity_get_by_id :: (entity_kind: EntityKind, id: s32) -> (found: bool, entity: *Entity)
{
    entity_id_to_index : Table(s32, s64);
    if #complete entity_kind == {
        case .Outpost;     entity_id_to_index = outpost_id_to_index;
        case .Dwarf;       entity_id_to_index = dwarf_id_to_index;
        case .Goblin;      entity_id_to_index = goblin_id_to_index;
        case .Shaman;      entity_id_to_index = shaman_id_to_index;
        case .SpiderQueen; entity_id_to_index = spider_queen_id_to_index;
        case .Spider;      entity_id_to_index = spider_id_to_index;
    }

    found, index := table_find(*entity_id_to_index, id);

    if !found return false, null;

    entity := entity_get_by_index(entity_kind, index);
    
    return found, entity;
}

entity_get_by_index :: (entity_kind: EntityKind, index: s64) -> *Entity
{
    if #complete entity_kind == {
        case .Outpost;     return *(outposts[index]);
        case .Dwarf;       return *(dwarves[index]);
        case .Goblin;      return *(goblins[index]);
        case .Shaman;      return *(shamans[index]);
        case .SpiderQueen; return *(spider_queens[index]);
        case .Spider; return *(spiders[index]);
    }
}

// TODO: would be cool to autogenerate these
entity_get_kind_from_type :: (entity_type: Type) -> EntityKind
{
    if entity_type == {
        case Outpost;     return .Outpost;
        case Dwarf;       return .Dwarf;
        case Goblin;      return .Goblin;
        case Shaman;      return .Shaman;
        case SpiderQueen; return .SpiderQueen;
        case Spider;      return .Spider;
        case;
            assert_soft(false, "Missed entity type, probably");
            return .Dwarf;
    }
}

entity_direction_update :: (entity: *$T/interface Moveable) {
    if entity.direction == .EAST then entity.is_facing_left = false;
    if entity.direction == .WEST then entity.is_facing_left = true;
}

entity_set_direction_to_face_next_target :: (entity: *$T/interface Moveable) {
    assert_soft(entity.tile_ids_on_path.count > 0, "Tried setting entity % direction to face next target, but entity has no target.\n", entity.id);

    target_tile_id   := entity.tile_ids_on_path[0];
    previous_tile_id := get_previous_tile_id(entity);

    if      target_tile_id == previous_tile_id - xx context.world_rows entity.direction = .NORTH;
    else if target_tile_id == previous_tile_id + xx context.world_rows entity.direction = .SOUTH;
    else if target_tile_id == previous_tile_id + 1 entity.direction = .EAST;
    else if target_tile_id == previous_tile_id - 1 entity.direction = .WEST;
    else if target_tile_id != previous_tile_id assert(false);
}

entity_kill_by_index :: (entity_index: s64, $entity_type: Type) 
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    entity_kind := entity_get_kind_from_type(entity_type);
    entity_array := entity_get_array(entity_type);
    entity_id_to_index := entity_get_id_to_index(entity_type);

    entity_being_swapped_id := entity_array[entity_array.count - 1].id;
    entity_being_killed_id  := entity_array[entity_index].id;
    entity_being_killed_pos := entity_array[entity_index].pos;

     // Anything that has to happen before de-registering them.
     if #complete entity_kind == {
        case .Dwarf;
            dwarf_being_kill := dwarves[entity_index];
            // PERF: do this not terribly
            //
            // Remove dwarf any outpost assignment lists
            if dwarf_being_kill.dwarf_type == .WARRIOR {
                for *outpost: outposts {
                    removed_count := array_unordered_remove_by_value(*outpost.dwarf_warrior_ids, entity_being_killed_id);
                    if removed_count > 0 break;
                }
            }

            particle_create_dwarf_death(entity_being_killed_pos);
        case .Goblin;
            particle_create_goblin_death(entity_being_killed_pos);
        case .Outpost;
            outpost_being_killed := outposts[entity_index];
            if outpost_being_killed.is_home_base {
                context.metagame.state = .GAME_OVER;
            }
        case .Shaman;
            particle_create_shaman_death(entity_being_killed_pos);
        case .SpiderQueen;
            particle_create_spider_queen_death(entity_being_killed_pos);
        case .Spider;
            // TODO: particle_create_spider_death(entity_being_killed_pos);
    }

    if entity_being_swapped_id != entity_being_killed_id {
        table_set(*entity_id_to_index, entity_being_swapped_id, entity_index);
    }
    table_remove(*entity_id_to_index, entity_being_killed_id);

    array_unordered_remove_by_index(*entity_array, entity_index);
}

// TODO: couldn't I actually just know which entity type this was based off of
// the id, since ids are unique across entity types?
entity_kill_by_id :: (entity_id: s32, $entity_type: Type) 
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    entity_id_to_index := entity_get_id_to_index(entity_type);
    
    found, entity_index := table_find(*entity_id_to_index, entity_id);
    assert(found);
    entity_kill_by_index(entity_index, entity_type);
}

entity_get_array :: ($entity_type: Type) -> [..] entity_type 
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    #if entity_type == {
        case Dwarf;       return dwarves;
        case Goblin;      return goblins;
        case Outpost;     return outposts;
        case Shaman;      return shamans;
        case SpiderQueen; return spider_queens;
        case Spider;      return spiders;
        case; #assert false, "Missing entity type, got %", entity_type;
    }
}

entity_get_id_to_index :: ($entity_type: Type) -> Table(s32, s64)
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    entity_kind := entity_get_kind_from_type(entity_type);
    if #complete entity_kind == {
        case .Dwarf;       return dwarf_id_to_index;
        case .Goblin;      return goblin_id_to_index;
        case .Outpost;     return outpost_id_to_index;
        case .Shaman;      return shaman_id_to_index;
        case .SpiderQueen; return spider_queen_id_to_index;
        case .Spider;      return spider_id_to_index;
    }
}

entity_get_tile_id_to_entity :: ($entity_type: Type) -> *$R
#modify
{
    // First, make sure we're dealing with an Entity.
    if !uses_entity_with_as(cast(*Type_Info) entity_type) return false;

    // Next, we need to construct and set the return type, namely:
    //     Table(Key_Type = s32, Value_Type = *entity_type)
    // However, if we just construct a return type R as that, we get:
    //     Mismatching levels of indirection. Type wanted: Type; type given: *Type
    // because Table takes a Type for its Value_Type, not a pointer to a Type.
    //
    // So, we need to create a Type that is literally a pointer to a type.
    // However, if we try that:
    //     PointerType: Type = *entity_type;
    // we get the same issue:
    //     Mismatching levels of indirection. Type wanted: Type; type given: *Type
    // Because, in Jai a pointer to a Type isn't a Type!
    //
    // What to do? We _can_ type things as pointers to types, like in a struct or
    // a function. Let's try that:
    //     container_struct :: struct ($T: Type) { _: *T; } (T = entity_type);
    // we get the error:
    //     Cannot call a procedure that requires an auto-bake with a polymorph variable from a #modify directive,
    //     since that variable is not constant at compile-time during the polymorph. (It does become constant
    //     after the polymorph is done, which is how you usually think about it, but during the #modify, it is a
    //     mutable variable!).
    //     The declaration of argument 1 requires a value bake (it is declared with a $ before the identifier), but
    //     this expression is not a bakeable literal (its type is Type).
    // "that variable is not constant at compile-time during the polymorph". I believe this is what they mean by
    // "[polymorph variables in the type slot and parameter auto-bakes] need to all be solved in one step". They
    // simply aren't in a #modify directive.
    //
    // So, we need a way to _make_ that polymorph variable in the type slot constant at compile-time in this #modify.
    // We can do that with #dynamic_specialize. It can be applied to a polymorphic struct, which
    // tells the compiler "hey, treat my arguments as compile-time constants" (I think?). It returns a Type.
    // We can then get the type of its _ member with get_type, and finally construct the return type of the
    // function with that pointer type.

    // Create a throwaway struct, whose only member will be typed as a pointer to T.
    throwaway_struct_type: Type = #dynamic_specialize struct ($T: Type) { _: *T; } (T = entity_type);
    // Get its type info so we can inspect its members.
    info: *Type_Info_Struct = xx throwaway_struct_type;
    // Get the Type of its _ member, which is our desired *T.
    entity_type_ptr: Type = get_type(info.members[0].type);
    // Create the return Type using that *T, forcibly baking it with #dynamic_specialize
    R = #dynamic_specialize Table(Key_Type = s32, Value_Type = entity_type_ptr);
    return true;
}
{
    #if entity_type == {
        case Dwarf;       return *tile_id_to_dwarf;
        case Goblin;      return *tile_ids_to_goblins;
        case Outpost;     return *tile_ids_to_outposts;
        case Shaman;      return *tile_ids_to_shamans;
        case SpiderQueen; return *tile_ids_to_spider_queens;
        case Spider;      return *tile_ids_to_spiders;
        case; #assert false, "Missing entity type, got %", entity_type;
    }
}
