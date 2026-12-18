%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title  = "Sonata in C major"
  opus   = "K.398"
  source = "https://s9.imslp.org/files/imglnks/usimg/4/4d/IMSLP914996-PMLP538777-E4484_46-49-Scarlatti_-_Keyboard_Sonatas,_L.206-220.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0.5) (0 . 6) (3 . 2) (3 . 8)) \etc
slurShapeB = \shape #'((-0.25 . 4) (0 . 9) (3 . 5) (3 . 11)) \etc
slurShapeC = \shape #'((-0.25 . 3.5) (0 . 6) (3 . 5) (3 . 8)) \etc
slurShapeD = \shape #'((-0.25 . 4) (0 . 11) (4 . 5) (4.25 . 13)) \etc
slurShapeE = \shape #'((-0.5 . 0.5) (-1 . 6) (2 . 2) (1 . 8.5)) \etc
slurShapeF = \shape #'((-0.25 . 5) (0 . 11.5) (3 . 6.5) (3 . 12.5)) \etc
slurShapeG = \shape #'((0.25 . 4.5) (0 . 8) (3 . 6) (3 . 9)) \etc
slurShapeH = \shape #'((-0.25 . 5) (0 . 13) (4 . 7) (4.5 . 13.5)) \etc
slurShapeI = \shape #'((-0.25 . 0) (0 . 0) (0 . -0.5) (0 . 2)) \etc
slurShapeJ = \shape #'((-0.25 . 0) (0 . 0) (0 . -1) (0 . 2)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.75)) \etc
slurShapeL = \shape #'((0 . 0) (1 . 3) (2 . 0) (3 . 4)) \etc
slurShapeM = \shape #'((-1 . 0.5) (0 . 5) (3 . 0) (3.5 . 7.5)) \etc
slurShapeN = \shape #'((-0.25 . 4) (0 . 7) (3 . 4) (3.5 . 8)) \etc
slurShapeO = \shape #'((0 . 5.5) (1 . 13) (5 . 6) (5.5 . 14)) \etc
slurShapeP = \shape #'(
                        ((0 . 2.5) (0 . 2) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0.75) (0 . 0) (0 . 0))
                      ) \etc
slurShapeQ = \shape #'(
                        ((0 . -2) (0 . 1) (0 . 1) (0 . 0))
                        ((0 . 1) (0 . 1) (0 . 1) (0 . 1))
                      ) \etc
slurShapeR = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0))
                      ) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 1))
                      ) \etc

moveDimA = \once \override DynamicTextSpanner.bound-details.left.padding = -0.5
moveDimB = \once \override DynamicTextSpanner.bound-details.left.padding = -1

moveNoteA = 
  \tweak NoteHead.extra-offset #'(-1 . 0) 
  \tweak Stem.extra-offset #'(-1 . 0) 
  \tweak Flag.extra-offset #'(-1 . 0) 
  \etc
  
moveNoteB = 
  \tweak NoteHead.extra-offset #'(-1 . 0) 
  \tweak Stem.extra-offset #'(-1 . 0) 
  \tweak Flag.extra-offset #'(-1 . 0) 
  \etc
  
moveNoteC = 
  \tweak NoteHead.extra-offset #'(-1 . 0) 
  \tweak Stem.extra-offset #'(-1 . 0) 
  \tweak Flag.extra-offset #'(-1 . 0) 
  \etc

%
% Music
%

