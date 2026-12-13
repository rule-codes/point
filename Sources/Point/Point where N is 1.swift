import Vector

extension Point where N == 1 {
    @inlinable
    public init(x: Scalar) {
        self.init(coordinates: Vector(x: x))
    }

    @inlinable
    public var x: Scalar { coordinates.x }
}
