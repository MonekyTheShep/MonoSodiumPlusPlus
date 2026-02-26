package monosodiumplusplus.endpoints.posts.utility;

import haxe.DynamicAccess;

class PostUtility {
	public static function validateTags(query:Dynamic) {
		var dynamicQuery:DynamicAccess<Dynamic> = query;

		for (field => value in dynamicQuery) {
			if (field == "tags") {
				var tags:Array<String> = cast value;
				for (tag in tags) {
					if (StringTools.trim(tag).length == 0)
						throw new haxe.Exception("Can't have empty tag");
				}
			}
		}
	}

    public static function trimTags(tags:Array<String>):Array<String> {
        return tags.map(tag -> StringTools.replace(tag, " ", ""));
    }
}
