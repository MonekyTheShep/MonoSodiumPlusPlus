package monosodiumplusplus.endpoints.posts.query;

import monosodiumplusplus.endpoints.posts.query.BasePostQuery;

typedef MultiPostQuery = {
    >BasePostQuery,
    var limit:Int;
    var page:Int;
}