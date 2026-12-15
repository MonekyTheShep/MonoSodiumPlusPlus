package monosodiumplusplus.endpoints.posts.schemas;

import haxe.Int64;

typedef PostFilesMeta = {
    var md5:String;
    var ext:String;
    var size:Int64;
    var duration:Null<Float>;
    var has_sample:Bool;
}

typedef PostFilesOriginal = {
    var width:Int;
    var height:Int;
    var url:Null<String>;
}

typedef PostFilesPreview = {
    var width:Int;
    var height:Int;
    var jpg:Null<String>;
    var webp:Null<String>;
}

typedef PostFilesSample = {
    var width:Int;
    var height:Int;
    var jpg:Null<String>;
    var webp:Null<String>;
}

typedef PostSampleAlternate = {
    var fps:Float;
    var codec:Null<String>;
    var size:Int64;
    var width:Int;
    var height:Int;
    var url:Null<String>;
}

typedef PostVariants = {
    var webm:PostSampleAlternate;
    var mp4:PostSampleAlternate;
}

typedef PostSamples = {
    var p480:PostSampleAlternate;
    var p720:PostSampleAlternate;
}

typedef PostFilesVideo = {
    var has:Bool;
    var original:PostSampleAlternate;
    var variants:PostVariants;
    var samples:PostSamples;
}

typedef PostFiles = {
    var meta:PostFilesMeta;
    var original:PostFilesOriginal;
    var preview:PostFilesPreview;
    var sample:PostFilesSample;
    var video:PostFilesVideo;
}