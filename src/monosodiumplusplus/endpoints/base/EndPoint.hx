package monosodiumplusplus.endpoints.base;

import monosodiumplusplus.net.endpoint.RequestApi;

import monosodiumplusplus.MonoSodiumPlusPlus;

// should i make it handle http?
class EndPoint {
    var monosodium:MonoSodiumPlusPlus;
    var requestApi:RequestApi;

    public function new(monosodium:MonoSodiumPlusPlus) {
        this.monosodium = monosodium;
        this.requestApi = new RequestApi(monosodium);
    }

    function buildParams():Map<String, String> {
        return [];
    }
}