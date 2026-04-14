package monosodiumplusplus.macros;

import haxe.macro.Expr;
import haxe.macro.Context;

using Lambda;

class RequestMacro {
	macro static public function build():Array<Field> {
		final fields:Array<Field> = Context.getBuildFields();

		for (field in fields) {
			var meta = field.meta;
			if (!meta.exists(m -> m.name == ":executeRequestApi")) continue;

			switch (field.kind) {
					case FFun(f):
						switch (f.expr.expr) {
							case EBlock(exprs):
								exprs.push(macro requestApi.request(endpointRequest, data -> Endpoint.handleResponse(data, onSuccess, onError),
									err -> Endpoint.handleError(err, onError)));
							default:
						}
					default:
                        Context.error("@:injectRequestApi can only be used on function fields!", field.pos);
				}
		}

		return fields;
	}
}
