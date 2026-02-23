package monosodiumplusplus.net.models;

class BaseHttpModel {
    public var name:String;
    public var value:String;

    public function new(name:String, value:String) {
        this.name = name;
        this.value = value;
    }

	@:to public function toString():{name: String, value: String} {
		return {name: name, value: value};
	}
}