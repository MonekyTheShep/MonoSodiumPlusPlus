package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;
import monosodiumplusplus.endpoints.posts.query.MultiPostQuery;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;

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

        for (tag in multiPostQuery.tags) {
            if (StringTools.trim(tag).length == 0) throw new haxe.Exception("Can't have empty tag");
        }
       
        var combineTags = multiPostQuery.tags.join(" ");

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Multiple Posts',
            params: {limit : multiPostQuery.limit, page: multiPostQuery.page, tags: combineTags},
            method: Get
        };

    }
}