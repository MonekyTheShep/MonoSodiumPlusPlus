package monosodiumplusplus.endpoints.posts.schemas;

typedef PostStatsScore = {
    var up:Int;
    var down:Int;
    var total:Int;
}
    
typedef PostStats = {
    var score:PostStats;
    var fav_count:Int;
    var is_favorited:Bool;
    var vote:Array<Int>;
    var comment_count:Int;
    var hotness:Float;
}