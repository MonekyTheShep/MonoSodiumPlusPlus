package monosodiumplusplus;


import monosodiumplusplus.endpoints.posts.RandomPost;
import monosodiumplusplus.endpoints.posts.Post;
import monosodiumplusplus.endpoints.posts.Posts;

enum abstract MonosodiumFlavor(String) from String to String {
    final E621:MonosodiumFlavor = "e621";
    final E926:MonosodiumFlavor = "e926";
}

/**
 * Entry point to the MonoSodiumPlusPlus (e621) wrapper
 * 
 * 
 * 
 * @see https://e621.wiki
 */


class MonoSodiumPlusPlus {
    
    public var username:String;
    public var api_token:String;
    var monsodiumType:MonosodiumFlavor;

    public var posts:Posts;
    public var post:SinglePost;
    public var randomPost:RandomPost;
    public var verboseMode:Bool;
    

    /**
     * Constructor
     * @param monosodiumType place MonosodiumFlavor.E621 here if you want to use E621 (NSFW) version.
     */

    public function new(?monosodiumType:MonosodiumFlavor = MonosodiumFlavor.E926) {
        this.monsodiumType = monosodiumType;

        this.posts = new Posts(this);
        this.post = new SinglePost(this);
        this.randomPost = new RandomPost(this);
    }
    
    /**
     * return the current API url receiver
     */

    public function getUrl():String {

        var url:String;
        switch (this.monsodiumType) {
            case E621: 
                url = 'https://$E621.net';
            case E926:
                url = 'https://$E926.net';
        }
        return url;
    }

    /**
     * Login to the API
     * @param username Username
     * @param api_token Api Token
     */

    public function login(username:String, api_token:String):Void {
        this.username = username;
        this.api_token = api_token;
    }


}