package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;
import monosodiumplusplus.endpoints.posts.query.MultiPostQuery;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;
import haxe.Json;

/**
* Multi Post endpoint
*/

class MultiPost extends EndPoint {
    /**
    * Search Multi Post EndPoint
    * @param pageNumber Page number between 1-750
    * @param postLimit Post limit between 0-320
    * @param onSuccess Callback function that receives the multiple posts.
    * @param onError Callback function that receives the error message.
    */

    @:executeRequestApi
    public function search(multiPostQuery:MultiPostQuery, onSuccess:MultiPostSchema->Void, onError:String->Void):Void {
        final validLimit = (0 <= multiPostQuery.limit) && (multiPostQuery.limit <= 320);
        if (!validLimit) {
            throw new haxe.Exception("Can only set limit between 0-320");
        } 

        final validPage = (0 < multiPostQuery.page) && (multiPostQuery.page <= 750);
        if (!validPage) {
            throw new haxe.Exception("Can only set page number between 1-750");
        }
        
        final url:String = monosodium.getUrl() + Routes.Posts;

        var params:Map<String, String> = new Map<String, String>();

        params["limit"] = Std.string(multiPostQuery.limit);
        params["page"] = Std.string(multiPostQuery.page);

         if (multiPostQuery.tags.length > 0) {
            var combineTags:String = multiPostQuery.tags.join(" ");
            params["tags"] = combineTags;
        }

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Multiple Posts',
            params: params,
            method: Get
        };

    }
}