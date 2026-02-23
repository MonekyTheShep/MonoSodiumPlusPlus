package monosodiumplusplus.net.endpoint;
import haxe.http.HttpMethod;

typedef Request = {
    var url:String;
    var method:HttpMethod;
    var ?verboseMessage:String;
    var ?params:Map<String, String>;
    var ?headers:Map<String, String>;
    var ?body:String;
}