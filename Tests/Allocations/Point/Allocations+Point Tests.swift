#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coordinate
    import Point
    import Testing

    extension Allocations {
        static let point = Point<2, Double>(x: 1, y: 2)
        static let other = Point<2, Double>(x: 4, y: -2)

        @Test
        func `Point cartesian by hand`() {
            Self.record("Point.cartesian", expected: 0) { Benchmark.consume(Point<2, Double>.cartesian) }
        }

        @Test
        func `Point distance by hand`() {
            Self.record("Point.distance(to:)", expected: 0) { Benchmark.consume(Self.point.distance(to: Self.other)) }
        }

        @Test
        func `Point init by hand`() {
            Self.record("Point.init(_:)", expected: 0) { Benchmark.consume(Point<2, Double>([1, 2])) }
        }

        @Test
        func `Point init coordinates by hand`() {
            Self.record("Point.init(coordinates:)", expected: 0) {
                Benchmark.consume(Point<2, Double>(coordinates: Vector<2, Double>(x: 1, y: 2)))
            }
        }

        @Test
        func `Point init repeating by hand`() {
            Self.record("Point.init(repeating:)", expected: 0) { Benchmark.consume(Point<2, Double>(repeating: 2)) }
        }

        @Test
        func `Point interpolated by hand`() {
            Self.record("Point.interpolated(to:at:)", expected: 0) {
                Benchmark.consume(Self.point.interpolated(to: Self.other, at: 0.25))
            }
        }

        @Test
        func `Point subscript by hand`() {
            Self.record("Point.subscript(_:)", expected: 0) { Benchmark.consume(Self.point[1 as Ordinal]) }
        }

        @Test
        func `Coordinate System init origin by hand`() {
            let cartesian = Point<2, Double>.cartesian
            Self.record("Coordinate.System.init(origin:using:)", expected: 2) {
                Benchmark.consume(Coordinate<2, Double>.System(origin: Self.point, using: cartesian))
            }
        }
    }
#endif
