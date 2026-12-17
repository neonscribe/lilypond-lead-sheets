%% -*- Mode: LilyPond -*-

songID = "2026-12-15T03:04:31.141675Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Secret Agent Man"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Steve Barri, P.F. Sloan"
headerCopyright = "© 1965 Universal Music Corporation"

refrainLyrics = \lyricmode {
_ _ _ _ _ _ _ _ _ _ _ _
_ _ _ _ _ _ _ _ _ _ _ _
_ _ _ _ _ _ _ _ _ _ _ _
There's a man _ who __ leads a life __ of dan -- ger.
To ev -- 'ry -- one __ he meets __ he __ stays a __ stran -- ger. __
With ev -- 'ry move __ he makes __ an -- oth -- er chance __ he takes. __
Odds are he won't live to see to -- mor -- row.
Se -- cret a -- gent man, __ se -- cret a -- gent man, __
They've __ giv -- en you __ a num -- ber and tak -- en 'way __ your name.
_ _ _ _ _ _ _ _ _ _ _ _
_ _ _ _ _ _ _ _ _ _ _ _
_ _ _ _ _ _ _ _ _ _ _ _
_ _
Se -- cret a -- gent man. __
}

refrainChords = \chordmode {
  r1 r1
  e4.:m e8*5:3-.5.6- e4.:m e8*5:3-.5.6-
  e4.:m e8*5:3-.5.6- e4.:m e8*5:3-.5.6-

  e1:m a1:m e1:m e1:m
  e1:m e1:m b1:7 b1:7
  e1:m e1:m a1:m a1:m
  e1:m a1:m e1:m e4:m r2.

  b1:m e1:m b1:m e1:m
  c1:7 b1:7 b1:7

  e4.:m e8*5:3-.5.6- e4.:m e8*5:3-.5.6-
  e4.:m e8*5:3-.5.6- e4.:m e8*5:3-.5.6-

  e4.:m e8*5:3-.5.6- e4.:m e8*5:3-.5.6-
  e1:m
}

refrainKey = e

whatKey = #(or whatKey refrainKey)
isMinor = ##t

refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \minor
  \clef \whatClef
  \tempoFour "Medium Fast [Johnny Rivers 1965]" 160

  \sectNoBar "Intro"
  
  \ambitusOff
  b4 e8 c8~ c8 e8 c8 c8 | cs4 e8 c8~ c8 e8 c8 c8 |
  b4 e8 c8~ c8 e8 c8 c8 | cs4 e8 c8~ c8 e8 c8 c8 |
  b4 e8 c8~ c8 e8 c8 c8 | cs4 e8 c8~ c8 e8 c8 c8 |
  \ambitusOn
  
  \bar ".|:-||"
  \repeat volta 4 {

  \sectNoBar "Verse"
  
  e,4 e8 g8~ g8 g8 b4 | a4 g8 g8~ g8 e4 g8~ | g8 e4. r2 | r2 r4 r8 e8 |
  \xBreak
  e8 e4 g8~ g8 a4 b8~ | b4.  b8~ b8 d4 b8~ | b8 ds4 b8( a8 b4.) | r2 r4 e8 e8~ |
  \xBreak
  e4 d8 b8( a8) g4 a8( | b4) r4 r4 r8 e,8 | a8 g4 a8~ a4 e8 e8~ | e4 r4 r2 |
  \xBreak
  e4 e4 g8 b4. | a4 g4 g4 e8 g8~ | g8 e4. r2 | r2 b'8 d8 r4 |

  \sect "Chorus"
  
  r4 fs4~ fs8 d4 d8( | e2) b8 d8 r4 | r4 fs4~ fs8 d4 d8( | e2) r8 e8( g,4) |
  \xBreak
  a8 g4 a8~ a8 g4 a8~ | a8 g8 r4 r8 a4. | a8 g4 d'8~ d8 e,4 e8 | 

  \alwaysPageBreak "Interlude" "||" "||-||"
  
  \ambitusOff
  b'4 e8 c8~ c8 e8 c8 c8 | cs4 e8 c8~ c8 e8 c8 c8 |
  b4 e8 c8~ c8 e8 c8 c8 | cs4 e8 c8~ c8 e8 c8 c8 |
  }
  \bar "||-:|."

  \sectNoBar "Outro"

  b4 e8 c8~ c8 e8 c8 c8 | cs4 e8 c8~ c8 e8 c8 c8 |
  <e, g b>4 r4 <e, b' e g b>2 |
  \ambitusOn
  b''8 d8 r4 g8( d8) d4 | d8( e4.) r2 |

  \bar "|."
}

afterText =
\markup {
  \column
  \bold
  {
   \vspace #2
   \line { \large { Intro } }
   \vspace #1
   \line { \large { Verse 1 } }
   \vspace #4
   \line { \large { Chorus } }
   \vspace #2
   \line { \large { Verse 2 } }
   \vspace #4
   \line { \large { Chorus } }
   \vspace #2
   \line { \large { Solo } }
   \vspace #1
   \line { \large { Chorus } }
   \vspace #2
   \line { \large { Verse 3 } }
   \vspace #4
   \line { \large { Chorus } }
   \vspace #2
   \line { \large { Outro } }
   }
  \column
  {
    \hspace #4
    }
  \column
  {
    \vspace #4
    \line { \large { There's a man who leads a life of danger. } }
    \line { \large { To everyone he meets, he stays a stranger. } }
    \line { \large { With every move he makes, another chance he takes. } }
    \line { \large { Odds are he won't live to see tomorrow. } }
    \vspace #1
    \line { \large { Secret agent man, secret agent man, } }
    \line { \large { they've given you a number and taken 'way your name. } }
    \vspace #1
    \line { \large { Beware of pretty faces that you find. } }
    \line { \large { A pretty face can hide an evil mind. } }
    \line { \large { Ah, be careful what you say or you'll give yourself away. } }
    \line { \large { Odds are you won't live to see tomorrow. } }
    \vspace #1
    \line { \large { Secret agent man, secret agent man, } }
    \line { \large { they've given you a number and taken 'way your name. } }
    \vspace #3
    \line { \large { Secret agent man, secret agent man, } }
    \line { \large { they've given you a number and taken 'way your name. } }
    \vspace #1
    \line { \large { Swingin' on the Riviera one day } }
    \line { \large { and then layin' in a Bombay alley next day. } }
    \line { \large { Oh no, you let the wrong word slip while kissing persuasive lips. } }
    \line { \large { The odds are you won't live to see tomorrow } }
    \vspace #1
    \line { \large { Secret agent man, secret agent man, } }
    \line { \large { they've given you a number and taken 'way your name. } }

  }
}

\include "../Include/refrainonly.ily"
