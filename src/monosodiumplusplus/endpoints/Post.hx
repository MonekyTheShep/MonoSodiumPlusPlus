package monosodiumplusplus.endpoints;

import haxe.crypto.Base64;
import haxe.io.Bytes;
import monosodiumplusplus.endpoints.schemas.PostsSchema;
import haxe.Json;

class SinglePost extends EndPoint {   
    public function search(id:String, onSuccess:PostSchema->Void, onError:String->Void):Void { 

        var url = monosodium.getUrl() + Routes.PostById(id);

        if (this.monosodium.verboseMode) {
            trace("Fetching Single Post:", id);
        }

        setParam("id", id);
        setHeader("User-Agent", Constants.DEFAULT_USER_AGENT);

        request(url, data -> {
            var postData:PostSchema;
            postData = Json.parse(data);
            onSuccess(postData);
        }, err -> {
             onError("Failed to request data;");
        }, false);
        
    }

}