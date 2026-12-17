%% -*- Mode: LilyPond -*-

\version "2.26.0"

songID = "2026-06-01T22:16:34.544878Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Hard to Thrill"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Eric Clapton & John Mayer"
headerCopyright = "© 2006 Specific Harm Music"

refrainChords = \chordmode {
  a1:m7 a1:m7 a1:m7 a1:m7

  a1:m7 a1:m7 a1:m7 a1:m7
  d1:m7 g1:13 a1:m7 a1:m7
  f1:9 b2:m7.5- e2:7.9+ a1:m7 a1:m7
}

refrainKey = a
isMinor = ##t

whatKey = #(or whatKey refrainKey)

refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \minor
  \clef \whatClef
  \tempoFour "Slow Blues [JJ Cale & Eric Clapton 2006]" 76

  \xTextMark \markup{ \bold \box "Intro" }

  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq |

  \bar ".|:-||"
  \sectNoBar "Head"
  \repeat volta 2 {

  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq |
  \xBreak
  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq |
  \xBreak
  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq |
  }
}

afterText =
\markup {
  \column
  \bold
  {
   \vspace #2
   \line { \large { Verse 1 } }
   \vspace #3
   \line { \large { Verse 2 } }
   \vspace #3
   \line { \large { Guitar Solo } }
   \vspace #1
   \line { \large { Verse 3 } }
   \vspace #3
   \line { \large { Piano Solo } }
   \vspace #1
   \line { \large { Verse 4 } }
   }
  \column
  {
    \hspace #4
    }
  \column
  {
   \vspace #2
   \line { \large { Hard to thrill, nothing really moves me anymore. } }
   \line { \large { Hard to thrill, nothing really moves me anymore. } }
   \line { \large { There is nothing you can show me that I haven't seen before. } }
   \vspace #1
   \line { \large { I've got time to kill, keeping to myself inside this room. } }
   \line { \large { Time to kill, keeping to myself inside this room. } }
   \line { \large { Over forty years of Fridays, you would give up trying, too. } }
   \vspace #3
   \line { \large { Hard to thrill, nothing really moves me anymore. } }
   \line { \large { I'm hard to thrill, nothing really moves me anymore. } }
   \line { \large { There is nothing you can show me that I haven't seen before. } }
   \vspace #3
   \line { \large { Hard to thrill, nothing really moves me anymore. } }
   \line { \large { Hard to thrill, nothing really moves me anymore. } }
   \line { \large { There is nothing you can show me that I haven't seen before. } }
   }
}

\include "../Include/refrainonly.ily"
