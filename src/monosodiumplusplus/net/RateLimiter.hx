package monosodiumplusplus.net;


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


    function refill():Void {
        // time currently in monotonic time
        var now = haxe.Timer.stamp();

        // find difference between now and last checked. so how much time has passed since last check
        var elapsed = now - lastCheck;

        // work out number of tokens currently. It must be smaller than the max capacity
        var tokensEarned = elapsed * rate;

        if (tokensEarned > 0) {
             // last checked time
            lastCheck = now;
            tokens = Math.min(capacity, tokens + tokensEarned);
        }
        
    }

    public function allowRequest():Float {
        refill();

        // remove a token from the tocken bucket
        if (tokens >= 1) {
            tokens -= 1;
            return 0;
        } 

        var waitTime = (1 - tokens) / rate;
        
        return waitTime;
    }
}