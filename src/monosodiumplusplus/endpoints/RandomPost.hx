package monosodiumplusplus.endpoints;

import monosodiumplusplus.endpoints.schemas.RandomPostSchema;
import haxe.crypto.Base64;
import haxe.io.Bytes;
import haxe.Json;

class RandomPost extends EndPoint {
	var tags:Array<String> = [];

	public function setTag(tag:String):RandomPost {
		this.tags.push(tag);
		return this;
	}

	public function removeTag(tag:String):RandomPost {
		if (this.tags.contains(tag)) {
			this.tags.remove(tag);
		}

		return this;
	}

	public function search(onSuccess:RandomPostSchema->Void, onError:String->Void):Void {
		var url:String = monosodium.getUrl() + Routes.RandomPost;

		if (this.monosodium.verboseMode) {
			trace("Fetching Random Post");
			trace("Tags:", tags);
		}

		setHeader("User-Agent", Constants.DEFAULT_USER_AGENT);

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
			onSuccess(postData);
		}, err -> {
			onError("Failed to request data;");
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
