package;

import monosodiumplusplus.MonoSodiumPlusPlus;

class Main {
	static function main() {
		var monosodium:MonoSodiumPlusPlus = new MonoSodiumPlusPlus();
        monosodium.verboseMode = true; 

		// for e621 support add MonosodiumFlavor.E621 to the args of MonosodiumPlusPlus

		// monosodium.login("username", "api_token");

		function onError(err) {
			trace(err);
		}

		// search individual post
		final POST_ID:Int = 5833293;

		monosodium.posts.get(POST_ID, posts -> {
			trace(posts.post.id);
		}, onError);

		monosodium.posts.random({tags: ["femboy", "-female"]}, posts -> {
			trace(posts.post.id);
		}, onError);
	}
}
