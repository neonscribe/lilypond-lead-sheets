%% -*- Mode: LilyPond -*-

%{

"Customizer": { "choices": { "alternateChords": [ "hlrb", "newreal" ] } }

%}

songID = "2027-01-02T16:14:39.966831Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Early Autumn"
headerSubtitle = \subtitle
headerPoet = "Johnny Mercer"
headerComposer = "Ralph Burns & Woody Herman"
headerCopyright = "© 1949 Cromwell Music, Inc."

refrainLyrics = \lyricmode {
When an ear -- ly au -- tumn walks the land __ and chills the breeze
and touch -- es with her hand __ the sum -- mer trees,
per -- haps you'll un -- der -- stand __ what mem -- o -- ries I own. __

There's a dance pa -- vil -- ion in the rain __ all shut -- tered down.
A wind -- ing coun -- try lane __ all rust -- ed brown.
A frost -- y win -- dow pane __ shows me a town grown lone -- ly. __

The spring of ours that start -- ed so A -- pril heart -- ed
seemed made for just a boy and girl. __
I nev -- er dreamed, did you, an -- y fall would come in view so ear -- ly, ear -- ly.

Dar -- ling if you care __ please let me know.
I'll meet you an -- y -- where. __ I miss you so.
Let's nev -- er have to share __ an -- oth -- er ear -- ly au -- tumn. __
}

refrainHLChords = \chordmode {
  g2:7
  
  c1:maj7 b1:7 bf1:maj7 a1:7 af1:maj7 g1:7 c2:maj7 ef2:7 af2:maj7 g2:7

  c1:maj7 b1:7 bf1:maj7 a1:7 af1:maj7 g1:7 c1:6 c2:maj7 c2:6

  d2:m7 g2:7 c2:maj7 ef2:dim7 d2:m7 g2:7 c1:maj7
  c2:m7 f2:7 bf2:maj7 ef2:7
  d4:maj7 cs4:7 c4:7 b4:7.9+ bf4:7 a4:maj7 af4:7.9- g4:7

  c1:maj7 b1:7 bf1:maj7 a1:7 af1:maj7 g1:7 c2:6
  \chordOpenParen{ a2:m7 }
  d2:m7
  \chordCloseParen{ g2:7 }
}

refrainNRChords = \chordmode {
  g2:7
  
  c1:maj7 b1:7 bf1:maj7 a1:7 af1:maj7 g1:7 c2:maj7 a2:m7 d2:m7 g2:7

  c1:maj7 b1:7 bf1:maj7 a1:7 af1:maj7 g1:7 c1:6 c1:6

  d2:m7 g2:13 e2:m7 ef2:dim7 d2:m7 g2:13 c1:maj9
  c2:m7 f2:13 bf2:maj7 ef2:13
  d4:maj7 cs4:7 c4:9 b4:7.9+ bf4:7 a4:maj7 af4:7.9- g4:9

  c1:maj7 b1:7 bf1:maj7 a1:7 af1:maj7 g1:7 c2:6
  \chordOpenParen{ a2:m7 }
  d2:m7
  \chordCloseParen{ g2:7 }
}

alternateChords = #(if (and (defined? 'alternateChords) alternateChords)
		    alternateChords
		    "hlrb")

refrainChords = #(let ((v (assoc alternateChords
			   (list
			    (cons "newreal" refrainNRChords)
			    (cons "hlrb" refrainHLChords)
			  ))))
		  (if v (cdr v) #{ \chordmode { } #}))

refrainKey = c

whatKey = #(or whatKey refrainKey)

refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Ballad [Woody Herman 1949]" 70

  \partial 2 g8 gs8 a8 as8 |

  \sectNoBreak "A1"
  
  b8 g8 e8 c8 b'2~ | b8 c8 d8 c8 b4. bf8 | a8 f8 d8 bf8 a'2~ | a8 bf8 c8 bf8 a4. af8 |
  \xBreak
  g8 ef8 c8 af8 g'2~ | g8 af8 bf8 af8 g4. e8 | g1~ | g4 r4 g8 gs8 a8 as8 |

  \sect "A2"

  b8 g8 e8 c8 b'2~ | b8 c8 d8 c8 b4. bf8 | a8 f8 d8 bf8 a'2~ | a8 bf8 c8 bf8 a4. af8 |
  \xBreak
  g8 ef8 c8 af8 g'2~ | g8 af8 bf8 af8 g4. e8 | d4 c2.~ | c2 r8 g8 a8 b8 |

  \sect "B"
  
  c4. a8 e'8 e4. | r8 b8 d8 c8 b'8 b4. | a4 g8 f8 e8 d8 e8 g8 | d2~ d8 g,8 a8 b8 |
  \xBreak
  c4. bf8 d4 b8 c8 | cs8 d8 f8 a8 c4 bf4 | cs2 d2 | gs,2 a2 |

  \sect "A3"

  b8 g8 e8 c8 b'2~ | b8 c8 d8 c8 b4. bf8 | a8 f8 d8 bf8 a'2~ | a8 bf8 c8 bf8 a4. af8 |
  \xBreak
  g8 ef8 c8 af8 g'2~ | g8 af8 bf8 af8 g4. e8 | d4 c2. | r1 |

  \bar "|."
}

\include "../Include/refrainonly.ily"
