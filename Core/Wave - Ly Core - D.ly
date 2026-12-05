%% -*- Mode: LilyPond -*-

\version "2.26.0"

songID = "2026-06-01T22:16:57.976746Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Wave"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Antônio Carlos Jobim"
headerCopyright = "© 1967 Corcovado Music Corp."

bossaRhythm = ##t

refrainLyrics = \lyricmode {
So close your eyes, for that's a love -- ly way to be. __
A -- ware __ of things __ your heart a -- lone __ was meant __ to see. __
The fun -- da -- men -- tal lone -- li -- ness goes __ when -- ev -- er two can dream a dream to -- geth -- er. __

You can't "de -"

_

When I saw you first the time was half past three. __
When __ your eyes met mine it was e -- ter -- ni -- ty. __

By now we know the wave is on its way to be. __
Just catch the wave, __ don't be a -- fraid __ of lov -- ing me, __
The fun -- da -- men -- tal lone -- li -- ness goes __ when -- ev -- er two can dream a dream to -- geth -- er. __
}

refrainLyricsTwo = \lyricmode {
_ _ _ ny, don't try to fight the ris -- ing sea. __
Don't fight __ the moon, __ the stars a -- bove __ and don't fight me, __
}

refrainChords = \chordmode {
  d2:m9 g2:13 d2:m9 g2:13 d2:m9 g2:13 d2:m9 g2:13

  d1:maj7 bf1:dim7 a1:m7 d1:7.9-
  g1:maj7 g1:m6 fs2:13 fs2:7.5+ b2:9 b2:7.9-
  b2:m7/e e2:7 bf2:7 a2:7.5+ d2:m9 g2:13

  d2:m9 g2:13

  d2:m9 g2:13

  g1:m7 c1:9/bf a1:m7 a1:m7
  f1:m7/bf bf1:9/af g1:m7 a1:7.9-

  d1:maj7 bf1:dim7 a1:m7 d1:7.9-
  g1:maj7 g1:m6 fs2:13 fs2:7.5+ b2:9 b2:7.9-
  b2:m7/e e2:7 bf2:7 a2:7.5+ d2:m9 g2:13 d2:m9 g2:13
}

refrainKey = d

whatKey = #(or whatKey refrainKey)

refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Bossa [Antônio Carlos Jobim 1967]" 145

  \xTextMark \markup{ \bold \box "Intro" }

  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq |
  \rsq \rsq \rsq \rsq | r2 r8 b8 d8 cs8 |

  %% \xBreak

  \bar ".|:-||"
  \xTextMark \markup{ \bold \box "A1, A2" }
  \repeat volta 2 {
  a2. r8 fs8 | g8 bf8 cs8 e8 g8 fs4 a8~ | a1 | r4 a8 a8~ a8 b4 a8~ |
  %% \xBreak
  a8 g4 g8 fs4 g4~ | g4 fs8 g8~ g8 a4 fs8~ | fs1 | r8 fs8 a8 af8 g8 fs4 fs8~ |
  %% \xBreak
  fs8 d8 d8 d8~ d8 b8 d8 e8 | f8 d8 c8 af8 g8 f4 f8~ | f8 d4.~ d2~ |
  \alternative { \volta 1 {
  d2 r8 b'8 d8 cs8 |
  } \volta 2 {
  d1\repeatTie |
  }}}

  \lyricsPageBreak "B" "||" "||-||"

  d2 \tuplet 3/2 { c4 bf4 a4 } | g2 \tuplet 3/2 { a4 bf4 d4 } |
  c4. c8 c2~ | c1 |
  %% \xBreak
  c2~ c8 bf8 af8 g8 | f2 \tuplet 3/2 { g4 af4 c4 } | bf4. bf8 bf2~ | bf2 r8 bf8 d8 cs8 |


  \sect "A3"

  a2. r8 fs8 | g8 bf8 cs8 e8 g8 fs4 a8~ | a1 | r4 a8 a8~ a8 b4 a8~ |
  %% \xBreak
  a8 g4 g8 fs4 g4~ | g4 fs8 g8~ g8 a4 fs8~ | fs1 | r8 fs8 a8 af8 g8 fs4 fs8~ |
  %% \xBreak
  fs8 d8 d8 d8~ d8 b8 d8 e8 | f8 d8 c8 af8 g8 f4 f8~ | f8 d4.~ d2~ | d1 |

  \bar "|."
}

\include "../Include/refrainonly.ily"
