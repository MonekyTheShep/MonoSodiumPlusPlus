package monosodiumplusplus;

import haxe.PosInfos;

class Utility {
	@:noUsing public inline static function verboseTrace(message:Dynamic, ?posInfos:PosInfos):Void {
		final str:String = '[  monosodiumplusplus  |    VERBOSE    ] $message';
		#if js
		if (js.Syntax.typeof(untyped console) != "undefined" && (untyped console).log != null) 
			(untyped console).log(str);
		#elseif lua
		untyped __define_feature__("use._hx_print", _hx_print(str));
		#elseif sys
		Sys.println(str);
		#else
		throw new haxe.exceptions.NotImplementedException()
		#end
	}

	public static function censorString(string:String):String {
		if (string.length <= 1) return "*";
		var mask = StringTools.rpad(string.charAt(0), "*", string.length);
		return mask;	
	}
}
