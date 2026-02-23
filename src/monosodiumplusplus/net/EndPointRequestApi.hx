package monosodiumplusplus.net;

import haxe.http.HttpMethod;
import haxe.io.Bytes;
import haxe.crypto.Base64;
import haxe.Json;

typedef EndPointRequest = {
    var url:String;
    var method:HttpMethod;
    var ?params:Map<String, String>;
    var ?endPointData:String;
}


class EndPointRequestApi {
    var monosodium:MonoSodiumPlusPlus;

    public function new(monosodium:MonoSodiumPlusPlus) {
        this.monosodium = monosodium;
    }

    public function request(request:EndPointRequest, onSuccess:String->Void, onError:String->Void):Void {
        monosodium.rateLimiter.enqueue(CALL(() -> executeRequest(request, onSuccess, onError)));
    }

    public function executeRequest(request:EndPointRequest, onSuccess:String->Void, onError:String->Void):Void {
        if (request.url.length == 0) throw "Can't have empty URL.";
        if (request.method == null) throw "Can't have empty Method.";
        
        var httpBuilder:HttpBuilder = new HttpBuilder();

        var parseAuth:Null<String> = null;
        if (monosodium.username != null && monosodium.api_token != null) parseAuth = (monosodium.username + ' : ' + Utility.censorString(monosodium.api_token));
        
        if (monosodium.verboseMode) verboseTrace(request.method, Constants.DEFAULT_USER_AGENT, parseAuth, request.params);

        #if !js
        httpBuilder.setHeader("User-Agent", Constants.DEFAULT_USER_AGENT);
        #end 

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
        
        httpBuilder.onStatus = (status:String) -> {
            if (monosodium.verboseMode) Utility.verboseTrace('Status code: $status');
        }

        httpBuilder.customRequest(request.url, request.method);
    }

     
   function verboseTrace(method:HttpMethod, userAgent:String, auth:Null<String>, params:Map<String, String>) {
        Utility.verboseTrace('Setting HTTP Method: ' + method);
        #if !js
        Utility.verboseTrace('Setting User Agent: ' + userAgent);
        #end
        if (auth != null) Utility.verboseTrace('Setting Auth: ' + auth);

        if (Lambda.count(params) != 0) Utility.verboseTrace('Setting Params: ' + Json.stringify(params));
    }

}