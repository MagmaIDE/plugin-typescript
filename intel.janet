# Pure-Janet JetBrains-style language intelligence for typescript.

(def- typescript-keywords ["abstract" "any" "as" "async" "await" "boolean" "break" "case" "catch" "class" "const" "continue" "declare" "default" "do" "else" "enum" "export" "extends" "false" "finally" "for" "from" "function" "if" "implements" "import" "in" "infer" "instanceof" "interface" "is" "keyof" "let" "module" "namespace" "never" "new" "null" "number" "object" "of" "private" "protected" "public" "readonly" "return" "satisfies" "static" "string" "super" "switch" "this" "throw" "true" "try" "type" "typeof" "undefined" "unknown" "var" "void" "while" "yield"])
(def- typescript-stdlib ["console.log" "Promise" "Record" "Partial" "Required" "Readonly" "Pick" "Omit" "ReturnType" "Awaited" "Map" "Set" "fetch"])
(def- typescript-symbol-rules [["function " "function"] ["async function " "function"] ["export function " "function"] ["export async function " "function"] ["class " "class"] ["export class " "class"] ["interface " "interface"] ["export interface " "interface"] ["type " "struct"] ["export type " "struct"] ["enum " "enum"] ["export enum " "enum"] ["const " "constant"] ["export const " "constant"]])
(def- typescript-import-prefixes ["import "])

(lang-intel/define "typescript"
  {:keywords typescript-keywords
    :completions (janet-intel/context-completions "typescript" typescript-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "typescript" buf path text typescript-symbol-rules typescript-import-prefixes))
    :hover (janet-intel/hover-with-ast "typescript")
    :inspections [(janet-intel/todo-inspection "typescript")
                  (janet-intel/trailing-ws-inspection "typescript")]
    :intentions [(janet-intel/flip-eq-intention "typescript")
                 (janet-intel/doc-comment-intention "typescript" "//")]})
