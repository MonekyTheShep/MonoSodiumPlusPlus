package monosodiumplusplus.net.endpoint;

import haxe.DynamicAccess;
import monosodiumplusplus.net.utility.RateLimiter;
import haxe.http.HttpMethod;
import haxe.io.Bytes;
import haxe.crypto.Base64;
import haxe.Json;

import monosodiumplusplus.net.http.HttpBuilder;

class RequestApi {
    var monosodium:MonoSodiumPlusPlus;
    public var rateLimiter:RateLimiter;

    public function new(monosodium:MonoSodiumPlusPlus) {
        this.monosodium = monosodium;
        this.rateLimiter = new RateLimiter(1,1,monosodium);
    }

    public function request(request:Request, onSuccess:String->Void, onError:String->Void):Void {
        rateLimiter.enqueue(CALL(() -> executeRequest(request, onSuccess, onError)));
    }

    public function executeRequest(request:Request, onSuccess:String->Void, onError:String->Void):Void {
        if (request.url.length == 0) throw new haxe.Exception("Can't have empty URL.");
        if (request.method == null) throw new haxe.Exception("Can't have empty Method.");
        
        var httpBuilder:HttpBuilder = new HttpBuilder();

        var parseAuth:Null<String> = null;
        if (monosodium.username != null && monosodium.api_token != null) parseAuth = (monosodium.username + ' : ' + Utility.censorString(monosodium.api_token));

        var userAgent = null;
        #if (sys || nodejs)
        userAgent = Constants.DEFAULT_USER_AGENT;
        httpBuilder.setHeader("User-Agent", userAgent);
        #end 

        if (monosodium.verboseMode) verboseTrace(request.verboseMessage, request.url, request.method, userAgent, parseAuth, request.params);

        if (monosodium.username != null && monosodium.api_token != null) {
			httpBuilder.setHeader("Authorization", "Basic " + 
            Base64.encode(Bytes.ofString(monosodium.username 
            + ":" + monosodium.api_token)));
		}

        if (request.body != null) {
            httpBuilder.setPostData(request.body);
        }

        if (request.headers != null) { 
            var dynamicHeader:DynamicAccess<Dynamic> = request.headers;
            for (field => value in dynamicHeader) {
                httpBuilder.setHeader(field, Std.string(value));    
            }    
        }
            
        httpBuilder.setParam('v1', 'true'); // Temporary solution

        if (request.params != null) { 
            var dynamicParam:DynamicAccess<Dynamic> = request.params;
            for (field => value in dynamicParam) {
                httpBuilder.setParam(field, Std.string(value));
            }    
        }

        httpBuilder.onData = (data:String) -> {
            onSuccess(data);
        }

        httpBuilder.onError = (err:String) -> {
            onError(err);
        }
        
        httpBuilder.onStatus = (status:String) -> {
            if (monosodium.verboseMode) Utility.verboseTrace('Status code: $status');
        }

        httpBuilder.customRequest(request.url, request.method);
    }
     
   function verboseTrace(verboseMessage:String, url:String, method:HttpMethod, userAgent:String, auth:Null<String>, params:Dynamic) {
        if (verboseMessage != null) Utility.verboseTrace(verboseMessage);

        Utility.verboseTrace('Setting HTTP URL: ' + url);

        Utility.verboseTrace('Setting HTTP Method: ' + method);
        
        if (userAgent != null) Utility.verboseTrace('Setting User Agent: ' + userAgent);
    
        if (auth != null) Utility.verboseTrace('Setting Auth: ' + auth);

        if (params != null) Utility.verboseTrace('Setting Params: ' + Json.stringify(params));
    }

}