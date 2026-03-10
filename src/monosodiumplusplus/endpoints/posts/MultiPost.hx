package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.posts.utility.PostUtility;
import monosodiumplusplus.endpoints.base.Endpoint;
import monosodiumplusplus.endpoints.posts.query.MultiPostQuery;
import monosodiumplusplus.net.endpoint.Request;
import monosodiumplusplus.endpoints.posts.schemas.PostsSchema;

/**
* Multi Post endpoint
*/

class MultiPost extends Endpoint {
    /**
    * Search Multi Post EndPoint
    * @param multiPostQuery Query to send to API.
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
        
        PostUtility.validateTags(multiPostQuery.tags);

        final url:String = monosodium.getUrl() + Routes.Posts;

        var combineTags = PostUtility.trimTags(multiPostQuery.tags).join(" ");

        var endpointRequest:Request = {
            url: url,
            verboseMessage: 'Fetching Multiple Posts',
            params: {limit : multiPostQuery.limit, page: multiPostQuery.page, tags: combineTags},
            method: Get
        };

    }
}