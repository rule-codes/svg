import Buffer
import Buffer_Linear
import Buffer_Sharing
public import Byte
import Dictionary
import Dictionary_Ordered
import Hash_Table
import Hash_Table_Indexed
import Memory
import Renderer
import Storage

extension SVG.Context {
    // UNFROZEN: rendering options; more options will come.
    public struct Configuration: Sendable, Hashable {
        public var indentation: [Byte]
        public var newline: [Byte]

        public init(indentation: String = "", newline: String = "") {
            self.indentation = [Byte](utf8: indentation)
            self.newline = [Byte](utf8: newline)
        }
    }
}
