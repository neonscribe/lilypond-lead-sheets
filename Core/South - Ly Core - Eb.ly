%% -*- Mode: LilyPond -*-

songID = "2026-12-23T10:13:17.574778Z"

\include "../Include/lead-sheets.ily"

headerTitle = "South"
headerSubtitle = \subtitle
headerPoet = "Ray Charles (not that one)"
headerComposer = "Bennie Moten, Thamon Hayes"
headerCopyright = "© 1941 Peer International Corporation"

verseLyrics = \lyricmode {
Down be -- low that old Dix -- on Line, __ there's a place that real -- ly is fine. __
Don't you know jus' what I'm talk -- in' a -- bout? __ Ya wan -- na find out? __
Then take a trip with me down be -- low that old Dix -- on Line, __
Where the sun is hap -- py to shine. __
Where a friend -- ly face is com -- mon to see, __
That's where I'm long -- in' to be.
}

verseChords = \chordmode {
  ef1 ef1 ef1 ef1
  bf1:7 bf1:7 bf1:7 ef1

  ef1 ef1 ef1 ef1
  bf1:7 bf1:7 bf1:7 ef2.
}

verseKey = ef

whatKey = #(or whatKey verseKey)


verseMelody = \relative f' {
  \time 4/4
  \key \verseKey \major
  \clef \whatClef
  \tempoFour "Medium Fast [Bob Wills 1963]" 164

  bf4. a8 bf4. a8 | bf8 a8 af8 g8~ g2 | g4. fs8 g4. fs8 | g8 gf8 f8 ef8~ ef2 |
  r4 d8 cs8 d8 cs8 d8 cs8 | d8 f8 af8 c8~ c4. ef,8 | d8 f8 af8 c8~ c2 | c4 bf8 fs8 g8 bf8 c4 |

  bf4. a8 bf4. a8 | bf8 a8 af8 g8~ g2 | g4. fs8 g4. fs8 | g8 gf8 f8 ef8~ ef2 |
  r4 d8 cs8 d8 cs8 d8 cs8 | d8 f8 af8 c8~ c2 | bf8 c8 bf8 g8~ g8 g8 f4 |
  \partial 2. ef2 r4
  \bar "!"
}

refrainLyrics = \lyricmode {
Where the folks are hap -- py and gay, and the eas -- y way is the right way.
Where the bees make hon -- ey all day.
Don't you know you're right nex to hea -- ven down south.
Where the moon shines mel -- low and bright, and the breez -- es play tag with the night. __
There's where those sun -- down gals hold you tight. Law -- dy, how I love the south.
}

refrainChords = \chordmode {
  s4

  bf2:7 bf2:dim7 bf1:7 ef2 bf2:7 ef1
  bf2:7 bf2:dim7 bf1:7 ef8 r8*15

  bf2:7 bf2:dim7 bf1:7 ef2 bf2:7 ef2 d4:7 df4:7
  c1:7 f1:m bf1:7 ef1
}

refrainKey = ef

whatKey = #(or whatKey refrainKey)


refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium Fast [Bob Wills 1963]" 164

  \partial 4 bf8 c8 |

  \bar ".|:-||"
  \repeat volta 2 {
  
  d4 d4 cs8 cs8 cs4 | d2. bf8 c8 | ef8 c8 ef4 c8 bf8 c4 | ef2. bf8 c8 |
  d4 d4 cs8 cs8 cs4 | d2. bf8 c8 | ef8 ef8 c4 ef4 c4 | gf8 ef8 c4 ef4 bf'8 c8 |
  
  d4 d4 cs8 cs8 cs4 | d2. bf8 c8 | ef8 c8 ef4 c8 bf8 c4 | ef8( ef,4. d4 df4) |
  c4 d8 ds8 e8 c'4. | bf4 af8 bf8 af2 | bf8 b8 c8 bf8 g4 g4 | ef1 |
  }
  \bar ":|."
}

\include "../Include/verserefrain.ily"
