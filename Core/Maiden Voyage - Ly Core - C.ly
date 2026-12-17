%% -*- Mode: LilyPond -*-

%{

"Customizer": { "choices": { "alternateChords": [ "hlrb", "swiss", "newreal" ] } }

%}

\version "2.26.0"

songID = "2026-06-01T22:16:43.770181Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Maiden Voyage"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Herbie Hancock"
headerCopyright = "© 1965 Hancock Music Inc."

refrainSwissJazzChords = \chordmode {
  s4

  d1:sus7 d1:sus7 d1:sus7 d1:sus7
  f1:sus7 f1:sus7 f1:sus7

  f1:sus7

  f1:sus7

  ef1:sus7 ef1:sus7 ef1:sus7 ef1:sus7
  df1:sus7 df1:sus7 df1:sus7 df1:sus7
  d1:sus7 d1:sus7 d1:sus7 d1:sus7
  f1:sus7 f1:sus7 f1:sus7 f1:sus7
}

refrainHLChords = \chordmode {
  s4

  a1:m7/d a1:m7/d a1:m7/d a1:m7/d
  c1:m7/f c1:m7/f c1:m7/f

  c1:m7/f

  c1:m7/f

  bf1:m7/ef bf1:m7/ef bf1:m7/ef bf1:m7/ef
  af1:m7/df af1:m7/df af1:m7/df af1:m7/df
  a1:m7/d a1:m7/d a1:m7/d a1:m7/d
  c1:m7/f c1:m7/f c1:m7/f c1:m7/f
}

refrainNRChords = \chordmode {
  s4

  d1:sus9 d1:sus9 d1:sus9 d1:sus9
  f1:sus9 f1:sus9 f1:sus9

  f1:sus9

  f1:sus9

  ef1:sus9 ef1:sus9 ef1:sus9 ef1:sus9
  df1:m9.13 df1:m9.13 df1:m9.13 df1:m9.13
  d1:sus9 d1:sus9 d1:sus9 d1:sus9
  f1:sus9 f1:sus9 f1:sus9 f1:sus9
}

alternateChords = #(if (and (defined? 'alternateChords) alternateChords)
		    alternateChords
		    "hlrb")

refrainChords = #(let ((v (assoc alternateChords
			   (list
			    (cons "newreal" refrainNRChords)
			    (cons "swis" refrainSwissJazzChords)
			    (cons "hlrb" refrainHLChords)
			  ))))
		  (if v (cdr v) #{ \chordmode { } #}))

refrainKey = c

whatKey = #(or whatKey refrainKey)
bassKey = #(or bassKey refrainKey)

refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium [Herbie Hancock 1966]" 125

  \partial 4 a8 d8 |

  \sectNoBarNoBreak "A1, A2"

  \bar ".|:"
  \repeat volta 2 {
  d1~ | d1~ | d1 | r2 r4 c8 d8 |
  \xBreak
  ef8 f8 c2.~ | c1~ | c1 |
  \alternative {
    \volta 1 {
  r2 r4 a8 d8 |
  } \volta 2 {
  r2 r4 c8 f8 |
  } } }

  \sect "B"

  f1~ | f1~ | f1 | r2 r4 ef8 ff8 |
  \xBreak
  ff8 gf8 df2.~ | df1~ | df1 | r2 r4 a8 d8 |

  \sect "A3"

  d1~ | d1~ | d1 | r2 r4 c8 d8 |
  \xBreak
  ef8 f8 c2.~ | c1~ | c1 | r1 |

  \bar "|."
}

refrainBass = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef bass

  \partial 4 s4 |

  \improvisationOn
  d,4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  a8 d8 a8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. _"(bass continue similar)" d8~ d8
  \improvisationOff
  a8 d8 a8 |

  %{
  \bar ".|:"
  \repeat volta 2 {
  \improvisationOn
  d,4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  a8 d8 a8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  a8 d8 a8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  c8 f8 c8 |
  \improvisationOn
  d4 d4~ d8 d4.~ |
  \alternative {
    \volta 1 {
  d4. d8~ d8
  \improvisationOff
  c8 f8 c8 |
  }
    \volta 2 {
  \improvisationOn
  d4. d8~ d8
  \improvisationOff
  bf8 ef8 bf8 |
  } } }

  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  bf8 d!8 bf8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  af8 df8 af8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  af8 df8 af8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  a!8 d8 a8 |

  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  a8 d8 a8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  c8 f8 c8 |
  \improvisationOn
  d4 d4~ d8 d4.~ | d4. d8~ d8
  \improvisationOff
  c8 f8 c8 |
  \improvisationOn
  d4 d4~ d8 d4.~ |
  d4. d8~ d8
  \improvisationOff
  a8 d8 a8 |

  \bar "|."
  %}
}

afterText = \markup { "Use chords and bass of " \bold \box "A" " for intro and outro." }

\include "../Include/refrainonly.ily"
