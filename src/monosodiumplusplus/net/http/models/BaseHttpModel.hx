package monosodiumplusplus.net.http.models;

import haxe.Json;

class BaseHttpModel {
    public var name:String;
    public var value:String;

    public function new(name:String, value:String) {
        this.name = name;
        this.value = value;
    }

	@:to public function toString():String {
		return Json.stringify({name: name, value: value});
	}
}