package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.posts.utility.PostUtility;
import haxe.DynamicAccess;
import monosodiumplusplus.endpoints.base.Endpoint;
import monosodiumplusplus.endpoints.posts.query.RandomPostQuery;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;

/**
* Random Post endpoint. 
*/

class RandomPost extends Endpoint {
    /**
    * Search Random Post EndPoint
    * @param randomPostQuery Query to send to API.
    * @param onSuccess Callback function that receives the single post.
    * @param onError Callback function that receives the error message.
    */

    @:executeRequestApi
	public function search(randomPostQuery:RandomPostQuery, onSuccess:SinglePostSchema->Void, onError:String->Void):Void {
        PostUtility.validateTags(randomPostQuery.tags);

		final url:String = monosodium.getUrl() + Routes.RandomPost;

        var combineTags = PostUtility.trimTags(randomPostQuery.tags).join(" ");

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Random Post',
            params: {tags: combineTags},
            method: Get
        };

	}
}
