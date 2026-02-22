package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;

class BasePost extends EndPoint{
    var tags:Array<String> = [];

    /**
    * Add a tag
    * @param tag The tag you want to add to the list
    */

    public function setTag(tag:String):BasePost {
        if (tag.length == 0) {
            throw "Cant empty tag value";
        }

        this.tags.push(tag);
        return this;
    }
    
    /**
    * Remove a tag
    * @param tag Remove a tag from the list
    */

    public function removeTag(tag:String):BasePost {
        if (tag.length == 0) {
            throw "Cant empty tag value";
        }

        if(this.tags.contains(tag)) {
            this.tags.remove(tag);
        }
        
        return this;
    }

    function buildParams():Map<String, String> {
        return [];
    }

}