package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;
import haxe.DynamicAccess;

abstract class BasePost extends EndPoint {
	function validateTags(query:Dynamic) {
		var dynamicQuery:DynamicAccess<Dynamic> = query;

		for (key in dynamicQuery.keys()) {
			if (key == "tags") {
				var tags:Array<String> = cast dynamicQuery.get(key);
				for (tag in tags) {
					if (StringTools.trim(tag).length == 0)
						throw new haxe.Exception("Can't have empty tag");
				}
			}
		}
	}

    function trimTags(tags:Array<String>):Array<String> {
        return tags.map(tag -> StringTools.replace(tag, " ", ""));
    }
}
