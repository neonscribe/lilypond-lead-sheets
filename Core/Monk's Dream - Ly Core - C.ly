%% -*- Mode: LilyPond -*-

songID = "2026-12-17T04:01:45.893446Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Monk's Dream"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Thelonious Monk"
headerCopyright = "© 1952 Thelonious Music Corp."

refrainLeadingEighth = ##t

refrainChords = \chordmode {
  s4.
  
  c2:maj7 f4.:7 bf8*9:7.5- c2:maj7 f4.:7 bf8*9:7.5-
  c2:maj7 f2:7 b4.:m7 bf8*5:7.5- a2:7.5- af4:7.5- g4*5:7.5-

  c2:maj7 f4.:7 bf8*9:7.5- c2:maj7 f4.:7 bf8*9:7.5-
  c2:maj7 f2:7 b4.:m7 bf8*5:7.5- a2:7.5- af4:7.5- g4*5:7.5-

  \chordInsideParens{ c1*8:7 }

  c2:maj7 f4.:7 bf8*9:7.5- c2:maj7 f4.:7 bf8*9:7.5-
  c2:maj7 f2:7 b4.:m7 bf8*5:7.5- a2:7.5- af4:7.5- g4*5:7.5-
}

refrainKey = c

whatKey = #(or whatKey refrainKey)


refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium [Thelonious Monk 1952]" 160

  \partial 4. c8 \tuplet 3/2 { e8 g8 a8 } |

  \sectNoBreak "A1"
  
  b4-. a8 c,8 <b ef g>8 c8 r8 <d e>8 | r2 r8 c8 \tuplet 3/2 { e8 g8 a8 } | 
  b4-. a8 c,8 <b ef g>8 c8 r8 <d e>8 | r1 |
  <c b'>4-- a'16 g16 e16 c16 <d ef g>8 c8-- r4 | <d e>8 a8 <d e>8 af8-- r2 |
  <cs ef>2 \tuplet 3/2 { <c d>8 <c d>8 <c d>8 } <b df>4~ | <b df>2 r8 c8 \tuplet 3/2 { e8 g8 a8 } |
  
  \sect "A2"

  b4-. a8 c,8 <b ef g>8 c8 r8 <d e>8 | r2 r8 c8 \tuplet 3/2 { e8 g8 a8 } | 
  b4-. a8 c,8 <b ef g>8 c8 r8 <d e>8 | r1 |
  <c b'>4-- a'16 g16 e16 c16 <d ef g>8 c8-- r4 | <d e>8 a8 <d e>8 af8-- r2 |
  <cs ef>2 \tuplet 3/2 { <c d>8 <c d>8 <c d>8 } <b df>4~ | <b df>2. r8 <b c>~ |
  
  \sect "B"
  
  <b c>4 <cs d>8
  \override NoteHead.style = #'cross
  c8
  \revert NoteHead.style
  <ds e>4-- r8 <ds e>8~ | <ds e>8
  \override NoteHead.style = #'cross
  c8
  \revert NoteHead.style
  <e f>4-- <bf df gf>4 r8 <bf d fs g>8~ | <bf d fs g>4 a'8 g8 \tuplet 3/2 { bf8 bf8 bf8 } a8 d,8~ | d1 |
  \tuplet 3/2 { bf'8 bf8 bf8 } bf8-> a8 bf4\tenuto\accent r4 |
  \tuplet 3/2 { bf8 bf8 bf8 } bf8-> a8 bf4\tenuto\accent r4 |
  \tuplet 3/2 { bf8 bf8 bf8 } bf8 a8 c8 d,8 a'8 c,8~ | c2 r8  c8 \tuplet 3/2 { e8 g8 a8 } |

  \sect "A3"

  b4-. a8 c,8 <b ef g>8 c8 r8 <d e>8 | r2 r8 c8 \tuplet 3/2 { e8 g8 a8 } | 
  b4-. a8 c,8 <b ef g>8 c8 r8 <d e>8 | r1 |
  <c b'>4-- a'16 g16 e16 c16 <d ef g>8 c8-- r4 | <d e>8 a8 <d e>8 af8-- r2 |
  <cs ef>2 \tuplet 3/2 { <c d>8 <c d>8 <c d>8 } <b df>4~ | <b df>2. r4 |

  \bar "|."
}

\include "../Include/refrainonly.ily"
