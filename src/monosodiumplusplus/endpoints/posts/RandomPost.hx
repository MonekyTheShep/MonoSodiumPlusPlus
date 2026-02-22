package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.net.EndPointRequestApi;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;

/**
* Random Post endpoint. 
*/

class RandomPost extends BasePost {
    override function buildParams():Map<String, String> {
        var params:Map<String, String> = new Map<String, String>();
        if (tags.length > 0) {
            var combineTags:String = tags.join(" ");
            params["tags"] = combineTags;
        }
        return params;
    }

    /**
    * Search Random Post EndPoint
    * @param onSuccess Callback function that receives the PostSchema data
    * @param onError Callback function that receives the error message
    */

	public function search(onSuccess:PostSchema->Void, onError:String->Void):Void {
		final url:String = monosodium.getUrl() + Routes.RandomPost;

	    if (this.monosodium.verboseMode) Utility.verboseTrace('Fetching Random Post');

        var request:EndPointRequest = {
            url: url,
            params: buildParams(),
            method: Get
        };

        requestApi.executeRequest(request, data -> {
            try {
                var postData:PostSchema = Json.parse(data);
                // return data if it isnt null
                onSuccess(postData);
            } 
            catch (err:Dynamic){
                onError('Failed to parse JSON!');
            }
        }, err -> {
            onError('Failed to connect to HTTP url! ${err}');
        });

	}
}
