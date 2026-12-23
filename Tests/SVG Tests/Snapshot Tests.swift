import SVG
import Testing

@Suite
struct `Snapshot Tests` {

    @Test(.timeLimit(.minutes(1)))
    func `Circle element snapshot`() {
        let document = testSVG(width: 100, height: 100) {
            SVG.circle(cx: 50, cy: 50, r: 40)
                .fill(.named("red"))
                .stroke(.named("black"))
                .strokeWidth(2)
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="100" width="100">
                  <circle stroke-width="2" stroke="black" fill="red" r="40" cy="50" cx="50">
                  </circle>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Rectangle element snapshot`() {
        let document = testSVG(width: 120, height: 80) {
            SVG.rect(x: 10, y: 10, width: 100, height: 60)
                .rx(5)
                .ry(5)
                .fill(.named("blue"))
                .opacity(0.7)
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="80" width="120">
                  <rect opacity="0.7" fill="blue" ry="5" rx="5" height="60" width="100" y="10" x="10">
                  </rect>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Ellipse element snapshot`() {
        let document = testSVG(width: 200, height: 100) {
            SVG.ellipse(cx: 100, cy: 50, rx: 80, ry: 40)
                .fill(.named("green"))
                .strokeWidth(3)
                .stroke(.named("purple"))
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="100" width="200">
                  <ellipse stroke="purple" stroke-width="3" fill="green" ry="40" rx="80" cy="50" cx="100">
                  </ellipse>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Line element snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.line(x1: 10, y1: 10, x2: 190, y2: 190)
                .stroke(.named("red"))
                .strokeWidth(2)
                .strokeDasharray([5, 5])
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <line stroke-dasharray="5 5" stroke-width="2" stroke="red" y2="190" x2="190" y1="10" x1="10">
                  </line>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Polygon element snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.polygon((100, 10), (40, 198), (190, 78), (10, 78), (160, 198))
                .fill(.named("lime"))
                .stroke(.named("purple"))
                .strokeWidth(1)
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <polygon stroke-width="1" stroke="purple" fill="lime" points="100,10 40,198 190,78 10,78 160,198">
                  </polygon>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Polyline element snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.polyline(points: "20,20 40,25 60,40 80,120 120,140 200,180")
                .fill(.none)
                .stroke(.named("black"))
                .strokeWidth(3)
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <polyline stroke-width="3" stroke="black" fill="none" points="20,20 40,25 60,40 80,120 120,140 200,180">
                  </polyline>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Path element snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.path(d: "M 10 10 L 90 10 L 50 80 Z")
                .fill(.named("orange"))
                .stroke(.named("black"))
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <path stroke="black" fill="orange" d="M 10 10 L 90 10 L 50 80 Z">
                  </path>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Group element snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.g {
                SVG.circle(cx: 50, cy: 50, r: 30)
                    .fill(.named("red"))
                    .opacity(0.5)
                SVG.rect(x: 100, y: 100, width: 80, height: 60)
                    .fill(.named("red"))
                    .opacity(0.5)
            }
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <g>
                    <circle opacity="0.5" fill="red" r="30" cy="50" cx="50">
                    </circle>
                    <rect opacity="0.5" fill="red" height="60" width="80" y="100" x="100">
                    </rect>
                  </g>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Nested groups snapshot`() {
        let document = testSVG(width: 300, height: 200) {
            SVG.g {
                SVG.g {
                    SVG.circle(cx: 0, cy: 0, r: 20)
                        .fill(.named("blue"))
                    SVG.rect(x: 30, y: -10, width: 40, height: 20)
                        .fill(.named("blue"))
                }
                .transform([.translate(x: 50, y: 50)])

                SVG.g {
                    SVG.rect(x: -15, y: -15, width: 30, height: 30)
                        .fill(.named("green"))
                }
                .transform([.rotate(angle: 45)])
            }
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="300">
                  <g>
                    <g transform="translate(50 50)">
                      <circle fill="blue" r="20" cy="0" cx="0">
                      </circle>
                      <rect fill="blue" height="20" width="40" y="-10" x="30">
                      </rect>
                    </g>
                    <g transform="rotate(45)">
                      <rect fill="green" height="30" width="30" y="-15" x="-15">
                      </rect>
                    </g>
                  </g>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Text element snapshot`() {
        let document = testSVG(width: 300, height: 100) {
            SVG.text(x: 10, y: 30) {
                "Hello, SVG!"
            }
            .fontFamily(["Arial"])
            .fontSize(24)
            .fill(.named("black"))
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="100" width="300">
                  <text fill="black" font-size="24" font-family="Arial" y="30" x="10">Hello, SVG!
                  </text>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Text with tspan snapshot`() {
        let document = testSVG(width: 300, height: 100) {
            SVG.text(x: 10, y: 30) {
                SVG.tspan { "First line" }
                SVG.tspan(x: 10, dy: 20) {
                    "Second line"
                }
                .fill(.named("red"))
                SVG.tspan(x: 10, dy: 20) {
                    "Third line"
                }
                .fontWeight(.bold)
            }
            .fontSize(16)
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="100" width="300">
                  <text font-size="16" y="30" x="10">
                    <tspan>First line
                    </tspan>
                    <tspan fill="red" dy="20" x="10">Second line
                    </tspan>
                    <tspan font-weight="bold" dy="20" x="10">Third line
                    </tspan>
                  </text>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Linear gradient snapshot`() {
        let document = testSVG(width: 200, height: 100) {
            SVG.defs {
                SVG.linearGradient(
                    id: "grad1",
                    x1: .percentage(0),
                    y1: .percentage(0),
                    x2: .percentage(100),
                    y2: .percentage(0)
                ) {
                    SVG.stop(offset: .percentage(0), stopColor: .rgb(r: 255, g: 255, b: 0))
                    SVG.stop(offset: .percentage(100), stopColor: .rgb(r: 255, g: 0, b: 0))
                }
            }

            SVG.rect(x: 10, y: 10, width: 180, height: 80)
                .fill(.server(id: "grad1"))
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="100" width="200">
                  <defs>
                    <linearGradient y2="0%" x2="100%" y1="0%" x1="0%" id="grad1">
                      <stop stop-color="rgb(255, 255, 0)" offset="0">
                      </stop>
                      <stop stop-color="rgb(255, 0, 0)" offset="1">
                      </stop>
                    </linearGradient>
                  </defs>
                  <rect fill="url(#grad1)" height="80" width="180" y="10" x="10">
                  </rect>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Radial gradient snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.defs {
                SVG.radialGradient(
                    id: "grad2",
                    cx: .percentage(50),
                    cy: .percentage(50),
                    r: .percentage(50)
                ) {
                    SVG.stop(offset: .percentage(0), stopColor: .named("white"))
                    SVG.stop(offset: .percentage(100), stopColor: .named("blue"))
                }
            }

            SVG.circle(cx: 100, cy: 100, r: 80)
                .fill(.server(id: "grad2"))
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <defs>
                    <radialGradient r="50%" cy="50%" cx="50%" id="grad2">
                      <stop stop-color="white" offset="0">
                      </stop>
                      <stop stop-color="blue" offset="1">
                      </stop>
                    </radialGradient>
                  </defs>
                  <circle fill="url(#grad2)" r="80" cy="100" cx="100">
                  </circle>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Transform combinations snapshot`() {
        let document = testSVG(width: 300, height: 300) {
            SVG.rect(x: 50, y: 50, width: 100, height: 100)
                .fill(.named("red"))
                .transform([.translate(x: 100, y: 100), .rotate(angle: 45), .scale(x: 0.5, y: 0.5)])
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="300" width="300">
                  <rect transform="translate(100 100) rotate(45) scale(0.5 0.5)" fill="red" height="100" width="100" y="50" x="50">
                  </rect>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `ClipPath snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.defs {
                SVG.clipPath(id: "clip1") {
                    SVG.circle(cx: 100, cy: 100, r: 50)
                }
            }

            SVG.rect(x: 0, y: 0, width: 200, height: 200)
                .fill(.named("blue"))
                .clipPath(id: "clip1")
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <defs>
                    <clipPath id="clip1">
                      <circle r="50" cy="100" cx="100">
                      </circle>
                    </clipPath>
                  </defs>
                  <rect clip-path="url(#clip1)" fill="blue" height="200" width="200" y="0" x="0">
                  </rect>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Mask snapshot`() {
        let document = testSVG(width: 200, height: 200) {
            SVG.defs {
                SVG.mask(id: "mask1") {
                    SVG.rect(x: 0, y: 0, width: 200, height: 200)
                        .fill(.named("white"))
                    SVG.circle(cx: 100, cy: 100, r: 50)
                        .fill(.named("black"))
                }
            }

            SVG.rect(x: 0, y: 0, width: 200, height: 200)
                .fill(.named("red"))
                .mask(id: "mask1")
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg height="200" width="200">
                  <defs>
                    <mask id="mask1">
                      <rect fill="white" height="200" width="200" y="0" x="0">
                      </rect>
                      <circle fill="black" r="50" cy="100" cx="100">
                      </circle>
                    </mask>
                  </defs>
                  <rect mask="url(#mask1)" fill="red" height="200" width="200" y="0" x="0">
                  </rect>
                </svg>
                """
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `Complex SVG composition snapshot`() {
        let document = testSVG(
            width: 400,
            height: 300,
            viewBox: W3C.SVG.`2`.Types.View.Box(minX: 0, minY: 0, width: 400, height: 300)
        ) {
            SVG.defs {
                SVG.linearGradient(id: "bg-gradient", x1: .percentage(0), y1: .percentage(0), x2: .percentage(100), y2: .percentage(100)) {
                    SVG.stop(offset: .percentage(0), stopColor: .hex("667eea"))
                    SVG.stop(offset: .percentage(100), stopColor: .hex("764ba2"))
                }

                SVG.clipPath(id: "star-clip") {
                    SVG.path(
                        d:
                            "M50,5 L61,35 L95,35 L69,57 L80,91 L50,70 L20,91 L31,57 L5,35 L39,35 Z"
                    )
                }
            }

            SVG.rect(x: 0, y: 0, width: 400, height: 300)
                .fill(.server(id: "bg-gradient"))

            SVG.g {
                SVG.rect(x: 0, y: 0, width: 100, height: 100)
                    .fill(.named("yellow"))
            }
            .clipPath(id: "star-clip")
            .transform([.translate(x: 150, y: 100), .scale(x: 2, y: 2)])

            SVG.text(x: 200, y: 250) {
                "SVG Snapshot Testing"
            }
            .fontFamily(["Arial"])
            .fontSize(24)
            .fill(.named("white"))
            .textAnchor(.middle)
        }
        #expect(
            String(document, configuration: .pretty)
                == """
                <svg viewBox="0 0 400 300" height="300" width="400">
                  <defs>
                    <linearGradient y2="100%" x2="100%" y1="0%" x1="0%" id="bg-gradient">
                      <stop stop-color="#667eea" offset="0">
                      </stop>
                      <stop stop-color="#764ba2" offset="1">
                      </stop>
                    </linearGradient>
                    <clipPath id="star-clip">
                      <path d="M50,5 L61,35 L95,35 L69,57 L80,91 L50,70 L20,91 L31,57 L5,35 L39,35 Z">
                      </path>
                    </clipPath>
                  </defs>
                  <rect fill="url(#bg-gradient)" height="300" width="400" y="0" x="0">
                  </rect>
                  <g transform="translate(150 100) scale(2 2)" clip-path="url(#star-clip)">
                    <rect fill="yellow" height="100" width="100" y="0" x="0">
                    </rect>
                  </g>
                  <text text-anchor="middle" fill="white" font-size="24" font-family="Arial" y="250" x="200">SVG Snapshot Testing
                  </text>
                </svg>
                """
        )
    }
}
