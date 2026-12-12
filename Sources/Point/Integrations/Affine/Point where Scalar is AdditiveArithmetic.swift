#if Affine
    public import Affine
    public import Displacement

    extension Point where Scalar: AdditiveArithmetic {
        @inlinable
        public static var cartesian: Affine<Self, Displacement<N, Scalar>, Never> {
            Affine(
                translating: { point, offset in
                    Point(coordinates: point.coordinates + offset.components)
                },
                displacement: { start, end in
                    Displacement(components: end.coordinates - start.coordinates)
                }
            )
        }
    }
#endif
