package monosodiumplusplus.endpoints;


enum abstract Routes(String) from String to String {
    // Post endpoints
    // Static routes
    public static inline final RandomPost:Routes = "/posts/random.json";
    public static inline final Posts:Routes = "/posts.json";

    // Function for dynamic route
    public static inline function PostById(id:String):Routes {
        return '/posts/${id}.json';
    }

    // Artist endpoints
}


