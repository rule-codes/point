#if Tagged
    public import Tagged

    extension Tagged where Tag: ~Copyable & ~Escapable {
        @available(*, deprecated, message: "rewrite: Tagged.init(Point(x: $0))")
        @inlinable
        public init<Scalar>(x: Scalar)
        where Underlying == Point<1, Scalar> {
            self.init(Point(x: x))
        }

        @available(*, deprecated, message: "rewrite: Tagged.init(Point(x: $0, y: $1))")
        @inlinable
        public init<Scalar>(x: Scalar, y: Scalar)
        where Underlying == Point<2, Scalar> {
            self.init(Point(x: x, y: y))
        }

        @available(*, deprecated, message: "rewrite: Tagged.init(Point(x: $0, y: $1, z: $2))")
        @inlinable
        public init<Scalar>(x: Scalar, y: Scalar, z: Scalar)
        where Underlying == Point<3, Scalar> {
            self.init(Point(x: x, y: y, z: z))
        }
    }
#endif
