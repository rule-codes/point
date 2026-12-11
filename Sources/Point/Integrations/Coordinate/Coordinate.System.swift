#if Affine
    public import Affine
    public import Coordinate
    public import Displacement

    extension Coordinate.System {

        @inlinable
        public init<PointScalar>(
            origin: Point,
            using affine: Affine<Point, Displacement<N, Scalar>, Failure>
        ) where Point == Point::Point<N, PointScalar> {
            self.init(
                coordinates: { point throws(Failure) in
                    Coordinate(components: try affine.displacement(from: origin, to: point).components)
                },
                point: { coordinates throws(Failure) in
                    try affine.translated(origin, by: Displacement(components: coordinates.components))
                }
            )
        }
    }
#endif
