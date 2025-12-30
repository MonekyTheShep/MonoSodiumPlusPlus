package monosodiumplusplus.endpoints;


abstract Routes(String) from String to String {
    // Post endpoints
    // Static routes
    public inline static var RandomPost:Routes = "/posts/random.json";
    public inline static var Posts:Routes = "/posts.json";

    // Function for dynamic route
    public static function PostById(id:String):Routes {
        return "/posts/" + id + ".json";
    }

    // Artist endpoints
}


