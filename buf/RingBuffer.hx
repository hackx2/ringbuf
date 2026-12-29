package buf;

import buf.types.IBuffer;
import haxe.ds.Vector;

@:generic
class RingBuffer<T> implements IBuffer<T> {
	var buf:Vector<T>;

	var __capacity:Int = 0;
	public var capacity(get, never):Int;
	@:noCompletion function get_capacity() return __capacity;

	public function new(capacity:Int):Void {
		__capacity = capacity;
		buf = new Vector<T>(capacity);
	}

	var __id = 0;
	
	var __len:Int = 0;
	public var length(get, never):Int;
	@:noCompletion function get_length() return __len;

	inline public function push(val:T):Void {
		buf[__id] = val;
		__id = (__id + 1) % __capacity;
		if (__len < __capacity) __len++;
	}

	@:pure
	inline public function get(off:Int):Null<T> {
		if (off >= __len) return null;
		final pos = (__id - 1 - off + __capacity) % __capacity;
		return buf[pos];
	}
}
