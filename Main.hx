
import utest.UTest;
import haxe.Timer;
import buf.RingBuffer;
import buf.BoundedRingBuffer;

import utest.Assert;
import utest.Test;
import buf.BoundedRingBuffer;

class TestRingBuffer extends Test {
	function testWraparound() {
		final b = new BoundedRingBuffer<Int>(5);
		for (i in 0...5) b.insert(i);
		b.remove(); b.remove();

		Assert.isTrue(b.insert(5));
		Assert.isTrue(b.insert(6));
		Assert.isFalse(b.insert(7));

		Assert.equals(2, b.get(0));
		Assert.equals(6, b.get(4));
		Assert.isNull(b.get(-1));
		Assert.isNull(b.get(5));

		for (expected in [2, 3, 4, 5, 6]) Assert.equals(expected, b.remove());
		Assert.isNull(b.remove());
	}

	function testZeroCapacity() {
		final b = new BoundedRingBuffer<Int>(0);
		Assert.isFalse(b.insert(1));
		Assert.isNull(b.remove());
	}
}

class TestBoundedRingBuffer extends Test {
	function testWraparound() {
		final b = new BoundedRingBuffer<Int>(5);
		for (i in 0...5) b.insert(i);
		b.remove(); b.remove();

		Assert.isTrue(b.insert(5));
		Assert.isTrue(b.insert(6));
		Assert.isFalse(b.insert(7));

		Assert.equals(2, b.get(0));
		Assert.equals(6, b.get(4));
		Assert.isNull(b.get(-1));
		Assert.isNull(b.get(5));

		for (i in [2, 3, 4, 5, 6]) Assert.equals(i, b.remove());
		Assert.isNull(b.remove());
	}

	function testZeroCapacity() {
		final b = new BoundedRingBuffer<Int>(0);
		Assert.isFalse(b.insert(1));
		Assert.isNull(b.remove());
	}
}

function main() UTest.run([new TestRingBuffer(), new TestBoundedRingBuffer()]);