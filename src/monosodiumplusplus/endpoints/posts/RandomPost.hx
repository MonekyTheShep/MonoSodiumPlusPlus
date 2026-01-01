package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.crypto.Base64;
import haxe.io.Bytes;
import haxe.Json;


/**
 * Random Post endpoint
 * 
 * 
 * @see https://e621.wiki
 */

class RandomPost extends EndPoint {
	var tags:Array<String> = [];

	/**
     * Add a tag
     * @param tag The tag you want to add to the list
	 * @see https://e621.net/wiki_pages/11250
     */
	public function setTag(tag:String):RandomPost {
		this.tags.push(tag);
		return this;
	}

	/**
     * Remove a tag
     * @param tag Remove a tag from the list
	 * @see https://e621.net/wiki_pages/11250
     */

	public function removeTag(tag:String):RandomPost {
		if (this.tags.contains(tag)) {
			this.tags.remove(tag);
		}

		return this;
	}

	/**
     * Search Random Post EndPoint
     * @param onSuccess Callback for the RandomPost data
	 * @param onError Callback for a string with the error 
     */

	public function search(onSuccess:RandomPostSchema->Void, onError:String->Void):Void {
		final url:String = monosodium.getUrl() + Routes.RandomPost;

		final verboseModeData:String = 'Fetching Random Post\nTags: $tags';
		(this.monosodium.verboseMode) ? trace(verboseModeData) : null;

		if (tags.length > 0) {
			var combineTags:String = tags.join(" ");
			setParam("tags", combineTags);
		}

        // Dynamically reflect the random post data into the data because the random post schematic is shit
		request(url, data -> {
			var postData:Dynamic = {};
			var jsonData:Dynamic = Json.parse(data);

			for (field in Reflect.fields(jsonData)) {
				var value = Reflect.getProperty(jsonData, field);
				Reflect.setField(postData, field, value);
				// trace("field " + field + ": value=" + value + " type=" + Type.typeof(value));
			}
			(postData != null) ? onSuccess(postData): onError("Failed to parse JSON!");
		}, err -> {
			onError("Failed to request data");
		}, false);

		// request(url, data -> {
		// 	var postData:RandomPostSchema;
		// 	postData = Json.parse(data);
		// 	onSuccess(postData);
		// }, err -> {
		// 	onError("Failed to request data;");
		// }, false);
	}
}
