import Point
import Testing

#if Tagged
    import Tagged
#endif

private enum Screen {}
private enum World {}
private final class LocalScalar {}

enum `Point Tests` {}

extension `Point Tests` {
    @Suite struct `Points preserve representation and domain identity` {
        private func dimension<let N: Int>(_ type: Vector<N, Int>.Type) {
            let point = Point(coordinates: Vector<N, Int>(InlineArray { $0 }))
            for (value, position) in Finite.Ordinal<N>.allCases.enumerated() { #expect(point[position] == value) }
            #expect(Set([point, point]).count == 1)
        }
        @Test func `Points preserve components in one two three and eight dimensions`() {
            dimension(Vector<1, Int>.self)
            dimension(Vector<2, Int>.self)
            dimension(Vector<3, Int>.self)
            dimension(Vector<8, Int>.self)
        }
        #if Tagged
            @Test func `Point domains have independent identities`() {
                let p = Point(coordinates: Vector<2, Int>([1, 2]))
                let screen = Tagged<Screen, Point<2, Int>>(_unchecked: p)
                let world = Tagged<World, Point<2, Int>>(_unchecked: p)
                #expect(screen.underlying == world.underlying)
            }
            @Test func `A tagged point is built from a point with named components`() {
                let screen = Tagged<Screen, Point<2, Int>>(Point(x: 1, y: 2))
                #expect(screen.underlying.x == 1)
                #expect(screen.underlying.y == 2)
            }
        #endif
        @Test func `Components are read at a position of their own dimension`() {
            let point = Point<3, Int>(x: 4, y: 5, z: 6)
            #expect(point[0] == 4)
            #expect(point[1] == 5)
            #expect(point[.zero] == 4)
            let last: Finite.Ordinal<3> = 2
            #expect(point[last] == 6)
        }
        @Test func `Point storage accepts scalars without arithmetic or sendability requirements`() {
            let value = LocalScalar()
            let point = Point(coordinates: Vector<2, LocalScalar>(repeating: value))
            #expect(point[0] === value)
        }
    }
}
