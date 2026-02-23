package monosodiumplusplus.net.http;


import monosodiumplusplus.net.http.models.Header;
import monosodiumplusplus.net.http.models.Param;

import haxe.http.HttpMethod;
#if sys
import haxe.io.BytesOutput;
import haxe.Http;
#end

#if (nodejs || js)
import js.html.Headers;
import js.html.URL;
import js.html.RequestInit;
import js.html.URLSearchParams;
import js.Browser;
#end

// TODO: Implement better Status and Error handling
class HttpBuilder {
	var params:Array<Param>;
	var headers:Array<Header>;

	var postData:Null<String>;

	public function new() {
		this.params = new Array<Param>();
		this.headers = new Array<Header>();
	}

	public function customRequest(url:String, method:HttpMethod):Void {
		if (url.length == 0) throw "Can't have empty URL";

		#if sys
		var haxeHTTP:Http = new Http(url);

		for (param in params) {
			haxeHTTP.setParameter(param.name, param.value);
		}

		for (header in headers) {
			haxeHTTP.setHeader(header.name, header.value);
		}

		if (postData != null && (method == Patch || method == Put || method == Post)) {
			haxeHTTP.setPostData(postData);
		}

		haxeHTTP.onError = (err:String) -> {
			onError(err);
		}

		haxeHTTP.onStatus = (status:Int) -> {
			onStatus(Std.string(status));
		}

		var output:BytesOutput = new BytesOutput();
		
		haxeHTTP.customRequest(false, output, null, method);
		var bytes = output.getBytes();
        onData(bytes.toString());
		
		#end
		

		#if (nodejs || js)
		// Build Params
		var parseUrl:URL = new URL(url);
		
 		for (param in params) {
			parseUrl.searchParams.append(param.name, param.value);
		}

		/**
			Build Headers with JS Header
			https://api.haxe.org/js/html/Headers.html
		**/ 

		var initialHeaders:Array<Array<String>> = [["Accept", "application/json"], ["User-Agent", Constants.DEFAULT_USER_AGENT]];
		var buildHeaders:Headers = new Headers(initialHeaders);

		for (header in headers) {
			buildHeaders.append(header.name, header.value);
		}

		/**
			Build the Request with RequestInit
			https://api.haxe.org/js/html/RequestInit.html
		**/
		final options:RequestInit = {
			method: method,
			headers: buildHeaders
		}

		if (postData != null  && (method == Patch || method == Put || method == Post)) {
			options.body = postData;
			buildHeaders.append("Content-Type", "application/json");
		}

		/**
			Haxe Extern exposes the fetch in Browser.
			Uses promises to return data.
			https://api.haxe.org/js/lib/Promise.html
		**/ 
		
		#if (!nodejs)
		Browser.window.fetch(parseUrl.href, options).then(res ->  {
			if (!res.ok) {
      			onError('HTTP error! Status: ${Std.string(res.status)}'); 
    		} else {
				onStatus(Std.string(res.status));
			}
			return res.text();
        }).then(data ->  {
            onData(data);
        }).catchError(err -> {
			onError(err);
		});
		#end

		trace(parseUrl.href);

		#if (nodejs)
		final p = untyped fetch(parseUrl.href, options);

		p.then(res ->  {
			if (!res.ok) {
      			onError('HTTP error! Status: ${Std.string(res.status)}'); 
    		} else {
				onStatus(Std.string(res.status));
			}
			return res.text();
        }).then(data ->  {
            onData(data);
        });

		untyped p["catch"](err -> {
			onError(err);
		});
		#end
		
		#end
	}

	public function setParam(name:String, value:String):HttpBuilder {
		params.push(new Param(name, value));
		return this;
	}

	public function setHeader(name:String, value:String):HttpBuilder {
		headers.push(new Header(name, value));
		return this;
	}

	public function setPostData(data:String):HttpBuilder {
		this.postData = data;
		return this;
	}

	public dynamic function onData(data:String):Void {}
	public dynamic function onError(err:String):Void {}
	public dynamic function onStatus(status:String):Void {}
}
