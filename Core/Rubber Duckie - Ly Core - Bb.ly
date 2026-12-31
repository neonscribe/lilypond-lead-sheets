%% -*- Mode: LilyPond -*-

songID = "2026-12-22T21:56:30.955307Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Rubber Duckie"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Jeff Moss"
headerCopyright = "© 1970 Festival Attractions, Inc."

refrainLyrics = \lyricmode {
Rub -- ber duck -- ie, you're the one. You make bath -- time lots of fun.
Rub -- ber duck -- ie, I'm aw -- ful -- ly fond __ of you. Vo, vo, __ dee -- oh.

Rub -- ber duck -- ie, joy of joys, when I squeeze you, you make noise.
Rub -- ber duck -- ie, you're my ver -- y best friend, it's true.

Oh, ev -- 'ry day when I make my way to the tub -- by
I find a lit -- tle fel -- low who's cute and yel -- low and chub -- by. Rub -- a -- dub, dub -- by.
Rub -- ber duck -- ie, you're so fine, and I'm luck -- y that you're mine.
Rub -- ber duck -- ie, I'm aw -- ful -- ly fond __ of you.
}

refrainChords = \chordmode {
  bf2 b2:dim7 c2:m7 f2:7 bf2. bf4:7.5+ ef2 ef2:m6
  bf2/d g2:m7 c2:m7 f2:7 bf2 g2:m7 c2:m7 f2:7

  bf2 b2:dim7 c2:m7 f2:7 bf2. bf4:7.5+ ef2 ef2:m6
  bf2/d g2:m7 c2:m7 f2:7 bf1 e2:m7.5- a2:7
  
  d1:m a1:7 d1:m d2:m bf2:m 
  f1/c g1:m7/c c1:m7 f1:7

  bf2 b2:dim7 c2:m7 f2:7 bf2. bf4:7.5+ ef2 ef2:m6
  bf2/d g2:m7 c2:m7 f2:7 bf2 
  \chordOpenParen{ b2:dim7 }
  c2:m7
  \chordCloseParen{ f2:7 }
}

refrainKey = bf

whatKey = #(or whatKey refrainKey)


refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium" 120

  \sectNoBar "A1"
  
  r4 d8 cs8 d8 f4. | ef4 bf'4 a2 | r4 f8 e8 f4 fs4 | g4 d'4 c2 |
  r4 bf8 a8 bf8 f8 d4 | ef8 f8 ef8 d8~ d4 c4 | f1 | r4 f8 f8~ f8 g8 f4 |
  
  \sect "A2"

  r4 d8 cs8 d8 f4. | ef4 bf'4 a2 | r4 f8 e8 f4 fs4 | g4 d'4 c2 |
  r4 bf8 a8 bf8 f8 f8 d8 | ef8 f8 ef4 d4 f4 | bf1 | r2 r4 a4 |
  
  \sect "B"
  
  r4 a8 gs8 a8 g8 f4 | r4 g8 fs8 g8 f8 e4 | a2 a2 | r4 a4 bf4 b4 |
  r4 c8 b8 c8 bf8 a4 | r4 bf8 a8 bf8 a8 g4 | c2 c2 | f,8 g8 a4 g8 f4. |
  
  \sect "A3"

  r4 d8 cs8 d8 f4. | ef4 bf'4 a2 | r4 f8 e8 f4 fs4 | g4 d'4 c2 |
  r4 bf8 a8 bf8 f8 d4 | ef8 g8 bf4 d8( bf8) c4 | bf2 r2 | r1 |
  
  \bar "|."
}

\include "../Include/refrainonly.ily"
