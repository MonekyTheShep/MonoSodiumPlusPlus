package monosodiumplusplus.endpoints.posts.schemas;

import monosodiumplusplus.endpoints.posts.schemas.PostFiles;
import monosodiumplusplus.endpoints.posts.schemas.PostRelationships;

typedef Post = {
    var post:BasePost;
}

typedef Posts = {
    var posts:Array<BasePost>;
}

typedef BasePost = {
    var id:Int;
    var created_at:String;
    var updated_at:String;
    var files:PostFiles; 
    var change_seq:Int;
    var uploader_id:Int;
    var uploader_name:Int;
    var approver_id:Int;
    
    var pools:Array<Int>;
    // rating
    var locked_tags:Array<String>;
    var sources:Array<String>;
    var description:String;
    var tags:Array<String>;
}