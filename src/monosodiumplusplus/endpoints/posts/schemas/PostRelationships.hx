package monosodiumplusplus.endpoints.posts.schemas;

typedef PostRelationships = {
    var parent_id:Null<Int>;
    var has_children:Bool;
    var has_active_children:Bool;
    var children:Array<Int>;
}