import Vector

extension Point where N == 2 {
    @inlinable
    public init(x: Scalar, y: Scalar) {
        self.init(coordinates: Vector(x: x, y: y))
    }

    @inlinable
    public var x: Scalar { coordinates.x }

    @inlinable
    public var y: Scalar { coordinates.y }
}
