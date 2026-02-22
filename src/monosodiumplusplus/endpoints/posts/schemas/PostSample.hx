package monosodiumplusplus.endpoints.posts.schemas;

typedef PostSample = {
    var has:Bool;
    var height:Null<Int>;
    var width:Null<Int>;
    var url:Null<String>;
    var alternates:PostSampleAlternate;
}

typedef PostSampleAlternate = {
    var has:Bool;
    var original:SampleAlternateOriginal;
    var variants:SampleVariants;
    var samples:PostAlternativeSample;
}

typedef SampleAlternateOriginal = {
    var fps:Int;
    var codec:String;
    var size:Int;
    var width:Int;
    var height:Int;
    var url:String;
}

typedef SampleVariants = {
    var webm:SampleVariantsWebm;
    var mp4:SampleVariantsMP4;
}

typedef SampleVariantsWebm = {
    var fps:Float;
    var codec:String;
    var size:Float;
    var height:Int;
    var width:Int;
    var url:String;
}

typedef SampleVariantsMP4 = {
    var fps:Float;
    var codec:String;
    var size:Float;
    var height:Int;
    var width:Int;
    var url:String;
}

typedef PostAlternativeSample = {
    var p480:Sample480p;
    var p720:Sample720p;
}

typedef Sample480p = {
    var fps:Float;
    var codec:String;
    var size:Float;
    var height:Int;
    var width:Int;
    var url:String;
}

typedef Sample720p = {
    var fps:Float;
    var codec:String;
    var size:Float;
    var height:Int;
    var width:Int;
    var url:String;  
}