global = {
  \time 6/8
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r4 c'''8 r4 c,8 |
    r4 c,8 r4 \clef bass \moveNoteA c,8 |
    r4. \clef treble bf''~ |
    bf8 a a'(~  a g b, |
    c8) r8 c' r4 c,8 |
    r4 c,8 r4 \clef bass \moveNoteB c,8 |
    r4. \clef treble bf''~ |
    bf8 a a'(~  a g b, |
    
    \barNumberCheck 9
    c4) g'8(  f d b |
    c4 e8)  d( b g |
    c4 g'8)  f( d b |
    c4 e8)  \osp #'(0 . 0.5) d( b g |
    c4 d8  e d e |
    d4.~ d4) \osp #'(0 . 0.5) b8( |
    c4 d8  e d e |
    d4.~ d4) b8( |
    
    \barNumberCheck 17
    c4 d8  e d e |
    d4) <b d>8(  <c e> <b d> <c e> |
    <b d>4) q8(  <c e> <b d> <c e> |
    <b d>8) fs' fs~(  fs g) g(~ |
    g8 fs) fs(~  fs g) g\fermata |
    bf4( e,8) bf'4( e,8) |
    a4( d,8) a'4( d,8) |
    e8( f g \acciaccatura { a } g f e) |
    
    \barNumberCheck 25
    \appoggiatura { e8 } d2. |
    a'4( ds,8) c'4( ds,8) |
    b'4( e,8) b'4( e,8) |
    fs8( g a \acciaccatura { b } a g fs |
    e4) e'8(  d b gs |
    a4 c8)  b( gs e |
    a4 e'8)  d( b gs |
    a4 c8)  b8( gs e |
    
    \barNumberCheck 33
    a4 d8)  c( a fs |
    g4 b8)  a( fs d |
    g4 d'8)  c( a fs |
    g4 d'8)  c( a fs |
    g4 b8)  a( fs d |
    g4) a8(  <g b> <fs a> <g b> |
    <fs a>4) q8(  <g b> <fs a> <g b> |
    <fs a>4) q8(  <g b> <fs a> <g b> |
    
    \barNumberCheck 41
    <fs a>4.) <g b>( |
    <e e'>4. <d d'>) |
    q4.( <e c'>) |
    << { c'4 b8-. } \\ { fs8( d) g-. } >> <a c>8( <g b> <fs a> |
    g4) a8(  <g b> <fs a> <g b> |
    <fs a>4) q8(  <g b> <fs a> <g b> |
    <fs a>4) q8(  <g b> <fs a> <g b> |
    <fs a>4.) <g b>( |
    
    \barNumberCheck 49
    <e e'>4. <d d'>) |
    q4.( <e c'>) |
    << { c'4 b8-. } \\ { fs8( d) g-. } >> <a c>8( <g b> <fs a> |
    g4) g8-. d4.~ |
    d4 g8-. d4.~ |
    d4 g8-. d4.~ |
    d4 g8-. d4.~ |
    d8 d( c  b) b( a |
    
    \barNumberCheck 57
    g8) d''( c  b) b( a |
    g8) d( c  b) b( a |
    g8) d( c  b) b( a |
    g4.) r |
  }
  \repeat volta 2 {
    r4 g''8 r4 g,8 |
    r4 g,8 r4 \clef bass \moveNoteC g,8 |
    \clef treble r4. f'''8( d b |
    c4.) f8( d b |
    
    \barNumberCheck 65
    c4.) bf'8( g e |
    f4.) bf8( g e |
    f4.) c'8( a ef) |
    ef4( d8) c'( a ef) |
    ef4( d8) \grace { bf'16( } bf4.)~\startTrillSpan |
    bf2.~ |
    bf2.~ |
    bf2.~ |
    
    \barNumberCheck 73
    bf4.~ bf4 c8\stopTrillSpan |
    <<
      { 
        \appoggiatura { c16 } b!4.~ b8 b( c |
        d4) s8 s4. |
        s4.
      }
      \\
      {
        \grace { s16 } b,8\rest b!( c d4.~ |
        d8) d^( ef  f ef d |
        ef8 d c)
      }
    >> 
    \grace { g'16( } g4.)~\startTrillSpan ^\trillFlat |
    g2.~ |
    g2.~ |
    g2.~ |
    g4. g8(\stopTrillSpan fs g) |
    
    \barNumberCheck 81
    g8( fs g  a! b! c |
    b4) g8(  f! d b |
    c4 g'8)  f( d b |
    c4 d8  e d e |
    d4) <b d>8(  <c e> <b d> <c e> |
    <b d>4) q8( <c e> <b d> <c e> |
    <b d>4.) <e g>( |
    <f! a>4. <d d'> |
    
    \barNumberCheck 89
    <c c'>4.) <a a'>( |
    <b g'>4.) <c e>(~ |
    q8 <d f> <e g>  <d f> <c e> <b d> |
    c4) d8(  e d e |
    d4) <b d>8(  <c e> <b d> <c e> |
    <b d>4) q8( <c e> <b d> <c e> |
    <b d>4.) <e g>( |
    <f! a>4. <d d'> |
    
    \barNumberCheck 97
    <c c'>4.) <a a'>( |
    <b g'>4.) <c e>(~ |
    q8 <d f> <e g>  <d f> <c e> <b d> |
    c4) c'8 g4.~ |
    g4 c8 g4.~ |
    g4 c8 g4.~ |
    g4 c8 g4.~ |
    g8 g( f  e) e( d |
    
    \barNumberCheck 105
    c8) g''( f  e) e( d |
    c8) g( f  e) e( d |
    c8) g( f  e) e( d |
    c4.) r |
  }
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s2.*2 |
    s4. s4 \voiceThree \hideNoteHead e8-\slurShapeI ( |
    f4 f'8 e4 d8) |
    s2.*2 |
    s4. s4 \voiceThree \hideNoteHead e,8-\slurShapeJ ( |
    f4 f'8 e4 d8) |
    
    \barNumberCheck 9
    s2. |
    e4( c8) s4. |
    e4( c8) s4. |
    e4( c8) s4. |
    e4-\slurShapeK ( d8 c4.~ |
    c8 b c  d e f! |
    e4 d8 c4.~ |
    c8 b c  d e f! |
    
    \barNumberCheck 17
    e4 d8 c4.) |
    s2.*7 |
    
    \barNumberCheck 25
    s2.*5 |
    c'4( a8) s4. |
    c4( a8) s4. |
    c4( a8) s4. |
    
    \barNumberCheck 33
    c4( a8) s4. |
    b4( g8) s4. |
    b4( g8) s4. |
    b4( g8) s4. |
    b4( g8) s4. |
    b4( a8 g4.) |
    s2.*2 |
    
    \barNumberCheck 41
    s2.*16 |
    
    \barNumberCheck 57
    s2.*4 |
  }
  \repeat volta 2 {
    s2.*3 |
    e4( c8) s4. |
    
    \barNumberCheck 65
    e4( c8) s4. |
    \clef treble a'4( f8) s4. |
    a4( f8) s4. |
    s2.*5 |
    
    \barNumberCheck 73
    s2.*8 |
    
    \barNumberCheck 81
    s2.*2 |
    \clef bass e4( c8) s4. |
    e4( d8 c4) s8 |
    s2.*4 |
    
    \barNumberCheck 89
    s2.*16 |
    
    \barNumberCheck 105
    s2.*4 |
  }
}

leftHandLower = \relative {
  \clef treble % Initial bass clef, initial-clef-engraver.ily
  \repeat volta 2 {
    c''4-\slurShapeA \laissezVibrer r8 c,4-\slurShapeB ^\laissezVibrer r8 |
    \clef bass c,4-\slurShapeC ^\laissezVibrer r8
      c,4-\slurShapeD ^\laissezVibrer r8 |
    c4( c'8) r4 e8 |
    \voiceTwo f4. g |
    \oneVoice \clef treble r8 c'-\slurShapeE \laissezVibrer r
      c,4-\slurShapeF \laissezVibrer r8 |
    \clef bass c,4-\slurShapeG \laissezVibrer r8
      c,4-\slurShapeH \laissezVibrer r8 |
    c4( c'8) r4 e8 |
    \voiceTwo f4. g |
    
    \barNumberCheck 9
    \oneVoice <c, c'>4 r8 r4 <g' f'>8-. |
    \voiceTwo g4. \oneVoice r8 r <g f'>-. |
    \voiceTwo g4. \oneVoice r8 r <g f'>-. |
    \voiceTwo g4. \oneVoice r8 r <g f'>-. |
    \voiceTwo g4.(~ g4 fs8 |
    g2.~ |
    g4.~ g4 fs8 |
    g2.~ |
    
    \barNumberCheck 17
    g4.~ g4) \oneVoice fs8( |
    g4.~ g4 fs8 |
    g4.~ g4 fs8 |
    g4.) \osp #'(0 . 2.5) g( |
    g,4.) g\fermata |
    \clef treble <g'' cs>4. q |
    <f d'>4. q |
    <g d'>4.( <a cs> |
    
    \barNumberCheck 25
    d,4.) r |
    <fs a>4. q |
    <g b>4. <g e'> |
    <a e'>4.( <b ds> |
    e,4.) r8 r <e d'!>-. |
    \voiceTwo e4. \oneVoice r8 r <e d'>-. |
    \voiceTwo e4. \oneVoice r8 r <e d'>-. |
    \voiceTwo e4. \oneVoice r8 r <e d'>-. |
    
    \barNumberCheck 33
    \voiceTwo e4. \oneVoice r8 r <d c'>-. |
    \voiceTwo d4. \oneVoice r8 r <d c'>-. |
    \voiceTwo d4. \oneVoice r8 r <d c'>-. |
    \voiceTwo d4. \oneVoice r8 r <d c'>-. |
    \voiceTwo d4. \oneVoice r8 r <d c'>-. |
    \voiceTwo d4.(~ d4 cs8 |
    \oneVoice d4.~ d4) \clef bass cs8( |
    d4.~ d4 cs8 |
    
    \barNumberCheck 41
    d8)( fs d  g b, g |
    c8 e, c  d fs d |
    g8 b, g  c e, c |
    <d d'>4) c'8-. d4( d,8 |
    g4.) r8 r cs'( |
    d4.~ d4 cs8 |
    d4.~ d4 cs8 |
    d8 fs d  g b, g |
    
    \barNumberCheck 49
    c8 e, c  d fs d |
    g8 b, g  c e, c |
    <d d'>4) c'8-. d4( d,8 |
    g4) r8 r4 <fs' c'>8-. |
    <g b>4 r8 r4 <d a'>8-. |
    <g b>4 r8 r4 <fs c'>8-. |
    <g b>4 r8 r4 <d a'>8-. |
    \osp #'(0.5 . 0.5) b4( c8 d4 c8 |
    
    \barNumberCheck 57
    b4 c8 d4 c8 |
    b4 c8 d4 c8 |
    b4 c8 d4 d,8 |
    g4.) r |
  }
  \repeat volta 2 {
    g''4-\slurShapeL \laissezVibrer r8 g,4-\slurShapeM \laissezVibrer r8 |
    g,4-\slurShapeN ^\laissezVibrer r8 g,4-\slurShapeO ^\laissezVibrer r8 |
    g4( g'8) r r <g' f'>-. |
    \voiceTwo g4. \oneVoice r8 r <g f'>-. |
    
    \barNumberCheck 65
    \voiceTwo g4. \oneVoice r8 r \clef treble <c bf'>-. |
    \voiceTwo c4. \oneVoice r8 r <c bf'>-. |
    \voiceTwo c4. \oneVoice r8 r a'( |
    bf4 bf,8) r r a'( |
    bf4 bf,8) r4. |
    <bf' d>4.-\slurShapeS _( <a c> |
    <g bf>4. <f a> |
    <ef g>4. <d f> |
    
    \barNumberCheck 73
    <c ef>4. <bf d> |
    \clef bass <af f'>4. <g f'>) |
    q4. \osp #'(0 . 2.5) q( |
    c,4.) r |
    \clef treble <df' bf'>4.-\slurShapeP ( <c af'> |
    <bf g'>4. <af f'> |
    \clef bass <g e'!>4. <f df'> |
    <e! c'>4. <ef c'> |
    
    \barNumberCheck 81
    <d c'>4.) q( |
    <g, g'>4.) r8 r <g' f'>-. |
    \voiceTwo g4. \oneVoice r8 r <g f'>-. |
    \voiceTwo g4. d8\rest d\rest \oneVoice <g fs'>-. |
    g'4( g,8) r r fs'( |
    g4 g,8) r r \clef treble fs'( |
    g8 b g  c e, c |
    \clef bass f!8 c f,  g b g |
    
    \barNumberCheck 89
    c8 e, c  f c f, |
    g8 b g  c e, c |
    f4. g |
    <c, c'>4.) r8 r fs''( |
    g4 g,8) r r fs'-\slurShapeR ( |
    g4 g,8) r r \clef treble fs'-\slurShapeQ ( |
    g8 b g  c e, c |
    \clef bass f!8 c f,  g b g |
    
    \barNumberCheck 97
    c8 e, c  f c f, |
    g8 b g  c e, c |
    f4. g |
    <c, c'>4.) r8 r <b'' f'>-. |
    <c e>4. r8 r <g d'>-. |
    <c e>4. r8 r <b f'>-. |
    <c e>4. r8 r <g d'>-. |
    e4( f8 g4 f8 |
    
    \barNumberCheck 105
    e4 f8 g4 f8 |
    e4 f8 g4 f8 |
    e4 f8 g4) g,8( |
    <c, c'>4.) r |
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #-5
    s4.\mf \moveDimA s\dim |
    s4. s\p |
    s2.\mf |
    s2. |
    s4. s-\tweak X-offset #-0.5 \p |
    s2. |
    s2.\mf |
    s2. |
    
    \barNumberCheck 9
    s4 s8\p s4. |
    s2.*7 |
    
    \barNumberCheck 17
    s2.*3 |
    \override DynamicLineSpanner.Y-offset = #0.5
    s4.\< s4 s8\! |
    s4.\> s4 s8\! |
    s2.\p |
    s2.*2 |
    
    \barNumberCheck 25
    s2.*4 |
    s4 s8\mf s4. |
    s2. |
    s4. s\p |
    s2. |
    
    \barNumberCheck 33
    s4. s\mf |
    s2. |
    s4. s\p |
    s2. |
    s4. s\mf |
    s2.*3 |
    
    \barNumberCheck 41
    s2.*4 |
    s4 s8\p s4. |
    s2.*3 |
    
    \barNumberCheck 49
    s2.*3 |
    s4 s8\mf s4. |
    s2. |
    s4 s8\p s4. |
    s2.*2 |
    
    \barNumberCheck 57
    s8 s4\f s4. |
    s8 s4\p s4. |
    s8 s4-\tweak Y-offset #-1 ^\pocoRall s4. |
    s2. |
  }
  \repeat volta 2 {
    s4.-\tweak Y-offset #1.25 \mf \moveDimB s\dim |
    s4. s\p |
    s4.\mf s\p |
    s2. |
    
    \barNumberCheck 65
    s2.*2 |
    s4. s\mf |
    s4\> s8\! s4. |
    s4\> s8\! \grace { s16\f\> } s4 s8\! |
    s2.\p |
    s2.\cresc |
    s2. |
    
    \barNumberCheck 73
    s2. |
    s2.\mf |
    s2. |
    s4. \grace { s16\f\> } s4. |
    s2.\p |
    s2. |
    s2.\cresc |
    s4. s\mf |
    
    \barNumberCheck 81
    s2.*8 |
    
    \barNumberCheck 89
    s2.*3 |
    s4 s8\p s4. |
    s2.*4 |
    
    \barNumberCheck 97
    s2.*3 |
    s4 s8\mf s4. |
    s2. |
    s4 s8\p s4. |
    s2.*2 |
    
    \barNumberCheck 105
    s8 s4\mf s4. |
    s8 s4\p s4. |
    s8 s4^\pocoRall s4. |
    s2. |
  }
}

