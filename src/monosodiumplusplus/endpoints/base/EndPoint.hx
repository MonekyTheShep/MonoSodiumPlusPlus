package monosodiumplusplus.endpoints.base;

import haxe.Json;
import monosodiumplusplus.net.endpoint.RequestApi;
import monosodiumplusplus.MonoSodiumPlusPlus;

@:autoBuild(monosodiumplusplus.macros.RequestMacro.build())

class EndPoint {
	var monosodium:MonoSodiumPlusPlus;

	var requestApi:RequestApi;

	public function new(monosodium:MonoSodiumPlusPlus, requestApi:RequestApi) {
		this.monosodium = monosodium;
		this.requestApi = requestApi;
	}

	function buildParams():Map<String, String> {
		return [];
	}

	function handleResponse<T>(data:String, onSuccess:T->Void, onError:String->Void):Void {
		try {
			var parsed:T = Json.parse(data);
			onSuccess(parsed);
		} catch (err:Dynamic) {
			onError('Failed to parse JSON!');
		}
	}

	function handleError(err:String, onError:String->Void) {
		onError('Failed to connect to HTTP url! ${err}');
	}
}
