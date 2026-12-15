package monosodiumplusplus.endpoints.posts.schemas;

typedef PostRelationships = {
    var ?parent_id:Int;
    var ?children:Array<Int>;
}