# MonoSodiumPlusPlus

<img src="https://static1.e621.net/data/mascots/4aad3e01ade263ce41dfcce6b2a69115.png" alt="Matter" width="30%" />

Basic e621 wrapper in haxe.
This library is not thread safe. 


> [!IMPORTANT]
> **Warning:** This library defaults to the e926 (sfw version). Changing the arguments may expose adult content. Use responsibly.


# TODO

```
Custom requests for PATCH and DELETE
```

# Example Usage
```haxe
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
	trace(posts.post.id);
}, onError);

// Fetch multiple post
final PAGE_NUMBER:Int = 1;
final POST_LIMIT:Int = 20;

monosodium.posts.fetchPosts({tags: ["femboy", "-female"], page: PAGE_NUMBER, limit: POST_LIMIT}, posts -> {
	for (post in posts.posts)
	{
		trace(post.id);
	}
}, onError);

// Fetch random post
monosodium.posts.fetchRandom({tags: ["femboy", "-female"]}, posts -> {
	trace(posts.post.id);
}, onError);

```