pedal = {
  \repeat volta 2 {
    s2.\sd |
    s2. |
    s4. s4 s8\su |
    s2. |
    s2.\sd |
    s2. |
    s4. s4 s8\su |
    s2. |
    
    \barNumberCheck 9
    s2.*8 |
    
    \barNumberCheck 17
    s2.*5 |
    s2.\sd |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.\su |
    
    \barNumberCheck 25
    s2. |
    s2.\sd |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.\su |
    s2.*4 |
    
    \barNumberCheck 33
    s2.*8 |
    
    \barNumberCheck 41
    s4.\sd s-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tweak Y-offset #-1
      -\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.-\tweak Y-offset #-1 \su |
    s2.*3 |
    s4.\sd s-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 49
    s4.-\tag layout \sd -\tag midi \sud s-\tweak Y-offset #-0.5
      -\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.-\tweak Y-offset #-1 \su |
    s2.*5 |
    
    \barNumberCheck 57
    s2.*4 |
  }
  \repeat volta 2 {
    s2.\sd |
    s2. |
    s4 s8-\tweak X-offset #0.5 -\tweak Y-offset #-1 \su s4. |
    s2. |
    
    \barNumberCheck 65
    s2.*16 |
    
    \barNumberCheck 81
    s2.*6 |
    s4.\sd s-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 89
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.\su |
    s2.*3 |
    s4.\sd s-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 97
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.\su |
    s2.*5 |
    
    \barNumberCheck 105
    s2.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante" 4. = 80
    s2.*16 |
    
    \barNumberCheck 17
    s2.*4 |
    \set Score.tempoHideNote = ##t
    s4. s4 \tempo 4. = 20 s8 |
    \tempo 4. = 80
    s2.*3 |
    
    \barNumberCheck 25
    s2.*32 |
    
    \barNumberCheck 57
    s2.*2 |
    \tempo 4. = 72 s4. \tempo 4. = 66 s |
    \tempo 4. = 60 s2. |
  }
  \repeat volta 2 {
    \tempo 4. = 80
    s2.*4 |
    
    \barNumberCheck 65
    s2.*40 |
    
    \barNumberCheck 105
    s2.*2 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 72 s4. \tempo 4. = 66 s |
          \tempo 4. = 60 s2. |
        }
        {
          \tempo 4. = 69 s4. \tempo 4. = 60 s |
          \tempo 4. = 30 s4. \tempo 4. = 80 s |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*5 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 2
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*6 \pageBreak
  
  % page 3
  s2.*5 \break
  s2.*5 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 4
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \with { \clef bass } \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Staff
      \consists #initial-clef-change-engraver
    }  
  }
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
