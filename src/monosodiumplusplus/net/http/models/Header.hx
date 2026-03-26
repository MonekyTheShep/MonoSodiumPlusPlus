package monosodiumplusplus.net.http.models;

import haxe.Json;

@:forward(name, value)
abstract Header(BaseHttpModel) {
    inline public function new(name:String, value:String) {
        this = new BaseHttpModel(name, value);
    }
   
    @:to public function toString() {
        return Json.stringify({name: this.name, value: this.value});
    }
}