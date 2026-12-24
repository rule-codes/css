extension Int {

    public var px: W3C.CSS.Length { .px(Double(self)) }

    public var em: W3C.CSS.Length { .em(Double(self)) }

    public var rem: W3C.CSS.Length { .rem(Double(self)) }

    public var vw: W3C.CSS.Length { .vw(Double(self)) }

    public var vh: W3C.CSS.Length { .vh(Double(self)) }

    public var cm: W3C.CSS.Length { .length(Double(self), .cm) }

    public var mm: W3C.CSS.Length { .length(Double(self), .mm) }

    public var `in`: W3C.CSS.Length { .length(Double(self), .in) }

    public var pt: W3C.CSS.Length { .length(Double(self), .pt) }

    public var pc: W3C.CSS.Length { .length(Double(self), .pc) }

    public var ex: W3C.CSS.Length { .length(Double(self), .ex) }

    public var ch: W3C.CSS.Length { .length(Double(self), .ch) }

    public var lh: W3C.CSS.Length { .length(Double(self), .lh) }

    public var vmin: W3C.CSS.Length { .length(Double(self), .vmin) }

    public var vmax: W3C.CSS.Length { .length(Double(self), .vmax) }

    public var q: W3C.CSS.Length { .length(Double(self), .q) }

    public var cap: W3C.CSS.Length { .length(Double(self), .cap) }

    public var ic: W3C.CSS.Length { .length(Double(self), .ic) }

    public var rlh: W3C.CSS.Length { .length(Double(self), .rlh) }
}

extension Int {
    public var percentage: W3C.CSS.Percentage { .init(integerLiteral: self) }
    public var percent: W3C.CSS.Percentage { self.percentage }
}
