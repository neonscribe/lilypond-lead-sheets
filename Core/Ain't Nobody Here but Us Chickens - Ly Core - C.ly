%% -*- Mode: LilyPond -*-

\version "2.26.0"

songID = "2026-06-25T14:18:10.232273Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Ain't Nobody Here but Us Chickens"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Joan Whitney and Alex Kramer"
headerCopyright = "© 1947 Sun Music Co., Inc."

leadingEighth = ##t

beforeText = \markup { \column {
  \vspace #1
  \line { \large "INTRO: PLAY B SECTION 1 X (form is AB)" }
  \vspace #1
} }

refrainLyrics = \lyricmode {
To -- mor -- row __ is a bu -- sy __ day. __ 
We got things __ to do, we got eggs to lay, __ ground to dig.
We got worms to scratch. __
You know it takes a lot of sit -- tin' get -- tin' chicks to hatch. __ Be -- sides:

There ain't no -- bo -- dy here but us chick -- ens. __
There ain't no -- bo -- dy here at all. __
So __ quiet your -- self __ and stop that fuss. __
There ain't no -- bo -- dy here but us. __
We chick -- ens tryin' to sleep __ and you butt __ in __
and hob -- ble hob -- ble hob -- ble hob -- ble it's a sin. __
}


refrainChords = \chordmode {
  s8

  c1:6 c1:6 c1:6 c1:7
  d1:7 d1:7 g4:7 r2. r1

  c1:6 c1:6 c1:6 c1:7
  f1:7 f1:7 c1:6 c1:6
  d1:m7 g1:7 c1:6 c1:6
}

refrainKey = c

refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium [Louis Jordan 1946]" 150

  \partial 8 g8

  \bar ".|:"
  \sectNoBarNoBreak "A"
  \repeat volta 2 {

  c8 bf8~ bf4 r4 f8 e8 | e8 g8~ g8 c8~ c8 c8 bf8 c8~ | c8 c8 bf4 r8 g8 bf4 | e4 e4 c8( d8) r4 |
  \xBreak
  r8 c8~ c8 a8 \tuplet 3/2 { c4 e4 c4 } | c4 c8 c8~ c8 c8 c8 c8 |
  d8 d8 c8 c8 bf8 bf8 a8 a8 | g4 f8 d8~ d8 g8 g8 ds8 |
  
  \sect "B"
  
  e8 c'8 a8 g8 a8 ds,8 ds4 | e8 e8~ e4 r4 r8 ds8 | e8 c'8 a8 g8 a4 af8 g8~ | g4 r4 r8 a8~ a4 |
  \xBreak
  g4 c,8 d8~ d4 r8 a'8 | g8 c,8~ c8 d8~ d4 r8 ds8 | e8 c'8 c8 g8 a4 ds,8 g8~ | g4 r4 r8 d'8 d8 d8 |
  \xBreak
  d4 a8 a8~ a4 r8 g8 | c8 g8~ g8 a8~ a4 r8 g8 | c8 a8 c8 a8 c8 a8 c8 a8 | g4 a8 c8~ c4 r4 |
  }

}

afterText = \markup { \column {
  \vspace #1
  \line { \large "Intro: Start at B (V plays over)" }
  \line { \large "Arr: Vocals ABAB; V solo; P solo AB, vocals AB" }
  \line { \large "Out: Everyone says: “HEY BOSSMAN, IT'S EASY" }
  \line { \large "PICKENS. THERE AIN'T NOBODY HERE" }
  \line { \large "BUT US CHICKENS!” followed by piano “ta da”" }
} }

whatKey = #(or whatKey refrainKey)

\include "../Include/refrainonly.ily"
