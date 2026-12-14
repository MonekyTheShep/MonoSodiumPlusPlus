# MonoSodiumPlusPlus

<img src="https://static1.e621.net/data/mascots/4aad3e01ade263ce41dfcce6b2a69115.png" alt="Matter" width="30%" />

Basic e621 wrapper in haxe.
This library is not thread safe. 


> [!IMPORTANT]
> **Warning:** This library defaults to the e926 (sfw version). Changing the arguments may expose adult content. Use responsibly.


# TODO

```
Custom requests for PATCH and DELETE

Temporary fix for v2 API update.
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

// search individual post
final POST_ID:Int = 5833293;

monosodium.posts.get(POST_ID, posts -> {
	trace(posts.post.id);
}, onError);

monosodium.posts.random({tags: ["femboy", "-female"]}, posts -> {
	trace(posts.post.id);
}, onError);

```
