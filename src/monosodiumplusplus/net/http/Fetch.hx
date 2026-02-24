package monosodiumplusplus.net.http;


#if js
import js.lib.Promise;
import js.html.RequestInit;
import js.html.Response;
#end

#if js
// Tell haxe to output the function as fetch in the output code
@:native("fetch")
extern function fetch(url:String, ?init:RequestInit):Promise<Response>;
#end