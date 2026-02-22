package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.net.EndPointRequestApi;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;

/**
* Multi Post endpoint
*/

class MultiPost extends BasePost {
    var limit(default, set):Int = 320;
    var page(default, set):Int = 1;

    function set_limit(newLimit) {
        if ((0 <= newLimit) && (newLimit <= 320)) {
            return limit = newLimit;
        } else {
            throw "Can only set limit between 0-320";
        }
    }

    function set_page(newPage) {
        if ((0 < newPage) && (newPage <= 750)) {
            return page = newPage;
        } else {
            throw "Can only set page number between 1-750";
        }
    }

    override function buildParams():Map<String, String> {
        var params:Map<String, String> = new Map<String, String>();
        if (tags.length > 0) {
            var combineTags:String = tags.join(" ");
            params["tags"] = combineTags;
        }

        params["limit"] = Std.string(limit);
        
        params["page"] =  Std.string(page);
        
        return params;
    }

    /**
    * Search Multi Post EndPoint
    * @param pageNumber Page number between 1-750
    * @param postLimit Post limit between 0-320
    * @param onSuccess Callback function that receives the PostSchema data
    * @param onError Callback function that receives the error message
    */

    public function search(pageNumber:Int = 1, postLimit:Int = 320, onSuccess:MultiPostSchema->Void, onError:String->Void):Void {
        final url:String = monosodium.getUrl() + Routes.Posts;

        if (this.monosodium.verboseMode) Utility.verboseTrace('Fetching Multiple Posts');

        limit = postLimit;
        page = pageNumber;

        var request:EndPointRequest = {
            url: url,
            params: buildParams(),
            method: Get
        };

        requestApi.executeRequest(request, data -> {
            try {
                var postData:MultiPostSchema = Json.parse(data);
                // return data if it isnt null
                onSuccess(postData);
            } 
            catch (err:Dynamic){
                onError('Failed to parse JSON!');
            }
        }, err -> {
            onError('Failed to connect to HTTP url! ${err}');
        });

    }
}