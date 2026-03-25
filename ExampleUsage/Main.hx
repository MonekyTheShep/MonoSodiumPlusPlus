package;

import monosodiumplusplus.MonoSodiumPlusPlus;

// TODO error checking
// API key
class Main {
	static function main() {
		var monosodium:MonoSodiumPlusPlus = new MonoSodiumPlusPlus();
        monosodium.verboseMode = true; 

		// for e621 support add MonosodiumFlavor.E621 to the args of MonosodiumPlusPlus

		// monosodium.login("username", "api_token");

		// search individual post
		final POST_ID:Int = 5833293;

		monosodium.post.search(POST_ID, postData -> {
			trace("Single Post ID: ", postData.post.id);
		}
        , onError);

		// search multiple posts with tags
		final PAGE_NUMBER:Int = 1;
		final POST_LIMIT:Int = 20;

		monosodium.posts.search({tags: ["femboy", "-female"], page: PAGE_NUMBER, limit: POST_LIMIT}, 
		postsData -> {
			for (post in postsData.posts) {
				trace("Multi Post ID: ", post.id);
			}
		}
        , onError);

		// pull a random post with tags
		monosodium.randomPost.search({tags: ["femboy", "-female"]},
		postData -> {
			trace("Random Post ID: ", postData.post.id);
		}
        , onError);
	}

	static function onError(err) {
		trace(err);
	}
}
