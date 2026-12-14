package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.posts.query.RandomPostsQuery;
import monosodiumplusplus.endpoints.posts.utility.PostUtility;
import monosodiumplusplus.endpoints.posts.schemas.BasePost.Post;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.base.Endpoint;


/**
 * Posts endpoint
 */

class Posts extends Endpoint {

	/**
	 * Search Post EndPoint
	 * @param id The Post's ID you want to search.
	 * @param onSuccess Callback function that receives the single post.
	 * @param onError Callback function that receives the error message.
	 */

	@:executeRequestApi
	public function get(id:Int, onSuccess:Post->Void, onError:String->Void):Void {
		if (id < 0)
			throw new haxe.Exception("Invalid ID");
		final url:String = monosodium.currentUrl() + Routes.PostById(Std.string(id));

		var endpointRequest:Request = {
			url: url,
			params: {id: id},
			verboseMessage: 'Fetching Single Post',
			method: Get
		};
	}

    /**
	 * Search Post EndPoint
	 * @param randomPostsQuery The query of random post.
	 * @param onSuccess Callback function that receives the single post.
	 * @param onError Callback function that receives the error message.
	 */

	@:executeRequestApi
	public function random(randomPostsQuery:RandomPostsQuery, onSuccess:Post->Void, onError:String->Void):Void {
		PostUtility.validateTags(randomPostsQuery.tags);

		final url:String = monosodium.currentUrl() + Routes.RandomPost;

        var combineTags = PostUtility.trimTags(randomPostsQuery.tags).join(" ");

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Random Post',
            params: {tags: combineTags},
            method: Get
        };

	}
}