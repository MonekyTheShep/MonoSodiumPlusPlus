package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;
import monosodiumplusplus.endpoints.base.EndPoint;
import monosodiumplusplus.net.endpoint.Request;

/**
 * Post endpoint
 */

class SinglePost extends EndPoint {

	/**
	 * Search Post EndPoint
	 * @param id The Post's ID you want to search.
	 * @param onSuccess Callback function that receives the single post.
	 * @param onError Callback function that receives the error message.
	 */

	@:executeRequestApi
	public function search(id:Int, onSuccess:SinglePostSchema->Void, onError:String->Void):Void {
		if (id < 0)
			throw new haxe.Exception("Invalid ID");
		final url:String = monosodium.getUrl() + Routes.PostById(Std.string(id));

		var params:Map<String, String> = ["id" => Std.string(id)];

		var endpointRequest:Request = {
			url: url,
			params: params,
			verboseMessage: 'Fetching Single Post',
			method: Get
		};

	}

	/**
	 * Edit Post EndPoint
	 * @param id The Post's ID you want to edit.
	 * @param editPostSchema The post's schema you want to edit
	 * @param onSuccess Callback function that receives the single post you edited.
	 * @param onError Callback function that receives the error message.
	 */

	@:executeRequestApi
	public function edit(id:Int, editPost:EditPost, onSuccess:Post->Void, onError:String->Void):Void {
		if (id < 0)
			throw new haxe.Exception("Invalid ID");
		#if js
		throw haxe.exceptions.NotImplementedException;
		#end

		final url:String = monosodium.getUrl() + Routes.PostById(Std.string(id));

		var params:Map<String, String> = ["id" => Std.string(id)];

		var endpointRequest:Request = {
			url: url,
			params: params,
			verboseMessage: 'Fetching Single Post',
			method: Patch,
			body: Json.stringify(editPost)
		};
	}
}
