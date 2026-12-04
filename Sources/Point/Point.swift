public import Vector

public struct Point<let N: Int, Scalar> {
    public let coordinates: Vector<N, Scalar>

    @inlinable
    public init(coordinates: Vector<N, Scalar>) { self.coordinates = coordinates }
}

extension Point {
    /// The component at a position from 0 to `N − 1`, in any integer type. A position outside
    /// that range traps, as it does on the coordinates.
    @inlinable
    public subscript<Position: BinaryInteger>(index: Position) -> Scalar { coordinates[Int(index)] }
}

extension Point: Equatable where Scalar: Equatable {}
extension Point: Hashable where Scalar: Hashable {}
extension Point: Sendable where Scalar: Sendable {}

extension Point {

    @inlinable
    public init(_ components: consuming InlineArray<N, Scalar>) {
        self.init(coordinates: Vector(components))
    }

    @inlinable
    public init(repeating value: Scalar) {
        self.init(coordinates: Vector(repeating: value))
    }
}
