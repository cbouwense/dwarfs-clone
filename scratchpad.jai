Entity :: struct {
    id: s32;
    type: Type;
}

Dwarf :: struct {
    #as using entity: Entity;
    type = Dwarf;
}

Goblin :: struct {
    #as using entity: Entity;
    type = Goblin;
}

id_to_dwarf  : Table(s32, *Dwarf);
id_to_goblin : Table(s32, *Goblin);

get_entity_table :: ($entity_type: Type) -> *Table(s32, entity_type) {
    #if entity_type == {
        case Dwarf;  return id_to_dwarf; 
        case Goblin; return id_to_goblin; 
    }
}

main :: () {

}

#import "Basic";
#import "Print_Vars";
#import "Hash_Table";