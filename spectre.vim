syntax clear
syntax case match

syntax match spectreCommentLine /\/\/.*/ contains=@Spell
syntax region spectreCommentBlock start="/\*" end="\*/" contains=@Spell
syntax region spectreString start=/"/ skip=/\\./ end=/"/

syntax match spectreNumber /\v\<\d+\>/
syntax match spectreNumber /\v\<\d+\.\d+\>/

syntax keyword spectreKeyword self assert test guarded extern enum fn val type return if elif else for in match when or link guard invariant is defer
syntax keyword spectreKeyword union some none ok err use pub mut pre post trust ref as break continue

syntax keyword spectreType u8 i8 i16 u16 i32 u32 f32 f64 i64 u64 usize bool void char
syntax match spectrePascalType /\v\<[A-Z][a-z0-9]*([A-Z][a-z0-9]*)*\>/
syntax match spectreBuiltin /@\w\+/
syntax match spectreFunction /\v\<fn\s+\zs[a-zA-Z_][a-zA-Z0-9_]*/
syntax match spectreCall /\v\<[a-zA-Z_][a-zA-Z0-9_]*\ze\(/
syntax match spectreField /\v\.\zs[a-zA-Z_][a-zA-Z0-9_]*/
syntax match spectreOperator /\v[-+*=<>!&|%^~]+/
syntax keyword spectreBoolean true false

highlight link spectreCommentLine Comment
highlight link spectreCommentBlock Comment
highlight link spectreString String
highlight link spectreNumber Number
highlight link spectreKeyword Keyword
highlight link spectreType Type

highlight spectrePascalType ctermfg=81 guifg=#5fd7ff gui=bold

highlight link spectreBuiltin Function
highlight link spectreFunction Function
highlight link spectreCall Function
highlight link spectreField Identifier
highlight link spectreOperator Operator
highlight link spectreBoolean Boolean
