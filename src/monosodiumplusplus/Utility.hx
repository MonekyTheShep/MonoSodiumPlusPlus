package monosodiumplusplus;

import haxe.PosInfos;

class Utility {
	@:noUsing public inline static function verboseTrace(message:Dynamic, ?posInfos:PosInfos):Void {
		final str:String = '[  monosodiumplusplus  |    VERBOSE    ] $message';
		#if js
		js.Browser.console.log(str);
		#elseif lua
		untyped __define_feature__("use._hx_print", _hx_print(str));
		#elseif sys
		Sys.println(str);
		#else
		throw new haxe.exceptions.NotImplementedException()
		#end
	}

	public static function censorString(string:String):String {
		if (string.length == 0)
			return "";

        // if its 1 character just return *
		if (string.length <= 1)
			return "*";

		var censor:StringBuf = new StringBuf();

        // add the first char to the censor string
		censor.add(string.charAt(0));

        // add the rest as *
		for (i in 1...string.length)
			censor.add("*");

		return censor.toString();
	}
}
