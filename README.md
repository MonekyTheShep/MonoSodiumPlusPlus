# MonoSodiumPlusPlus
basic e621 wrapper in haxe.
<img src="https://upload.wikimedia.org/wikipedia/commons/thumb/8/8b/E621_logo.svg/960px-E621_logo.svg.png" alt="Matter" width="30%" style="float: left;" />

> [!IMPORTANT]
> **Warning:** This library defaults to the e926 (sfw version). Changing the args may expose adult content. Use responsibly.




# TODO

```
Authentication doesnt work since i messed up the header. I'll fix it on 31/12/25
More endpoints
```


# Rate Limiter

E621 api only allows up to 2 requests per second so use the rate limiter for large amounts of requests.
```haxe
// takes the token rate and the max tokens
var rateLimiter = new RateLimiter(2, 5);
// use a token
rateLimiter.acquire();
```

# Example Usage
```haxe
var monosodium:MonoSodiumPlusPlus = new MonoSodiumPlusPlus();

// for e621 support add MonosodiumFlavor.E621 to the args of MonosodiumPlusPlus

monosodium.login("username", "api_token");

// search individual post
monosodium.post.search(
        "5833293",
        postData -> {   
            trace("Post ID", postData.post.id);
            trace("Post Height", postData.post.file.height);
            trace("Post Width", postData.post.file.width);
            trace("Post File Size", postData.post.file.size);
            trace("Post File MD5", postData.post.file.md5);
            trace("Post Sample Height", postData.post.sample.height);
            trace("Post Sample Width", postData.post.sample.width);
            trace("Post Sample url", postData.post.sample.url);
            trace("Post alternates has", postData.post.sample.alternates.has);
         }
        , err -> trace("Error: " + err));

// search multiple posts from search
monosodium.posts
.setTag("-female")
  .setTag("femboy")
  .setLimit(5)
    .setPage(5);



monosodium.posts.search(
        postsData -> {
                for(post in postsData.posts) {
                        trace("Post Height", post.file.height);
                        trace("Post Width", post.file.width);
                        trace("Post File Size", post.file.size);
                        trace("Post File MD5", post.file.md5);
                        trace("Post Sample Height", post.sample.height);
                        trace("Post Sample Width", post.sample.width);
                        trace("Post Sample url", post.sample.url);
                        trace("Post alternates has", post.sample.alternates.has);
                    }
                 }
                , err -> trace("Error: " + err));


// pull a random post with tags
monosodium.randomPost
        .setTag("-female")
        .setTag("femboy");

monosodium.randomPost.search(
        postData -> {   
                trace("Post ID", postData.id);
                trace("Post url", postData.file_url);
        }
        , err -> trace("Error: " + err));

```
