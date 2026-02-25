package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;
import monosodiumplusplus.endpoints.posts.query.RandomPostQuery;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;

/**
* Random Post endpoint. 
*/

class RandomPost extends EndPoint {
    /**
    * Search Random Post EndPoint
    * @param onSuccess Callback function that receives the single post.
    * @param onError Callback function that receives the error message.
    */

    @:executeRequestApi
	public function search(randomPostQuery:RandomPostQuery, onSuccess:SinglePostSchema->Void, onError:String->Void):Void {
		final url:String = monosodium.getUrl() + Routes.RandomPost;
        var params:Map<String, String> = new Map<String, String>();

         if (randomPostQuery.tags.length > 0) {
            var combineTags:String = randomPostQuery.tags.join(" ");
            params["tags"] = combineTags;
        }

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Random Post',
            params: params,
            method: Get
        };

	}
}
