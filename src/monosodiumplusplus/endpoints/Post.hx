package monosodiumplusplus.endpoints;

import haxe.crypto.Base64;
import haxe.io.Bytes;
import monosodiumplusplus.endpoints.schemas.PostsSchema;
import haxe.Json;

class SinglePost extends EndPoint {   
    public function search(id:String, onSuccess:PostSchema->Void, onError:String->Void):Void { 

        final url = monosodium.getUrl() + Routes.PostById(id);

        final verboseModeData:String = 'Fetching Single Post';
		(this.monosodium.verboseMode) ? trace(verboseModeData) : null;

        setParam("id", id);

        request(url, data -> {
            var postData:PostSchema;
            postData = Json.parse(data);
            // return data if it isnt null
            (postData != null) ? onSuccess(postData): onError("Failed to parse JSON!");
        }, err -> {
             onError("Failed to request data");
        }, false);
        
    }

}