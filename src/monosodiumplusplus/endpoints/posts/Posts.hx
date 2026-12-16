package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.posts.schemas.BasePost;
import monosodiumplusplus.endpoints.posts.query.PostsQuery;
import monosodiumplusplus.endpoints.posts.query.RandomPostsQuery;
import monosodiumplusplus.endpoints.posts.utility.PostUtility;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.base.Endpoint;

/**
 * Posts endpoint
 */

class _Posts extends Endpoint {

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

    @:executeRequestApi
    public function fetchPosts(postsQuery:PostsQuery, onSuccess:Array<BasePost>->Void, onError:String->Void):Void {
        final validLimit = (0 <= postsQuery.limit) && (postsQuery.limit <= 320);
        if (!validLimit) {
            throw new haxe.Exception("Can only set limit between 0-320");
        } 

        final validPage = (0 < postsQuery.page) && (postsQuery.page <= 750);
        if (!validPage) {
            throw new haxe.Exception("Can only set page number between 1-750");
        }
        
        PostUtility.validateTags(postsQuery.tags);

        final url:String = monosodium.currentUrl() + Routes.Posts;

        var combineTags = PostUtility.trimTags(postsQuery.tags).join(" ");

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Multiple Posts',
            params: {limit : postsQuery.limit, page: postsQuery.page, tags: combineTags},
            method: Get
        };
    }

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