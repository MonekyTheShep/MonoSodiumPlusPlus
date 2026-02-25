package monosodiumplusplus.net.utility;

import haxe.Timer;

enum Task {
    CALL(fun:Void->Void);
}

class RateLimiter {
    var rate:Int;
    var capacity:Int;
    var tokens:Float;
    var lastCheck:Float;
    var queue: Array<Task>;
    var alive:Bool = false;
    var monosodium:MonoSodiumPlusPlus;
    
    public function new(rate:Int, capacity:Int, monosodium:MonoSodiumPlusPlus) {
        if (rate == 0) throw new haxe.Exception("Invalid rate!");
        if (capacity == 0) throw new haxe.Exception("Invalid capacity!");
 
        this.rate = rate;
        this.capacity = capacity;
        this.tokens = capacity;
        this.lastCheck = haxe.Timer.stamp();
        this.queue = new Array<Task>();
        this.monosodium = monosodium;
    }

    public function enqueue(task: Task):Void {
        queue.push(task);
        // If its not alive then start the chain of removing tasks
        if (!alive) scheduleTasks();
    }

    function scheduleTasks():Void {
        alive = true;
        Timer.delay(taskTick, 0);
    }

    function refill():Void {
        // time currently in monotonic time
        var now:Float  = haxe.Timer.stamp();

        // find difference between now and last checked. so how much time has passed since last check
        var elapsed:Float = now - lastCheck;

        // work out number of tokens currently.
        var tokensEarned:Float = elapsed * rate;

        if (tokensEarned > 0) {
            // last checked time
            lastCheck = now;
            // It must be smaller than the max capacity
            tokens = Math.min(capacity, tokens + tokensEarned);
        }
        
    }

    function execute(task:Task) {
        switch task {
                case CALL(fun): fun();
        }
        // try {
        //     switch task {
        //         case CALL(fun): fun();
        //     }
        // } catch (err:Dynamic) {
        //     trace('Task failed to execute with error: $err');
        // }
    }

    public function taskTick():Void {
        refill();

        // Remove a token and execute task FIFO.
        while (tokens > 0 && queue.length > 0) {
            final task = queue.shift();
            if (task != null) {
                execute(task);
                tokens -= 1;
            }
        } 

        // If ran out of tokens and still tasks in queue wait the amount of time to refill and then allow request again
        if (queue.length > 0) {
            if (monosodium.verboseMode) Utility.verboseTrace('Rate limiter activated refilling tokens!');
            var waitTime:Float = (1 - tokens) / rate;
            Timer.delay(taskTick, Std.int(waitTime * 1000));
        } else {
            // If theres no tasks left then alive false
            alive = false;
        }

    }
}