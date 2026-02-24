package monosodiumplusplus;


import monosodiumplusplus.net.endpoint.RequestApi;
import monosodiumplusplus.endpoints.posts.RandomPost;
import monosodiumplusplus.endpoints.posts.SinglePost;
import monosodiumplusplus.endpoints.posts.MultiPost;
import monosodiumplusplus.net.utility.RateLimiter;

/**
* Mirrors for the E621/E926 wrapper
*/

enum abstract MonosodiumFlavor(String) from String to String {
    final E621:MonosodiumFlavor = "e621";
    final E926:MonosodiumFlavor = "e926";
}

/**
* Entry point to E621/E926 wrapper
*/

@:build(monosodiumplusplus.macros.LazyInitialiser.build())

class MonoSodiumPlusPlus {
    public var username:String;
    public var api_token:String;
    var monsodiumType:MonosodiumFlavor;
    var requestApi:RequestApi;

    @:lazyInitialise public var posts:MultiPost;
    @:lazyInitialise public var post:SinglePost;
    @:lazyInitialise public var randomPost:RandomPost;
    public var verboseMode:Bool;

    /**
    * Constructor
    * @param monosodiumType place MonosodiumFlavor.E621 here if you want to use E621 (NSFW) version.
    */

    public function new(?monosodiumType:MonosodiumFlavor = MonosodiumFlavor.E926) {
        this.monsodiumType = monosodiumType;
        this.requestApi = new RequestApi(this);
    }
    
    /**
    * return the current API URL receiver
    * @return The current wrapper URL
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