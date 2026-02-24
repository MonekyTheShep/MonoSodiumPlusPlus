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
	 * @param id The post's ID you want to search
	 * @param onSuccess Callback function that receives the PostSchema data
	 * @param onError Callback function that receives the error message
	 */
	public function search(id:Int, onSuccess:PostSchema->Void, onError:String->Void):Void {
		if (id < 0)
			throw "Invalid ID";
		final url:String = monosodium.getUrl() + Routes.PostById(Std.string(id));

		var params:Map<String, String> = ["id" => Std.string(id)];

		var endpointRequest:Request = {
			url: url,
			params: params,
			verboseMessage: 'Fetching Single Post',
			method: Get
		};

		
        requestApi.request(endpointRequest, 
        data -> handleResponse(data, onSuccess, onError), 
        err -> handleError(err, onError));
	}

	/**
	 * Edit Post EndPoint
	 * @param id The post's ID you want to search
	 * @param editPostSchema The post's schema you want to edit
	 * @param onSuccess Callback function that receives the PostSchema data
	 * @param onError Callback function that receives the error message
	 */
	public function edit(id:Int, editPostSchema:EditPost, onSuccess:PostSchema->Void, onError:String->Void):Void {
		if (id < 0)
			throw "Invalid ID";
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
			body: Json.stringify(editPostSchema)
		};

        requestApi.request(endpointRequest, 
        data -> handleResponse(data, onSuccess, onError), 
        err -> handleError(err, onError));
	}
}
