public import Finite
public import Vector

public struct Point<let N: Int, Scalar> {
    public let coordinates: Vector<N, Scalar>

    @inlinable
    public init(coordinates: Vector<N, Scalar>) { self.coordinates = coordinates }
}

extension Point {
    @inlinable
    public subscript(_ position: Finite.Ordinal<N>) -> Scalar { coordinates.components[position] }
}

extension Point: Equatable where Scalar: Equatable {
    @inlinable
    @inline(__always)
    public static func == (lhs: Self, rhs: Self) -> Bool { lhs.coordinates == rhs.coordinates }
}

extension Point: Hashable where Scalar: Hashable {
    @inlinable
    public func hash(into hasher: inout Hasher) { hasher.combine(coordinates) }
}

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
