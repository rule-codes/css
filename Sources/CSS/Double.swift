extension Double {

    public var px: W3C.CSS.Length { .px(self) }

    public var em: W3C.CSS.Length { .em(self) }

    public var rem: W3C.CSS.Length { .rem(self) }

    public var vw: W3C.CSS.Length { .vw(self) }

    public var vh: W3C.CSS.Length { .vh(self) }

    public var cm: W3C.CSS.Length { .length(self, .cm) }

    public var mm: W3C.CSS.Length { .length(self, .mm) }

    public var `in`: W3C.CSS.Length { .length(self, .in) }

    public var pt: W3C.CSS.Length { .length(self, .pt) }

    public var pc: W3C.CSS.Length { .length(self, .pc) }

    public var ex: W3C.CSS.Length { .length(self, .ex) }

    public var ch: W3C.CSS.Length { .length(self, .ch) }

    public var lh: W3C.CSS.Length { .length(self, .lh) }

    public var vmin: W3C.CSS.Length { .length(self, .vmin) }

    public var vmax: W3C.CSS.Length { .length(self, .vmax) }

    public var q: W3C.CSS.Length { .length(self, .q) }

    public var cap: W3C.CSS.Length { .length(self, .cap) }

    public var ic: W3C.CSS.Length { .length(self, .ic) }

    public var rlh: W3C.CSS.Length { .length(self, .rlh) }
}

extension Double {
    public var percentage: W3C.CSS.Percentage { .init(floatLiteral: self) }
    public var percent: W3C.CSS.Percentage { self.percentage }
}
