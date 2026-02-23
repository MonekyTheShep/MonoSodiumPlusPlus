package monosodiumplusplus.net.endpoint;
import haxe.http.HttpMethod;

typedef Request = {
    var url:String;
    var method:HttpMethod;
    var ?params:Map<String, String>;
    var ?endPointData:String;
}