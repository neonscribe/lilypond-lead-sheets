%% -*- Mode: LilyPond -*-

songID = "2026-12-20T11:30:19.532634Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Bring It on Down to My House"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Bob Wills"
headerCopyright = "© 1936 Bourne Co."

refrainLyrics = \lyricmode {
Bring it on down to my house, hon -- ey, there ain't no -- bod -- y home but me.
Bring it on down to my house, hon -- ey, I need your com -- pa -- ny.
Well, I'm __ not brag -- gin' but it's un -- der -- stood, I don't do noth -- in' that I can't do good.
Bring it on down to my house, hon -- ey, there ain't no -- bod -- y home but me.
}

refrainChords = \chordmode {
  d1 d2 b2:7 e2:7 a2:7 d1
  d1 d2 b2:7 e1:7 a1:7
  d1 d1:7 g1 gs1:dim7
  d1 d2 b2:7 e2:7 a2:7 d1
}

refrainKey = d

whatKey = #(or whatKey refrainKey)


refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium" 120

  \sectNoBar "A1"
  
  a8 a8 b4 d4. b8 | d8 d4. d8 d4 a8 | b8 a8 a8 a8 a4 b4 | d,4 r4 r2 |
  
  \sect "A2"
  
  a'8 a8 b4 d4. b8 | d8 d4 d8~ d8 b8 r4 | d8 d4 d8 fs4 d8 e8~ | e2 r4 es8 fs8~ |
  
  \sect "B"
  
  fs8 d4 d8~ d8 e8 d8 b8 | d4 b4 d4 r8 d8 | d4 d4 d8 e8 d8 b8 | d4 d4 b4 r4 |

  \sect "A3"

  a8 a8 b4 d4. b8 | d8 d4. d8 b4 a8 | b8 b8 a8 b8 a4 b4 | d,2 r2 |

  \bar "|."
}


afterText =
\markup {
  \column
  {
   \vspace #2
   \line { \large { \bold { Sample Couplets } } }
   \vspace #1
   \line { \large { My gal Sal, makes good pie. I eat so much I could nearly die. } }
   \vspace #1
   \line { \large { Say old man, can ya play the fiddle? Yes, by crackles I can play a little. } }
   \vspace #1
   \line { \large { Aunt Claudy went to town to buy a new slip. Uncle John went fishing on a three-day trip. } }
   \vspace #1
   \line { \large { Well, your mama won't fret if you bring it over here, } }
   \line { \large { preacher won't know and the neighbors don't care } }
   \vspace #1
   \line { \large { We're not good lookin', we don't dress fine, the way we whip it is a hangin' crime. } }
   \vspace #1
   \line { \large { This is my advice and I'm talkin' nice, don't let me catch you walkin' with the same man twice. } }
   \vspace #1
   \line { \large { That's my girl, she's the one did it, she began to like it, she just couldn't quit it. } }
   \vspace #1
   \line { \large { 2 and 2 is 4, 4 and 4 is 8, you better keep your gal away from my fat gate. } }
   \vspace #1
   \line { \large { I may be short, kinda fat in the middle, never have had to play the second fiddle. } }
   \vspace #1
   \line { \large { Take it easy, don't get rough, just wanna tell you that I know my stuff. } }
   \vspace #1
   \line { \large { Pull down your window, lock up your blinds, I'll tell you something that'll change your mind. } }
   \vspace #1
   \line { \large { Went to the door, the door was locked, think my baby done changed the lock. } }
 }
}

\include "../Include/refrainonly.ily"
