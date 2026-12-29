package buf.types;

interface IBuffer<T> {
    public function get(offset:Int):Null<T>;
}