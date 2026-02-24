package monosodiumplusplus.macros;

import haxe.macro.Context;
import haxe.macro.Expr;

using Lambda;

/**
	Lazy initialising is the process of creating an instance of an object when it is needed.
	In the context of the endpoint each endpoint is an instance of itself which is injected 
	with the information of the current monosodium instance. This macro creates the getters
	for each endpoint field respective. This allows for better memory usage as each endpoint 
	instance does not need to be loaded into memory. This also effectively makes each endpoint 
	instance a singleton from within the monosodium instance.
**/

class LazyInitialiser {
	macro static public function build():Array<Field> {
		final fields = Context.getBuildFields();
		final newFields:Array<Field> = [];

		for (field in fields) {
			var meta = field.meta;

			if (meta.exists(m -> m.name == ":lazyInitialise")) {
				switch field.kind {
					case FVar(type, e):
						// add meta and change field to property getter and no setter
						// isVar is not needed but it makes sure the property can be accessed by macros and reflect.
						field.meta.push({name: ":isVar", pos: field.pos});
						field.meta.push({name: ":keep", pos: field.pos});
						field.kind = FProp("get", "never", type);

						// Get the type of the getter/setter to place inside of getter.
						final typePath:TypePath = switch type {
							case TPath(p): p;
							default: Context.error("@:lazy requires an explicit type", field.pos);
						};

						final name:String = field.name;
						final backendField:String = '_' + name;

						// Push backend field
						newFields.push({
							name: backendField,
							access: [APrivate],
							kind: FVar(type, null),
							pos: field.pos,
							meta: [
								{
									name: ":keep",
									pos: field.pos
								},
							]
						});

						// Create getter for field
						newFields.push({
							name: "get_" + name,
							kind: FFun({
								args: [],
								ret: type,
								expr: macro {
									if (this.$backendField == null) {
										this.$backendField = new $typePath(this, requestApi);
									}
									return this.$backendField;
								}
							}),
							pos: field.pos
						});

					default:
						Context.error("Can't use @:lazyInitialise on non variable field.", field.pos);
						break;
				}
			}
		}

		// Return new fields and modified fields
		return fields.concat(newFields);
	}
}
