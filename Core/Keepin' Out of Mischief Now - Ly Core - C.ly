%% -*- Mode: LilyPond -*-

%{

"Customizer": { "choices": { "alternateChords": [ "hlrb", "dfb", "henderson", "firehouse" ] } }

%}

songID = "2026-12-20T19:50:37.330904Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Keepin' Out of Mischief Now"
headerSubtitle = \subtitle
headerPoet = "Andy Razaf"
headerComposer = "Fats Waller"
headerCopyright = "© 1932 Edwin H. Morris & Company"

refrainLyrics = \lyricmode {
Don't e -- ven go __ to a mov -- ie show, __ if you are not __ by my side.
I just stay home __ by my rad -- i -- o, __ but I am sat -- is -- fied.
All my flirt -- ing days are gone, on the lev -- el from now on.

Keep -- in' out of mis -- chief now, real -- ly am in love, and how.
I'm through play -- in' with fire, __ it's you whom I de -- sire. __
All the world can plain -- ly see you're the on -- ly one for me.
I have told them in ad -- vance they can't break up our ro -- mance. __
Liv -- in' up to ev -- 'ry vow, keep -- in' out of mis -- chief now.
}

refrainLyricsTwo = \lyricmode {
Don't go for an -- y ex -- cite -- ment now, __ books are my best __ com -- pan -- y.
All my o -- pin -- ions have changed some -- how, old fash -- ioned as __ can be.
When you real -- ly learn to care, there's a thrill in sol -- i -- taire.
}

refrainHLChords = \chordmode {
  c1 g1:1.3.5+ c1 a1:7
  d1:m g1:7 a2:m d2:7 g1:7
  d1:m a1:7 d1:7 g1:7
  
  g1:7 g1:7 c2 g2:1.3.5+ c1
  c2 c2:dim7 g1:7 g2:m a2:7 d2:m g2:7
  g1:7 g1:7 c2 g2:1.3.5+ c2 c2:7
  f2 f2:m c2 c2:7 f2 f2:m c2 c2:dim7
  g1:7 g2 a2:7 d2:7 g2:7 c1
}

refrainDFBChords = \chordmode {
  c1 b1:7 c1 e2:m7 a:7
  d1:m ef1:dim7 d1:7 g1:7
  d2:m a2:7 d2:m a2:7 a1:7 g1:7
  
  d1:m7 g1:7 c2 g2:7 c1
  e2:m7 ef2:dim7 d2:m7 g2:7 e2:m7.5- a2:7 d2:m7 g2:7
  d2:m7 g2:7 d2:m7 g2:7 c2 g2:7 c1:7
  f2 f2:m c2 c2:7 f2 f2:m c2/e ef2:dim7
  d2:m7 g2:7 e2:m7.5- a2:7 d2:7 g2:7 c2 \chordInsideParens{ cs2:dim7 }
}

refrainFirehouseChords = \chordmode {
  c2 e2:m a2:m g2:1.3.5+ c2 e2:m a1:7
  d2:m f4:1.3.5+ d4:m g2:7 gs2:dim7 a4:m c4:m d2:7 g1:7
  d1:m g2:m a2:7 d1:7 g1:7
  
  g1:7 g1:7 c2 g4:7 g4:7.5+ c1
  c2 c2:dim7 g1:7 g2:m a2:7 d2:m g2:7
  g1:7 g1:7 c2 g4:7 g4:7.5+ c2 c2:7
  f2 f2:m c2 c2:7 f2 f2:m c2 c2:dim7
  g2:7 e4:m7 g4:m a1:7 d2:7 g2:7 c1
}

refrainLutherHendersonChords = \chordmode {
  c1:maj13 g1:9.5+ c1:maj13 a1:7
  d1:m g2:7 gs2:dim7 a2:m d2:13 g1:7
  d2:m g2:9 g2:m6 a2:7 d1:9 g2. c4:dim7
  
  d2:m9 g2:13 d2:m9 g2:13 c2:6 g2:13 c2:6 g2:13
  e2:m7 fs2:m7.5-/ef b2:m7.5-/d g2:11 e2:m7.5- a2:7 d2:m7 af4:11 g4:13 
  d2:m9 g2:13 d2:m9 g2:13 c2.:6 g4:7.5+ c4:6 b4:m7.5-/d ds4:dim7 e4:m7
  f2:6 f2:m6 c2 c2:13 f2:6 f2:m6 c2 ef2:dim7
  d2:m7 g2:13 e2:m7.5- a2 d2:9 g2:13 c2
  \chordOpenParen{ g4:sus }
  \chordCloseParen{ g4:13 }
}

alternateChords = #(if (and (defined? 'alternateChords) alternateChords)
		    alternateChords
		    "hlrb")

refrainChords = #(let ((v (assoc alternateChords
			   (list
			    (cons "dfb" refrainDFBChords)
			    (cons "firehouse" refrainFirehouseChords)
			    (cons "henderson" refrainLutherHendersonChords)
			    (cons "hlrb" refrainHLChords)
			  ))))
		  (if v (cdr v) #{ \chordmode { } #}))
refrainKey = c

whatKey = #(or whatKey refrainKey)


refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Rubato" 0

  \sectNoBar "Verse"
  
  e8 g8 e8 g8~ g8 e4 g8 | a8 a4 a8~ a2 | e8 g8 e8 g8~ g8 e8 g4 | a1 |
  \xBreak
  f8 a8 f8 a8~ a8 f4 a8 | b8 b4 b8~ b2 | c8 b8 c8 b8~ b4 d,4 | g2. r4 |
  \xBreak
  f4 f4 a4 a4 | e4 e4 g2 | a8 b8 a8 b8 d4 b4 | g2. r4 |
  
  \bar ".|:-||"
  \repeat volta 2 {

  \tempoFour "Medium [Louis Armstrong 1932]" 130
  \sectNoBar "Refrain"
  
  d8 ds8 e8 g8 e4 e4 | e1 | g8 gs8 a8 c8 a4 a4 | a1 |
  \xBreak
  d2 c2 | b8 c8 d8 g,8~ g2 | bf2 a2 | f8 g8 a8 d,8~ d2 |
  \xBreak
  d8 ds8 e8 g8 e4 e4 | e1 | g8 gs8 a8 c8 a4 a4 | a1 |
  \xBreak
  d4 c4 d8 e4. | c8 c4 a8~ a2 | d4 c4 d8 e4. | c8 c4 a8~ a2 |
  \xBreak
  d,8 ds8 e8 g8 e4 e4 | e1 | c'8 a8 c8 a8 e'4 e4 | c2. r4 |
  }
  \bar ":|."
}

\include "../Include/refrainonly.ily"
