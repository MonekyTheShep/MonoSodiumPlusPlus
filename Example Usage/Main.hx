package;


import monosodiumplusplus.MonoSodiumPlusPlus;
import monosodiumplusplus.RateLimiter;
// TODO error checking
// API key
class Main {
    static function main() {
        var api:MonoSodiumPlusPlus = new MonoSodiumPlusPlus();
        

        api.posts
            .setTag("solo")
            .setTag("femboy")
            .setTag("rating:safe")
            .setLimit(5)
            .setPage(1);


        api.posts.search(
            postData -> {   
                for (post in postData.posts) {
                    trace("Post url", post.file.url);
                }
                    
            }
        , err -> trace("Error: " + err));


        api.randomPost
        .setTag("solo")
        .setTag("-female")
        .setTag("femboy")
        .setTag("curvy_figure");


        var rateLimiter = new RateLimiter(2, 100);
        
        for (i in 0...100) {
            rateLimiter.acquire();
            api.randomPost.search(
                postData -> {   
                    trace(postData.file_url);      
                }
            , err -> trace("Error: " + err));       
        }
    }   
}

