package monosodiumplusplus.endpoints.posts;


import haxe.crypto.Base64;
import haxe.io.Bytes;

import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;



/**
 * Posts endpoint
 * 
 * 
 * @see https://e621.wiki
 */

class Posts extends EndPoint{
    var tags:Array<String> = [];
    var ratings:Array<String> = [];
    var limit:String;
    var page:String;

    /**
     * Add a tag
     * @param tag The tag you want to add to the list
	 * @see https://e621.net/wiki_pages/11250
     */

    public function setTag(tag:String):Posts {
        this.tags.push(tag);
        return this;
    }
    

    /**
     * Remove a tag
     * @param tag Remove a tag from the list
	 * @see https://e621.net/wiki_pages/11250
     */

    public function removeTag(tag:String):Posts {
        if(this.tags.contains(tag)) {
            this.tags.remove(tag);
        }
        
        return this;
    }

    // public function setRating(rating:Int):Posts {
    //     this.ratings.push(rating);
    //     return this;
    // }

    /**
     * Set a page
     * @param page page number
     */

    public function setPage(page:Int):Posts {
        this.page = Std.string(page);
        return this;
    }

    /**
     * Set a page limit
     * @param limit page limit
     */

    public function setLimit(limit:Int):Posts {
        this.limit = Std.string(limit);
        return this;
    }


    /**
     * Search Post EndPoint
     * @param onSuccess Callback for the Posts data
	 * @param onError Callback for a string with the error 
     */

    public function search(onSuccess:PostsSchema->Void, onError:String->Void):Void {


        
        final url:String = monosodium.getUrl() + Routes.Posts;

        final verboseModeData:String = 'Fetching Multiple Posts\nTags: $tags\nPage Number: $page\nPage Limit: $limit';
		(this.monosodium.verboseMode) ? trace(verboseModeData) : null;

       if (tags.length > 0) {
                var combineTags:String = tags.join(" ");
                setParam("tags", combineTags);
        }

        if (limit != null) {
            setParam("limit", limit);
        }

        if (page != null) {
            setParam("page", page);
        }

 
        request(url, data -> {
            var postData:PostsSchema;
            postData = Json.parse(data);
            (postData != null) ? onSuccess(postData): onError("Failed to parse JSON!");
        }, err -> {
             onError("Failed to request data");
        }, false);
    }
}