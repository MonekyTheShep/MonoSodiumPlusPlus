package monosodiumplusplus.net.endpoint;
import haxe.http.HttpMethod;

typedef Request = {
    var url:String;
    var method:HttpMethod;
    var ?verboseMessage:String;
    var ?params:Dynamic;
    var ?headers:Map<String, String>;
    var ?body:String;
}