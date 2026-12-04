import CSS_Test_Support
import Testing

extension `Performance Tests` {
    @Suite
    struct `CSS Property Rendering` {

        @Test(.timed(threshold: .seconds(2)))
        func `simple color - rgb rendering 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.backgroundColor(.rgb(255, 0, 0))
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `simple color - hex rendering 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.backgroundColor(.hex(.init(0xFF0000)))
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `simple color - named rendering 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.backgroundColor(.red)
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `multiple properties - 5 properties 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.backgroundColor(.rgb(255, 0, 0))
                            .width(.px(200))
                            .height(.px(100))
                            .color(.hex(.init(0x333333)))
                            .fontSize(.rem(1.5))
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `multiple properties - 10 properties 500 times`() throws {
            for _ in 0..<500 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.backgroundColor(.rgb(255, 255, 255))
                            .width(.px(400))
                            .height(.px(300))
                            .paddingTop(.px(20))
                            .paddingRight(.px(20))
                            .paddingBottom(.px(20))
                            .paddingLeft(.px(20))
                            .marginTop(.px(10))
                            .marginBottom(.px(10))
                            .color(W3C.CSS.Color.Property.named(.black))
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `complex values - rgba with alpha 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.backgroundColor(.rgba(128, 128, 128, 0.5))
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `many elements - 50 styled divs 50 times`() throws {
            for _ in 0..<50 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div") {
                            (0..<50).map { i in
                                tag("div")
                                    .attribute("id", "item-\(i)")
                                    .css.backgroundColor(.rgb(i * 5, 128, 200))
                                    .width(.px(Double(100 + i)))
                            }
                        }
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `many elements - heavily styled 100 times`() throws {
            for _ in 0..<100 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div") {
                            (0..<20).map { i in
                                tag("div")
                                    .attribute("class", "card-\(i)")
                                    .css.backgroundColor(.hex(.init(UInt32(0xF0F0F0))))
                                    .width(.px(300))
                                    .height(.px(200))
                                    .padding(.px(15))
                                    .margin(.px(10))
                            }
                        }
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `property types - length properties 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.width(.px(100))
                            .height(.rem(5))
                            .minWidth(.percent(50))
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `property types - color properties 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div")
                            .css.backgroundColor(.rgb(200, 100, 50))
                            .color(.hex(.init(0x123456)))
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `real-world - card component 500 times`() throws {
            for _ in 0..<500 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div") {
                            tag("div")
                                .attribute("class", "card-header")
                                .css.backgroundColor(.hex(.init(0x007BFF)))
                                .color(W3C.CSS.Color.Property.named(.white))
                                .padding(.px(16))

                            tag("div")
                                .attribute("class", "card-body")
                                .css.backgroundColor(.hex(.init(0xFFFFFF)))
                                .padding(.px(20))
                                .minHeight(.px(200))

                            tag("div")
                                .attribute("class", "card-footer")
                                .css.backgroundColor(.hex(.init(0xF8F9FA)))
                                .padding(.px(12))
                        }
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `baseline - unstyled elements 1K times`() throws {
            for _ in 0..<1_000 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div") {
                            tag("div") { "Hello World" }
                        }
                    }
                )
            }
        }

        @Test(.timed(threshold: .seconds(2)))
        func `baseline - 50 unstyled divs 50 times`() throws {
            for _ in 0..<50 {
                _ = try String(
                    WHATWG.HTML.Document {
                        tag("div") {
                            (0..<50).forEach { i in
                                tag("div")
                                    .attribute("id", "item-\(i)")
                            }
                        }
                    }
                )
            }
        }
    }
}
