package monosodiumplusplus.endpoints.posts.schemas;

typedef PostFile = {
    var width:Int;
    var height:Int;
    var ext:String;
    var size:Int;
    var md5:String;
    var url:Null<String>; 
}