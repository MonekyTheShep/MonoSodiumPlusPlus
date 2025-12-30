package monosodiumplusplus.endpoints;


import haxe.crypto.Base64;
import haxe.io.Bytes;

import monosodiumplusplus.endpoints.schemas.PostsSchema;

import haxe.Json;





class Posts extends EndPoint{
    var tags:Array<String> = [];
    var ratings:Array<String> = [];
    var limit:String;
    var page:String;

    public function setTag(tag:String):Posts {
        this.tags.push(tag);
        return this;
    }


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

    public function setPage(page:Int):Posts {
        this.page = Std.string(page);
        return this;
    }

    public function setLimit(limit:Int):Posts {
        this.limit = Std.string(limit);
        return this;
    }

    public function search(onSuccess:PostsSchema->Void, onError:String->Void):Void {


        
        var url:String = monosodium.getUrl() + Routes.Posts;

                
        if (this.monosodium.verboseMode) {
            trace("Fetching Posts");
            trace("Tags:", tags);
            trace("Page Number:", page);
            trace("Page Limit", limit);
        }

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
        
        setHeader("User-Agent", Constants.DEFAULT_USER_AGENT);

 
        request(url, data -> {
            var postData:PostsSchema;
            postData = Json.parse(data);
            onSuccess(postData);
        }, err -> {
             onError("Failed to request data;");
        }, false);
    }
}