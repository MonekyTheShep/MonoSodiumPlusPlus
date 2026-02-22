package monosodiumplusplus.endpoints.base;

import monosodiumplusplus.net.EndPointRequestApi;
import haxe.Json;
import haxe.http.HttpMethod;


import monosodiumplusplus.MonoSodiumPlusPlus;
import monosodiumplusplus.net.HttpBuilder;

// should i make it handle http?
class EndPoint {
    var monosodium:MonoSodiumPlusPlus;
    var requestApi:EndPointRequestApi;

    public function new(monosodium:MonoSodiumPlusPlus) {
        this.monosodium = monosodium;
        this.requestApi = new EndPointRequestApi(monosodium);
    }

    function buildParams():Map<String, String> {
        return [];
    }
}