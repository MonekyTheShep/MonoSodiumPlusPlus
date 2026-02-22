package monosodiumplusplus.net;

import haxe.io.BytesOutput;
import haxe.http.HttpMethod;
import haxe.Http;

#if js
import js.html.Headers;
import js.html.RequestInit;
#end

class HttpBuilder {
	var params:Map<String, String>;
	var header:Map<String, String>;
	var postData:Null<String>;
	var haxeHTTP:Http;

	public function new() {
		this.params = new Map<String, String>();
		this.header = new Map<String, String>();
	}

	public function customRequest(url:String, method:HttpMethod):Void {
		if (url.length < 0) throw "Can't have empty URL";

		#if sys
		haxeHTTP = new Http(url);

		for (paramName => paramValue in params) {
			haxeHTTP.setParameter(paramName, paramValue);
		}

		for (headerName => headerValue in header) {
			haxeHTTP.setHeader(headerName, headerValue);
		}

		if (postData != null && (method == Patch)) {
			haxeHTTP.setPostData(postData);
		}

		haxeHTTP.onError = function(err:Dynamic) {
			onError(err);
		}

		haxeHTTP.onStatus = function(status:Int) {
			onStatus(Std.string(status));
		}


		
		trace(method);
		var output:BytesOutput = new BytesOutput();
		
		haxeHTTP.customRequest(false, output, null, method);
		var bytes = output.getBytes();
        onData(bytes.toString());
		
		#end
		

		#if js
		// Builder Params
		var queryParams:Array<String> = [];
 		for (paramName => paramValue in params) {
			queryParams.push(paramName + "=" + StringTools.urlEncode(paramValue));
		}

		var queryString:String = queryParams.join("&");

		var concatenateUrl:String = url + ((queryString.length > 0) ? '?$queryString' : '');

		/**
			Build Headers with JS Header
			https://api.haxe.org/js/html/Headers.html
		**/ 
		var initialHeaders:Array<Array<String>> = [["User-Agent", Constants.DEFAULT_USER_AGENT], ["User-Agent", "application/json"]];
		var buildHeaders:Headers = new Headers(initialHeaders);

		for (headerName => headerValue in header) {
			buildHeaders.append(headerName, headerValue);
		}

		/**
			Build the Request with RequestInit
			https://api.haxe.org/js/html/RequestInit.html
		**/
		final options:RequestInit = {
			method: method,
		}

		if (postData != null  && (method == Patch)) {
			options.body = (untyped JSON).stringify(postData);
			buildHeaders.append("Content-Type", "application/json");
		}

		options.headers = buildHeaders;


		/**
			Haxe Extern exposes the fetch in Browser.
			Uses promises to return data.
			https://api.haxe.org/js/lib/Promise.html
		**/ 
		
		js.Browser.window.fetch(concatenateUrl, options).then(res ->  {
			if (!res.ok) {
      			onError('HTTP error! Status: ${res.status}'); 
    		}
			return res.text();
        }).then(data ->  {
            onData(data);
        }).catchError(err -> {
			onError(err);
		});
		#end
	}

	public function setParam(name:String, value:String):HttpBuilder {
		this.params[name] = value;
		return this;
	}

	public function setHeader(header:String, value:String):HttpBuilder {
		this.header[header] = value;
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
