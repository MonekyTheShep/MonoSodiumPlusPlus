package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;

class BasePost extends EndPoint{
    var tags:Array<String> = [];

    /**
    * Add a tag
    * @param tag The tag you want to add to array of tags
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
    * @param tag Remove a tag from the array of tags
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

    /**
    * Return a iterator to tags in array.
    * @return Iterator of tags.
    */

    public function getTags():Iterator<String> {   
        return tags.iterator();
    }

    function buildParams():Map<String, String> {
        return [];
    }

}