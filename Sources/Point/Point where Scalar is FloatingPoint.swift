public import Vector

extension Point where Scalar: FloatingPoint {

    @inlinable
    public func distance(to other: Self) -> Scalar {
        (other.coordinates - coordinates).length
    }

    @inlinable
    public func interpolated(to other: Self, at share: Scalar) -> Self {
        Self(coordinates: coordinates.interpolated(to: other.coordinates, at: share))
    }
}
