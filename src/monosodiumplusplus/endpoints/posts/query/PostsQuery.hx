package monosodiumplusplus.endpoints.posts.query;

typedef PostsQuery = {
    var tags:Array<String>;
    var limit:Int;
    var page:Int;
}