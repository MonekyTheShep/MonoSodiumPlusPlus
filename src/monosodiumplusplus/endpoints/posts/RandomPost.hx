package monosodiumplusplus.endpoints.posts;

import haxe.DynamicAccess;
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

        for (tag in randomPostQuery.tags) {
            if (StringTools.trim(tag).length == 0) throw new haxe.Exception("Can't have empty tag");
        }
       
        var combineTags = randomPostQuery.tags.join(" ");

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Random Post',
            params: {tags: combineTags},
            method: Get
        };

	}
}
