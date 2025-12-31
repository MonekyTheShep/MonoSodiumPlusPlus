package monosodiumplusplus.endpoints;

import haxe.io.Bytes;
import haxe.crypto.Base64;
import haxe.Http;
import haxe.Json;

import monosodiumplusplus.MonoSodiumPlusPlus;

// should i make it handle http?
class EndPoint {
    var params = new Map<String, String>();
    var header = new Map<String, String>();
    var monosodium:MonoSodiumPlusPlus;

    public function new(monosodium:MonoSodiumPlusPlus) {
        this.monosodium = monosodium;
    }

    public function request(url:String, onSuccess:String->Void, onError:String->Void, method:Bool):Void {
        var haxeHTTP:Http = new Http(url);

        final verboseModeData:String = 'Url Receiver: $url';
		(this.monosodium.verboseMode) ? trace(verboseModeData) : null;

        if (monosodium.username != null && monosodium.api_token != null) {
			setHeader("Authorization", "Basic " + Base64.encode(Bytes.ofString(monosodium.username + ":" + monosodium.api_token)));
		}

        setHeader("User-Agent", Constants.DEFAULT_USER_AGENT);

        for (name => value in params) {
            (monosodium.verboseMode) ? trace("Setting Param:", name, value) : null;
            haxeHTTP.setParameter(name, value);
        }

        for (headerName => value in header) {
            (monosodium.verboseMode) ? trace("Setting Header:", headerName, value) : null;
            haxeHTTP.setHeader(headerName, value);
        }

        haxeHTTP.onData = function(data:String) {
           onSuccess(data);
        }

        haxeHTTP.onError = function(err:String) {

            trace("Error: " + err);
            
        };

        haxeHTTP.onStatus = function(status:Int) {

            trace("Status Code: " + status);
            
        };

        haxeHTTP.request(method);

    };

    public function customRequest():Void {
        
    }

    public function setParam(name:String, value:String):EndPoint {
        this.params[name] = value;
        return this;
    }

    public function setHeader(header:String, value:String):EndPoint {
        this.header[header] = value;
        return this;
    }

}