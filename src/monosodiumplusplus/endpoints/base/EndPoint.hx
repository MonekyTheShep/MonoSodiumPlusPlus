package monosodiumplusplus.endpoints.base;

import haxe.Json;
import monosodiumplusplus.net.endpoint.RequestApi;
import monosodiumplusplus.MonoSodiumPlusPlus;

@:autoBuild(monosodiumplusplus.macros.RequestMacro.build())

class EndPoint {
	var monosodium:MonoSodiumPlusPlus;

	private var _requestApi:RequestApi;

	// Lazy initialise the request api so only one instance exists between endpoints.
	var requestApi(get, never):RequestApi;

	function get_requestApi():RequestApi {
		if (_requestApi == null) {
			_requestApi = new RequestApi(monosodium);
		}

		return _requestApi;
	}

	public function new(monosodium:MonoSodiumPlusPlus) {
		this.monosodium = monosodium;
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
