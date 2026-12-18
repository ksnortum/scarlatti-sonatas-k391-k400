%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title  = "Minuet in D major"
  opus   = "K.397"
  source = "https://s9.imslp.org/files/imglnks/usimg/a/ab/IMSLP914558-PMLP538511-E4484_9-11-Scarlatti_-_Keyboard_Sonatas,_L.206-220.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.5 . -0.5) (0 . -1.5) (0 . -0.5) (0 . 0)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -1)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . -0.5) (0 . 0.75))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -2)) \etc
slurShapeE = \shape #'((0 . -1.5) (0 . 0) (0 . 0.5) (0 . -1)) \etc
slurShapeF = \shape #'((0 . -1.5) (-0.5 . 1) (0 . 0) (0 . -0.5)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -2.5)) \etc
slurShapeJ = \shape #'((0.5 . 0) (0 . -0.5) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/8
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \addStaccato {
      r8 a''( a |
      a8 a a |
      a8 a a |
    }
    a8-.) a( g |
    \set subdivideBeams = ##t
    \tupletOff \tuplet 3/2 8 { fs16 g a  g fs e } d8) |
    b8-. \afterGrace 15/16 e4-\slurShapeA (\trill { d32 e } |
    d8) a'( d |
    a8) a( d |
    
    \barNumberCheck 9
    a8) a( d |
    a8) a( g |
    \tuplet 3/2 8 { fs16 g a  g fs e } d8) |
    b8-. \afterGrace 15/16 e4-\slurShapeA (\trill { d32 e } |
    d8)\noBeam \voiceOne \tuplet 3/2 { fs16( e fs } g8~ |
    g8 fs e |
    d8) \tuplet 3/2 { fs16( e fs } g8~ |
    g8 fs e |
    
    \barNumberCheck 17
    d8) \tuplet 3/2 { fs16( e d } e8~ |
    e8 \tuplet 3/2 { d16 cs b } cs8) |
    \oneVoice <b d>8( <a cs>-. <gs b>-. |
    \addStaccato {
      a8)\noBeam <e' e'>8( q |
      q8) <e d'>( q |
      <e cs'>) <e e'>8( q |
      q8) <e d'>( q) |
    }
    <e cs'>8( <d b'> <cs a'> |
    
    \barNumberCheck 25
    <d b'>8 <cs a'>-. <b gs'>-. |
    \addStaccato {
      <a a'>8) <e' e'>8( q |
      q8) <e d'>( q |
      <e cs'>) <e e'>8( q |
      q8) <e d'>( q) |
    }
    <e cs'>8( <d b'> <cs a'> |
    <d b'>8 <cs a'>-. <b gs'>-. |
    <a a'>8-.)\noBeam \voiceOne \tuplet 3/2 { cs16( b cs } d8~ |
    
    \barNumberCheck 33
    d8 cs b |
    a8) \tuplet 3/2 { cs16-\slurShapeD ( b cs } d8~ |
    d8 cs b |
    \oneVoice \tuplet 3/2 8 { cs16 d e  d cs b } a8) |
    fs8-. \afterGrace 15/16 b4(\trill { a32 b }
    a4.) |
  }
  \repeat volta 2 {
    \tuplet 3/2 { cs16( b cs } d8 e) |
    cs8( d b) |
    
    \barNumberCheck 41
    cs8( d8.\trill cs32 d) |
    d8( e4) |
    \tuplet 3/2 { cs16( b cs } d8 e) |
    cs8( d b) |
    cs8( d8.\trill cs32 d) |
    d8( e4) |
    \voiceOne e8( f g~ |
    \oneVoice <e g>8 <f a> <e g> |
    
    \barNumberCheck 49
    <d f>8 <c e> <b d>) |
    q4( <c e>8) |
    \voiceOne \osp #'(0 . -1) c8( b c~ |
    \oneVoice <a c>8 <b d> <c e> |
    <b d>8 <a c> <gs b>) |
    q4( a8) |
    \voiceOne \osp #'(0 . -1.5) e'8( f g~ |
    \oneVoice <e g>8 <f a> <e g> |
    
    \barNumberCheck 57
    <d f>8 <c e> <b d>) |
    q4( <c e>8) |
    \voiceOne \tuplet 3/2 { \osp #'(0 . -1) e16( ds e } fs8 g~ |
    \oneVoice <e g>8 <fs a> <g b> |
    <fs a>8 <e g> <ds fs>) |
    \tuplet 3/2 8 { \osp #'(-1.5 . 0) e16( ds e  fs e fs } g8~ |
    \voiceOne g8 fs e) |
    \oneVoice \tuplet 3/2 8 { d16-\slurShapeE ( cs d  e d e } fs8~ |
    
    \barNumberCheck 65
    \voiceOne fs8 e d |
    \oneVoice g,8) <cs g'>-\slurShapeG ( <d fs> |
    b8) b'( d, |
    cs8) d8.(\trill { cs32 d) } |
    d8( e4) |
    a,8 <a a'>-.( <b a'>-. |
    \addStaccato {
      <cs a'>8) <g' a>( q |
      <fs a>8) <a, a'>( <b a'> |
      
      \barNumberCheck 73
      <cs a'>8) <g' a> q |
    }
    <fs a>8( <e g> <d fs> |
    <g, e'>8 <fs d'>-. <e cs'>-. |
    \addStaccato {
      \override Parentheses.font-size = #-3
      <\parenthesize d d'>)\noBeam <a' a'>( <b a'> |
      <cs a'>8) <g' a>( q |
      <fs a>8) <a, a'>( <b a'> |
      <cs a'>8) <g' a> q |
    }
    <fs a>8-\slurShapeH ( <e g> <d fs> |
    
    \barNumberCheck 81
    <g, e'>8 <fs d'>-. <e cs'>-. |
    <\parenthesize d d'>)\noBeam \voiceOne \tuplet 3/2 { fs'16( e fs } g8~ |
    g8 fs e |
    d8) \tuplet 3/2 { fs16-\slurShapeI ( e fs } g8~ |
    g8 fs e |
    \tuplet 3/2 { fs16[ g a] } \oneVoice \tuplet 3/2 { g fs e } d8) |
    b8-. \afterGrace 15/16 e4-\slurShapeJ (\trill { d32 e } |
    \tuplet 3/2 8 { fs16 g a  g fs e } d8) |
    
    \barNumberCheck 89
    d'8-. \afterGrace 15/16 e,,4(\trill { d32 e } |
    d4.) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*8 |
    
    \barNumberCheck 9
    s4.*4 |
    s8 \voiceFour a'4 |
    a4.~ |
    a8 a4 |
    a4.~ |
    
    \barNumberCheck 17
    a8 a4( |
    gs4 a8) |
    s4.*6 |
    
    \barNumberCheck 25
    s4.*7 |
    s8 e4 |
    
    \barNumberCheck 33
    e4.~ |
    e8 e4 |
    e4. |
    s4.*3 |
  }
  \repeat volta 2 {
    s4.*2 |
    
    \barNumberCheck 41
    s4.*6 |
    \tupletOff \tuplet 3/2 { c'16 b c } d8 e~ |
    \hideNoteHead e8 s4 |
    
    \barNumberCheck 49
    s4.*2 |
    \tuplet 3/2 { a,16 gs a } gs8 a~ |
    \hideNoteHead a8 s4 |
    s4.*2 |
    \tuplet 3/2 { c16 b c } d8 e~ |
    \hideNoteHead e8 s4 |
    
    \barNumberCheck 57
    s4.*2 |
    c8 ds e~ |
    \hideNoteHead e8 s4 |
    s4.*2 |
    a,4. |
    s4. |
    
    \barNumberCheck 65
    b4. |
    s4.*7 |
    
    \barNumberCheck 73
    s4.*8 |
    
    \barNumberCheck 81
    s4. |
    s8 a4 |
    a4.~ |
    a8 a4 |
    a4.~ |
    a8 s4 |
    s4.*2 |
    
    \barNumberCheck 89
    s4.*2 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef treble % Initial bass clef, see initial-clef-engraver.ily
  \set subdivideBeams = ##t
  \omit TupletBracket
  \repeat volta 2 {
    d'8 \tuplet 3/2 8 { fs16( e fs  g fs g } |
    \tupletOff a8) \tuplet 3/2 8 { fs16( e fs  g fs g } |
    a8) \tuplet 3/2 8 { fs16( e fs  g fs g } |
    \stemUp a8) \tuplet 3/2 8 { b16( a b  cs b cs } |
    d8) d,( fs |
    g8 a a, |
    d8) \tuplet 3/2 8 { fs16( e fs  g fs g } |
    a8) \tuplet 3/2 8 { fs16( e fs  g fs g } |
    
    \barNumberCheck 9
    a8) \tuplet 3/2 8 { fs16( e fs  g fs g } |
    \stemUp a8) \tuplet 3/2 8 { b16( a b  cs b cs } |
    d8) d,( fs |
    g8 a a, |
    d8)\noBeam \clef bass \stemNeutral d( cs |
    d8) \osp #'(0 . 2.5) d,( a |
    d,8)\noBeam d''( cs |
    d8) \osp #'(0 . 2.5) d,( a |
    
    \barNumberCheck 17
    d,8)\noBeam d''-\slurShapeB ( cs |
    b8 e a,) |
    d,8( e-. e,-. |
    a8-.)\noBeam \tuplet 3/2 8 { cs'16( b cs  d cs d } |
    e8)\noBeam \tuplet 3/2 8 { fs,16( e fs  gs fs gs } |
    a8)\noBeam \tuplet 3/2 8 { cs,16_( b cs  d cs d } |
    e8)\noBeam \tuplet 3/2 8 { fs,16-\slurShapeC ( e fs  gs fs gs } |
    \tuplet 3/2 8 { a16 gs a  b a b  cs b cs } |
    
    \barNumberCheck 25
    \tuplet 3/2 { d16 cs d } e8-. e,-. |
    a8-.)\noBeam \tuplet 3/2 8 { cs'16( b cs  d cs d } |
    e8)\noBeam \tuplet 3/2 8 { fs,16( e fs  gs fs gs } |
    a8)\noBeam \tuplet 3/2 8 { cs,16_( b cs  d cs d } |
    e8)\noBeam \tuplet 3/2 8 { fs,16-\slurShapeC ( e fs  gs fs gs } |
    \tuplet 3/2 8 { a16 gs a  b a b  cs b cs } |
    \tuplet 3/2 { d16 cs d } e8-. e,-. |
    a8-.)\noBeam a'( gs |
    
    \barNumberCheck 33
    a8) a,( e |
    a,8)\noBeam a''( gs |
    a8) a,( e |
    \makeOctaves #1 {
      a,8 b cs) |
      d8 e e( |
      a,4.) |
    }
    \clef treble 
  }
  \repeat volta 2 {
    << { e'''8( fs g!) } \\ { a,4. } >> |
    \revertBreakAlignment
    << 
      { \voiceOne \tuplet 3/2 { e'16( d e } fs8 g) | } 
      \new Voice { \voiceFour a,4. | } 
    >>
    
    \barNumberCheck 41
    << { e'8( fs d) } \\ { a4. } >> |
    \clef bass \oneVoice a,4. |
    \clef treble << { e''8( fs g) } \\ { a,4. } >> |
    << 
      { \voiceOne \tuplet 3/2 { e'16( d e } fs8 g) | } 
      \new Voice { \voiceFour a,4. | } 
    >>
    << { e'8( fs d) } \\ { a4. } >> |
    \clef bass \oneVoice a,4. |
    \clef treble a''8 a( g |
    f8) f f( |
    
    \barNumberCheck 49
    g8) g g( |
    c,8) c c |
    f8 f( e |
    d8-.) d( a |
    e'8) e e( |
    a,8) a a |
    a'8 a( g |
    f8) f f( |
    
    \barNumberCheck 57
    g8) g g( |
    c,8) c c |
    \clef bass c c( b |
    a8) a a( |
    b8) b b |
    e,8-\slurShapeF ( e' d! |
    cs8 d e |
    fs8 e d |
    
    \barNumberCheck 65
    g,8 g' fs |
    e8) e( d |
    g,8) g( g |
    a8 fs d |
    a4.) |
    r8 \clef treble \tuplet 3/2 8 { fs''16( e fs  g fs g } |
    a8)\noBeam \clef bass \tuplet 3/2 8 { b,16( a b  cs b cs } |
    d8) \tuplet 3/2 8 { fs,16( e fs  g fs g } |
    
    \barNumberCheck 73
    a8)\noBeam \tuplet 3/2 8 { b,16( a b  cs b cs } |
    \tuplet 3/2 8 { d16 cs d  e d e  fs e fs } |
    \tuplet 3/2 { g16 fs g } a8-. a,-. |
    d8-.)\noBeam \clef treble \tuplet 3/2 8 { fs'16( e fs  g fs g } |
    a8)\noBeam \clef bass \tuplet 3/2 8 { b,16( a b  cs b cs } |
    d8) \tuplet 3/2 8 { fs,16( e fs  g fs g } |
    a8)\noBeam \tuplet 3/2 8 { b,16( a b  cs b cs } |
    \tuplet 3/2 8 { d16 cs d  e d e  fs e fs } |
    
    \barNumberCheck 81
    \tuplet 3/2 { g16 fs g } a8-. a,-. |
    d8-.) d'( cs |
    d8) \osp #'(0 . 2.5) d,( a |
    d,8)\noBeam d''( cs |
    d8) \osp #'(-1.5 . 0) d,( a |
    d,8 e' fs) |
    g8-. a( a, |
    d,8 e fs) |
    
    \barNumberCheck 89
    g8-. a( a, |
    d4.) \clef treble |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\p |
    s4.*7 |
    
    \barNumberCheck 9
    s4.*4 |
    s8 s4\mf |
    s4. |
    s8 s4\p |
    s4. |
    
    \barNumberCheck 17
    s8 s4-\tweak Y-offset #-1.5 \mf |
    s4.*2 |
    s8 s4-\tweak Y-offset #0.5 \p |
    s4.*3 |
    s4.\cresc |
    
    \barNumberCheck 25
    s4. |
    s8\mf s4-\tweak Y-offset #0 \p |
    s4.*3 |
    s4.\cresc |
    s4. |
    s4.\mf |
    
    \barNumberCheck 33
    s4. |
    s8 s4\p |
    s4. |
    s4.\cresc |
    s4.-\tweak Y-offset #0.5 \mf |
    s4. |
  }
  \repeat volta 2 {
    s4.\p |
    s4. |
    
    \barNumberCheck 41
    s4. |
    s8\> s4\! |
    s4.\pp |
    s4.*3 |
    s4\p\< s8\! |
    s4\> s8\! |
    
    \barNumberCheck 49
    s4. |
    s4\> s8\! |
    s4\< s8\! |
    s4\> s8\! |
    s4. |
    s4\> s8\! |
    s4\< s8\! |
    s4\> s8\! |
    
    \barNumberCheck 57
    s4. |
    s4\> s8\! |
    s4\mf\< s8\! |
    s4. |
    s4\> s8\! |
    s4-\tweak Y-offset #0.5 \< s8\! |
    s4-\tweak Y-offset #0.5 \> s8\! |
    s4-\tweak Y-offset #1 \< s8\! |
    
    \barNumberCheck 65
    s4.-\tweak Y-offset #0.5 \mf |
    s4. |
    s8 s4\> |
    s4.\! |
    s4. |
    s4.\p |
    s4.*2 |
    
    \barNumberCheck 73
    s4. |
    s4.\cresc |
    s4. |
    s8\mf s4\p |
    s4.*3 |
    s4.-\tweak Y-offset #1 \cresc |
    
    \barNumberCheck 81
    s4. |
    s4.-\tweak Y-offset #-1 \mf |
    s4. |
    s8 s4\p |
    s4. |
    s4.\cresc |
    s4.\mf |
    s4. |
    
    \barNumberCheck 89
    s8 s4-\tweak Y-offset #-2.5 ^\rall |
    s4. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegretto" 4. = 40
    s4.*32 |
    
    \barNumberCheck 33
    s4.*4 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 38 s8 \tempo 4. = 36 s \tempo 4. = 34 s |
    \tempo 4. = 32 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 40
    s4.*2 |
    
    \barNumberCheck 41
    s4.*48 |
    
    \barNumberCheck 89
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 38 s8 \tempo 4. = 36 s \tempo 4. = 34 s |
          \tempo 4. = 32 s4. |
        }
        {
          \tempo 4. = 36 s8 \tempo 4. = 32 s \tempo 4. = 28 s |
          \tempo 4. = 24 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*5 \break
  s4.*6 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  s4.*8 \pageBreak
  
  % page 2
  s4.*9 \break
  s4.*10 \break
  s4.*9 \break
  s4.*8 \break
  s4.*7 \break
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
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
