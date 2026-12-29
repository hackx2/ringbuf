package buf;

import buf.types.IBuffer;
import haxe.ds.Vector;

// similar to the ring buffer except it rejects any writes once full
// instead of looping around and overriding the stuff at the start
//@:generic
class BoundedRingBuffer<T> implements IBuffer<T> {
    var buf:Vector<T>;

    var __capacity = 0;
	public var capacity(get, never):Int;
	@:noCompletion function get_capacity() return __capacity;

    var writeFromX = 0;
    var readFromX = 0;

    var __len = 0;
	public var length(get, never):Int;
	@:noCompletion function get_length() return __len;

    public function new(capacity):Void {
        __capacity = capacity;
        buf = new Vector<T>(capacity);
    }

	public function insert(val:T):Bool {
		if (__len == __capacity) return false;

		buf[writeFromX] = val;
		writeFromX = (writeFromX + 1) % __capacity;

		__len++;
		return true;
	}

	public function remove():Null<T> {
		if (__len == 0) return null;

		final val = buf[readFromX];
		buf[readFromX] = cast null; // release so it can be gc'd
		readFromX = (readFromX + 1) % __capacity;

		__len--;
		return val;
	}

	@:pure
	public function get(offset:Int):Null<T> {
		if (offset < 0 || offset >= __len) return null;
		return buf[(readFromX + offset) % __capacity];
	}
}