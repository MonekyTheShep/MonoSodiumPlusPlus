package monosodiumplusplus.net.http;


#if js
import js.lib.Promise;
import js.html.RequestInit;
import js.html.Response;
#end

#if js
// Native rewrites the function extern field name to "fetch".
@:native("fetch")
extern function fetch(url:String, ?init:RequestInit):Promise<Response>;
#end