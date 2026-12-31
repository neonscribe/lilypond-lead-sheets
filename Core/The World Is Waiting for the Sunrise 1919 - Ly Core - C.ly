%% -*- Mode: LilyPond -*-

%{

"Customizer": { "choices": { "alternateChords": [ "ireal", "hlrb" ] } }

%}

\version "2.26.0"

songID = "2026-06-01T22:16:55.691386Z"

\include "../Include/lead-sheets.ily"

headerTitle = "The World Is Waiting for the Sunrise"
headerSubtitle = \subtitle
headerPoet = "Eugene Lockhart"
headerComposer = "Ernest Seitz"
headerCopyright = "© 1919 Chappell & Co."

alternateChords = "ireal"

refrainLyrics = \lyricmode {
Dear one the world is wait -- ing for the sun -- rise;
Ev' -- ry rose is heav -- y with dew.
The thrush on high, his sleep -- y mate is call -- ing
And my heart is call -- ing you!
}

refrainHLChords = \chordmode {
  s4

  c1:6 g1:7.5+ c1:6 e1:7
  f2 fs2:dim7 e2:m7 a2:7 d1:7 d2:m7 g2:7
  c1:6 g1:7.5+ c1:6 e1:7
  f2 fs2:dim7 e2:m7 a2:7 d2:m7 g2:7 c1:6
}

refrainiRealChords = \chordmode {
  s4

  c1 c1:dim7 c1 e1:7
  f2 fs2:dim7 c2 a2:7 d1:7 g2:7 g2:7.5+
  c1 c1:dim7 c1 e1:7
  f2 fs2:dim7 c2 a2:7 d2:m7 g2:7 c2
  \chordOpenParen{ d4:m7 }
  \chordCloseParen{ g4:7 }
}

alternateChords = #(if (and (defined? 'alternateChords) alternateChords)
		    alternateChords
		    "hlrb")

refrainChords = #(let ((v (assoc alternateChords
			   (list
			    (cons "hlrb" refrainHLChords)
			    (cons "ireal" refrainiRealChords)
			  ))))
		  (if v (cdr v) #{ \chordmode { } #}))

refrainKey = c

whatKey = #(or whatKey refrainKey)

refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium [Les Paul and Mary Ford 1951]" 130

  \partial 4 ds4 |
  \bar "||"

  e2. g4 | a2. g4 | e4 g4 a4 c4 | e2 d2 |
  \xBreak
  c2. a4 | g2. e4 | e4 d2 e4 | d2. ds4 |
  \bar "||-||"
  \xBreak

  e2. g4 | a2. g4 | e4 g4 a4 c4 | e2 d2 |
  \xBreak
  c2. a4 | g2. e4 | f2. g4 | e'2. r4 |

  \bar "|."
}

\include "../Include/refrainonly.ily"
