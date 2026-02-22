package monosodiumplusplus.endpoints.base;

import monosodiumplusplus.net.EndPointRequestApi;

import monosodiumplusplus.MonoSodiumPlusPlus;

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