package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.posts.schemas.BasePost;
import monosodiumplusplus.endpoints.posts.query.PostsQuery;
import monosodiumplusplus.endpoints.posts.query.RandomPostsQuery;
import monosodiumplusplus.endpoints.posts.utility.PostUtility;
import monosodiumplusplus.endpoints.posts.schemas.BasePost.Posts;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.base.Endpoint;

/**
 * Posts endpoint
 */

class _Posts extends Endpoint {

	/**
	 * Search Post EndPoint
	 * @param id The Post's ID you want to search.
	 * @param onSuccess Callback function that receives the single post.
	 * @param onError Callback function that receives the error message.
	 */

	@:executeRequestApi
	public function fetchPost(id:Int, onSuccess:BasePost->Void, onError:String->Void):Void {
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
     * Search Multi Post EndPoint
     * @param multiPostQuery Query to send to API.
     * @param onSuccess Callback function that receives the multiple posts.
     * @param onError Callback function that receives the error message.
    */

    @:executeRequestApi
    public function fetchPosts(multiPostQuery:PostsQuery, onSuccess:Posts->Void, onError:String->Void):Void {
        final validLimit = (0 <= multiPostQuery.limit) && (multiPostQuery.limit <= 320);
        if (!validLimit) {
            throw new haxe.Exception("Can only set limit between 0-320");
        } 

        final validPage = (0 < multiPostQuery.page) && (multiPostQuery.page <= 750);
        if (!validPage) {
            throw new haxe.Exception("Can only set page number between 1-750");
        }
        
        PostUtility.validateTags(multiPostQuery.tags);

        final url:String = monosodium.currentUrl() + Routes.Posts;

        var combineTags = PostUtility.trimTags(multiPostQuery.tags).join(" ");

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Multiple Posts',
            params: {limit : multiPostQuery.limit, page: multiPostQuery.page, tags: combineTags},
            method: Get
        };
    }

    /**
	 * Search Post EndPoint
	 * @param randomPostsQuery The query of random post.
	 * @param onSuccess Callback function that receives the random post.
	 * @param onError Callback function that receives the error message.
	 */

	@:executeRequestApi
	public function fetchRandom(randomPostsQuery:RandomPostsQuery, onSuccess:BasePost->Void, onError:String->Void):Void {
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