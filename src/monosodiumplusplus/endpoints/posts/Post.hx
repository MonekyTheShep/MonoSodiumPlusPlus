package monosodiumplusplus.endpoints.posts;

import haxe.crypto.Base64;
import haxe.io.Bytes;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;


/**
 * Post endpoint
 * 
 * 
 * @see https://e621.wiki
 */


 
class SinglePost extends EndPoint {  
    
    /**
     * Search Post EndPoint
     * @param onSuccess Callback for the Post data
	 * @param onError Callback for a string with the error 
     */ 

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