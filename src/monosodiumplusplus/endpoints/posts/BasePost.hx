package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;
import haxe.DynamicAccess;

abstract class BasePost extends EndPoint {
	function validateTags(query:Dynamic) {
		var query:DynamicAccess<Dynamic> = query;

		for (key in query.keys()) {
			if (key == "tags") {
				var tags:Array<String> = cast query.get(key);
				for (tag in tags) {
					if (StringTools.trim(tag).length == 0)
						throw new haxe.Exception("Can't have empty tag");
				}
			}
		}
	}
}
