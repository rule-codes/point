#if Affine
    public import Affine
    public import Coordinate
    public import Displacement

    extension Coordinate.System {

        /// The coordinate system with `origin` at the zero coordinate: the coordinates of a point
        /// are the displacement that `affine` gives from the origin to it, and the point at given
        /// coordinates is the origin translated by them. A failure of `affine` passes through
        /// unchanged.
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
