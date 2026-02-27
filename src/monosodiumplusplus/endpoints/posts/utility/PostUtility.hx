package monosodiumplusplus.endpoints.posts.utility;

import haxe.DynamicAccess;

class PostUtility {
	public static function validateTags(tags:Array<String>) {
		for (tag in tags) {
			if (StringTools.trim(tag).length == 0)
				throw new haxe.Exception("Can't have empty tag");
		}
	}

	public static function trimTags(tags:Array<String>):Array<String> {
		return tags.map(tag -> StringTools.replace(tag, " ", ""));
	}
}
