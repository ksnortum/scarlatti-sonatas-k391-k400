%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.391"
  source = "https://ks15.imslp.org/files/imglnks/usimg/2/2f/IMSLP914853-PMLP476198-E4445_43-44-Scarlatti_-_Keyboard_Sonatas,_L.064-084.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2.5) (0.3 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeB = \shape #'((0.5 . -1) (0 . -0.5) (0 . 0) (0 . -1)) \etc
slurShapeC = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0.5 . -1) (0 . 0) (1 . 0.5) (0 . -0.5)) \etc

%
% Music
%

global = {
  \time 3/4
  \key g \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \tuplet 3/2 { g''8( d b' } a4 g) |
    \tupletOff \tuplet 3/2 { b8( d, d' } c4 b) |
    \tuplet 3/2 { \osp #'(0 . 1) a8( c, a'  g b, g'  fs a, fs' } |
    \tuplet 3/2 { g8 d b  g b d } g,4) |
    \tuplet 3/2 { g'8( d b' } a4 g) |
    \tuplet 3/2 { b8( d, d' } c4 b) |
    \tuplet 3/2 { \osp #'(0 . 1) a8( c, a'  g b, g'  fs a, fs' } |
    \tuplet 3/2 { g8 d b  g b d } g,4) |
    
    \barNumberCheck 9
    \tuplet 3/2 { 
      \stemDown b8( g cs  d g, e'  fs g, g' |
      a8) a,( b  cs a d  e a, fs') |
    }
    \acciaccatura { a8 } \tuplet 3/2 { g( fs e } d4) cs-- |
    \appoggiatura { cs8 } d2. |
    \tuplet 3/2 { 
      b8( g cs  d g, e'  fs g, g' |
      a8) a,( b  cs a d  e a, fs') |
    }
    \acciaccatura { a8 } \tuplet 3/2 { g( fs e } d4) cs-- |
    \appoggiatura { cs8 } d2. |
    
    \barNumberCheck 17
    \tuplet 3/2 { d8( a fs' } <fs, d'>4) r |
    \tuplet 3/2 { \osp #'(-1 . 0) a'8( fs d' } <fs, a>4) r |
    \stemNeutral \tuplet 3/2 { a,8( fs d' } <fs, a>4) r |
    \grace { cs''16( } \afterGrace 15/16 cs2)-\slurShapeB (\trill
      { b16 cs } d4) |
    \tuplet 3/2 { e,8( fs g } <d fs>4-.) <cs e>-. |
    d2.-\tag layout \prallprall -\tag midi \prall |
    \stemDown \tuplet 3/2 { d8( a fs' } <fs, d'>4) r |
    \tuplet 3/2 { \osp #'(-1 . 0) a'8( fs d' } <fs, a>4) r |
    
    \barNumberCheck 25
    \stemNeutral \tuplet 3/2 { a,8( fs d' } <fs, a>4) r |
    \grace { cs''16( } \afterGrace 15/16 cs2)-\slurShapeB (\trill
      { b16 cs } d4) |
    \tuplet 3/2 { e,8( fs g } <d fs>4-.) <cs e>-. |
    \tuplet 3/2 { d8-\slurShapeC ( a' g  fs e d  cs b a } |
    \tuplet 3/2 { g8 fs e } d4-.) cs-. |
    \tuplet 3/2 { d8-.\noBeam a''( g  fs e d  cs b a } |
    \tuplet 3/2 { g8 fs e } d4-.) cs-. |
    d2. |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    \tuplet 3/2 { 
      \osp #'(0 . -0.5) fs8( d g  a d, b'  c! d, d' |
      e8 c fs  g c, a'  b c, c' |
    }
    d4 c8 b a g) |
    fs4.(-\tag layout \prallprall -\tag midi \prall e8 d4) |
    \tuplet 3/2 { 
      fs,8-\slurShapeD ( d g  a d, b'  c d, d' |
      e8 c fs  g c, a'  b c, c' |
    }
    d4 c8 b a g) |
    fs4.( e8 d4) |
    
    \barNumberCheck 41
    \tuplet 3/2 { a8( d, c' } b4 a) |
    \tuplet 3/2 { c8( a a' } g4 fs) |
    \tuplet 3/2 { a8( d, c' } b4 a) |
    b4.(-\tag layout \prallprall -\tag midi \prall a8 g4) |
    \tuplet 3/2 { d8( b g' } <b, d>4) r |
    \tuplet 3/2 { b'8( g d' } <g, b>4) r |
    \tuplet 3/2 { b,8( g d' } <g, b>4) r |
    \grace { fs'16( } \afterGrace 15/16 fs2)-\slurShapeE (\trill
      { e16 fs } g4) |
    
    \barNumberCheck 49
    \tuplet 3/2 { \stemUp a,8( b c } <g b>4-.) <fs a>-. |
    g2.-\tag layout \prallprall -\tag midi \prall |
    \stemNeutral \tuplet 3/2 { d'8( b g' } <b, d>4) r |
    \tuplet 3/2 { b'8( g d' } <g, b>4) r |
    \tuplet 3/2 { b,8( g d' } <g, b>4) r |
    \grace { fs'16( } \afterGrace 15/16 fs2)-\slurShapeE (\trill
      { e16 fs } g4) |
    \tuplet 3/2 { \stemUp a,8( b c } <g b>4-.) <fs a>-. |
    \stemNeutral \tuplet 3/2 { g8-. d''( c  b a g  fs e d } |
    
    \barNumberCheck 57
    \tuplet 3/2 { c8 b a } g4-.) fs-. |
    \tuplet 3/2 { g8-. d''( c  b a g  fs e d } |
    \tuplet 3/2 { c8 b a } g4-.) fs-. |
    g2.-> |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \osp #'(0 . 2.5) g2.( |
    g,2.) |
    \osp #'(0 . -1) c'4( d d, |
    g,2.) |
    g'2.-\slurShapeA ( |
    g,2.) |
    \osp #'(0 . -1) c'4( d d, |
    g,2.) |
    
    \barNumberCheck 9
    g'2.( |
    fs2.) |
    g4( a) a,-- |
    d,2. |
    g'2.( |
    fs2.) |
    g4( a) a,-- |
    d,2. |
    
    \barNumberCheck 17
    R2.*3 |
    r4 <e e'>( <fs fs'>-.) |
    <g g'>4( a'-.) a,-. |
    d,2. |
    R2.*2 |
    
    \barNumberCheck 25
    R2. |
    r4 <e e'>( <fs fs'>-.) |
    <g g'>4( a'-.) a,-. |
    \osp #'(-0.5 . 0) d4( e fs |
    g4 a-.) a,-. |
    <d, d'>4-. <e e'>( <fs fs'> |
    <g g'>4) a-. a,-. |
    d2. |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    \osp #'(-0.5 . 0) d'2.( |
    c2. |
    b2 c4) |
    d,2. |
    d'2.( |
    c2. |
    b2 c4) |
    d,2. |
    
    \barNumberCheck 41
    d2. |
    d2. |
    d2. |
    g2. |
    R2.*3 |
    r4 \osp #'(-0.5 . 0) <a a'>( <b b'>-.) |
    
    \barNumberCheck 49
    <c c'>4( d-.) d, |
    g2. |
    R2.*3 |
    r4 <a a'>( <b b'>-.) |
    <c c'>4( d-.) d, |
    \stemDown <g g'>4-. <a a'>( <b b'>) |
      
    \barNumberCheck 57
    <c c'>4( d4-.) \stemNeutral d, |
    \stemDown <g g'>4-. <a a'>( <b b'> |
    <c c'>4) d4-. \stemNeutral d, |
    g,2.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\mf |
    s2.*3 |
    s2.-\tweak Y-offset #0 \p |
    s2.*3 |
    
    \barNumberCheck 9
    s2.\cresc |
    s2. |
    s2.\mf |
    s2. |
    s2.\p\cresc |
    s2. |
    s2.\mf |
    s2. |
    
    \barNumberCheck 17
    s2.*3 |
    s2.\f |
    s2.-\tweak Y-offset #0.5 \mf |
    s2. 
    s2.\p |
    s2. |
    
    \barNumberCheck 25
    s2. |
    s2.\f |
    s2.-\tweak Y-offset #0 \mf |
    s4\p s2\cresc |
    s4 s2\mf |
    s2.\f |
    s2.*2 |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    s4\p s2\cresc |
    s2. |
    s2\mf\> s8 s\! |
    s2.\p |
    s2.\cresc |
    s2. |
    s2-\tweak Y-offset #0 \mf-\tweak Y-offset #0.5 \> s8 s\! |
    s2.\p |
    
    \barNumberCheck 41
    s2.*4 |
    s2.\mf |
    s2.*2 |
    s2.\f |
    
    \barNumberCheck 49
    s2.-\tweak Y-offset #0 \mf |
    s2. |
    s2.\p |
    s2.*2 |
    s2.\f |
    s2.-\tweak Y-offset #0 \p |
    s4 s2-\tweak Y-offset #1 \cresc |
    
    \barNumberCheck 57
    s4 s2\mf |
    s2.\f |
    s2.*2 |
  }
}

pedal = {
  \repeat volta 2 {
    s2.\sd |
    s2. |
    s2.\su |
    s2. |
    s2.\sd |
    s2. |
    s2.\su |
    s2. |
    
    \barNumberCheck 9
    s2.*8 |
    
    \barNumberCheck 17
    s2.\sd |
    s4 s2-\tag layout \sd -\tag midi \sud |
    s4 s2-\tag layout \sd -\tag midi \sud |
    \grace { s16\su } s4 s-\tweak Y-offset #-1.5 \sd 
      s-\tweak Y-offset #-1.5 \su |
    s2.*2 |
    s2.\sd |
    s4 s2-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 25
    s4 s2-\tag layout \sd -\tag midi \sud |
    \grace { s16\su } s4 s-\tweak Y-offset #-1.5 \sd 
      s-\tweak Y-offset #-1.5 \su |
    s2.*6 |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    s2.*8 |
    
    \barNumberCheck 41
    s2 s4\sd |
    s2.*2 |
    s2.\su |
    s2.\sd |
    s4 s2-\tag layout \sd -\tag midi \sud |
    s4 s2-\tag layout \sd -\tag midi \sud |
    \grace { s16\su } s4 s-\tweak Y-offset #-1.5 \sd 
      s-\tweak Y-offset #-1.5 \su |
    
    \barNumberCheck 49
    s2.*2 |
    s2.\sd |
    s4 s2-\tag layout \sd -\tag midi \sud |
    s4 s2-\tag layout \sd -\tag midi \sud |
    \grace { s16\su } s4 s-\tweak Y-offset #-1.5 \sd 
      s-\tweak Y-offset #-1.5 \su |
    s2.*2 |
    
    \barNumberCheck 57
    s2.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 138
    s2.*24 |
    
    \barNumberCheck 25
    s2.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 126 s4 \tempo 4 = 116 s \tempo 4 = 108 s |
    \tempo 4 = 100 s2. |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    \tempo 4 = 138
    s2.*24 |
    
    \barNumberCheck 57
    s2.*2 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 126 s4 \tempo 4 = 116 s \tempo 4 = 108 s |
          \tempo 4 = 100 s2. |
        }
        {
          \tempo 4 = 120 s4 \tempo 4 = 108 s \tempo 4 = 96 s |
          \tempo 4 = 72 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*5 \break
  s2.*6 \break
  \grace { s8 } s2.*7 \break
  s2.*8 \break
  s2.*6 \pageBreak
  
  % page 2
  s2.*5 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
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
    \new Staff = "lower" \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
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
