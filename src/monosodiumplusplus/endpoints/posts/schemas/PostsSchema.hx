package monosodiumplusplus.endpoints.posts.schemas;

typedef MultiPostSchema = {
    var posts:Array<Post>;
}

typedef SinglePostSchema = {
    var post:Post;
}

typedef EditPostSchema = {
    var post:EditPost;
}

typedef EditPost = {
    var ?tag_string:String;
    var ?old_tag_string:String;
    var ?tag_string_diff:String;
    var ?source_diff:String;
    var ?source:String;
    var ?old_source:String;
    var ?parent_id:String;
    var ?old_parent_id:String;
    var ?description:String;
    var ?old_description:String;
    var ?rating:String;
    var ?old_rating:String;
    var ?edit_reason:String;
    var ?is_rating_locked:Bool;
    var ?is_note_locked:Bool;
    var ?is_comment_disabled:Bool;
    var ?is_status_locked:Bool;
    var ?locked_tags:String;
    var ?hide_from_anonymous:Bool;
    var ?hide_from_search_engines:Bool;
}
typedef Post = {
    var ?id:Int;
    var ?created_at:String;
    var ?updated_at:String;
    var ?file:PostFile;
    var ?preview:PostPreview;
    var ?sample:PostSample;
    var ?score:PostScore;
    var ?tags:PostTags;
    var ?locked_tags:Null<String>;
    var ?change_seq:Int;
    var ?flags:PostFlags;
    var ?rating:String;
    var ?fav_count:Int;
    var ?sources:Array<String>;
    var ?pools:Array<Int>;
    var ?relationships:PostRelationships;
    var ?approver_id:Null<Int>;
    var ?uploader_id:Int;
    var ?description:String;
    var ?comment_count:Int;
    var ?is_favorited:Bool;
    var ?has_notes:Bool;
    var ?duration:Null<Float>;
    var ?uploader_name:String;
}