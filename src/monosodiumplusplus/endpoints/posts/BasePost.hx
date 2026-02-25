package monosodiumplusplus.endpoints.posts;

import monosodiumplusplus.endpoints.base.EndPoint;

class BasePost extends EndPoint{
    var tags:Array<String> = [];

    /**
    * Add a tag
    * @param tag The tag you want to add to array of tags
    */

    public function setTag(tag:String):BasePost {
        if (StringTools.trim(tag).length == 0) {
            throw new haxe.Exception("Cant have empty tag value");
        }

        if (!tags.contains(tag)) {
            this.tags.push(tag);
        } else {
            throw new haxe.Exception("Cant contain duplicate tag!");
        }
        return this;
    }
    
    /**
    * Remove a tag
    * @param tag Remove a tag from the array of tags
    */

    public function removeTag(tag:String):BasePost {
        if (StringTools.trim(tag).length == 0) {
            throw new haxe.Exception("Cant have empty tag value");
        }

        if(this.tags.contains(tag)) {
            this.tags.remove(tag);
        }
        
        return this;
    }

    /**
    * Clear all tags from array
    */

    public function clearTags():Void {   
        tags.resize(0);
    }

    /**
    * Return a iterator to tags in array.
    * @return Iterator of tags.
    */

    public function getTags():Iterator<String> {   
        return tags.iterator();
    }

}