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

		// Fetch individual post
		final POST_ID:Int = 5833293;

		monosodium.posts.fetchPost(POST_ID, posts -> {
			trace(posts.id);
		}, onError);

		// Fetch multiple post
		final PAGE_NUMBER:Int = 1;
		final POST_LIMIT:Int = 20;

		monosodium.posts.fetchPosts({tags: ["femboy", "-female"], page: PAGE_NUMBER, limit: POST_LIMIT}, posts -> {
			for (post in posts)
			{
				trace(post.id);
				trace(post.files.sample.jpg);
			}
		}, onError);

		// Fetch random post
		monosodium.posts.fetchRandom({tags: ["femboy", "-female"]}, posts -> {
			trace(posts.id);
		}, onError);
	}
}
