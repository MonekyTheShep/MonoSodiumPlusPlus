package monosodiumplusplus;


class RateLimiter {
    
    var rate:Int;
    var capacity:Int;
    var tokens:Float;
    var lastCheck:Float;
    

    public function new(rate:Int, capacity:Int) {
        this.rate = rate;
        this.capacity = capacity;
        this.tokens = capacity;
        this.lastCheck = haxe.Timer.stamp();
    }

    public function acquire():Void {
        // time currently in monotonic time
        var now = haxe.Timer.stamp();

        // find difference between now and last checked. so how much time has passed since last check
        var elapsed = now - lastCheck;
        // last checked time
        lastCheck = now;

        // work out number of tokens currently. It must be smaller than the max capacity
        tokens = Math.min(capacity, tokens + elapsed * rate);


        // remove a token from the tocken bucket
        if (tokens >= 1) {
            tokens -= 1;
            return;
        }

        //  how many seconds you need to wait until a new token appears in the bucket. then make it a delay until the token is filled.
        var waitTime = (1 - tokens) / rate;
        haxe.Timer.delay(acquire, Std.int(waitTime * 1000));

    }

}