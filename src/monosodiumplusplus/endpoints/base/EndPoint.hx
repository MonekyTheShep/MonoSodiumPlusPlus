package monosodiumplusplus.endpoints.base;

import haxe.Json;
import haxe.http.HttpMethod;
import haxe.io.Bytes;
import haxe.crypto.Base64;

import monosodiumplusplus.MonoSodiumPlusPlus;
import monosodiumplusplus.net.HttpBuilder;


typedef EndPointRequest = {
    var url:String;
    var method:HttpMethod;
    var ?params:Map<String, String>;
    var ?endPointData:String;
}

// should i make it handle http?
class EndPoint {
    var monosodium:MonoSodiumPlusPlus;

    public function new(monosodium:MonoSodiumPlusPlus) {
        this.monosodium = monosodium;
    }
    
    function executeRequest(request:EndPointRequest, onSuccess:String->Void, onError:String->Void):Void {
        if (request.url.length == 0) throw "Can't have empty URL.";
        if (request.method == null) throw "Can't have empty Method.";

        var allowRequest:Float = monosodium.rateLimiter.allowRequest();
        if (allowRequest != 0) {
            onError('Rate limiter actived! Please slow down requests. Please wait $allowRequest seconds!');
            return;
        }
        
        var httpBuilder:HttpBuilder = new HttpBuilder();

        var parseAuth:Null<String> = null;
        if (monosodium.username != null && monosodium.api_token != null) parseAuth = (monosodium.username + ' : ' + Utility.censorString(monosodium.api_token));
        
        if (monosodium.verboseMode) verboseTrace(request.method, Constants.DEFAULT_USER_AGENT, parseAuth, request.params);

        httpBuilder.setHeader("User-Agent", Constants.DEFAULT_USER_AGENT);
        
        if (monosodium.username != null && monosodium.api_token != null) {
			httpBuilder.setHeader("Authorization", "Basic " + 
            Base64.encode(Bytes.ofString(monosodium.username 
            + ":" + monosodium.api_token)));
		}

        if (request.endPointData != null) {
            httpBuilder.setPostData(request.endPointData);
        }
            
        if (request.params != null) { 
            for (name => value in request.params) {
                httpBuilder.setParam(name, value);
            }    
        }

        httpBuilder.onData = (data:String) -> {
            onSuccess(data);
        }

        httpBuilder.onError = (err:String) -> {
            onError(err);
        }
        
        httpBuilder.onStatus = status -> {
            if (monosodium.verboseMode) {
                Utility.verboseTrace('Status code: $status');
            }
        }

        httpBuilder.customRequest(request.url, request.method);
    }

    function verboseTrace(method:HttpMethod, userAgent:String, auth:String, params:Map<String, String>) {
        Utility.verboseTrace('Setting HTTP Method: ' + method);
        Utility.verboseTrace('Setting User Agent: ' + userAgent);

        if (auth != null) {
            Utility.verboseTrace('Setting Auth: ' + auth);
        }

        if (params != null) {
            Utility.verboseTrace('Setting Params: ' + Json.stringify(params));
        }
    }

    function buildParams():Map<String, String> {
        return [];
    }

}